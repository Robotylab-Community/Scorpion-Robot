#!/usr/bin/env python3
"""
Scorpion Hexapod — 50 Hz Tripod Gait Keyboard Teleoperation Node
Publishes 18-DOF target joint angles to /hexapod_position_controller/commands.
"""
import math
import select
import sys
import termios
import tty
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64MultiArray

# ==================================================
# Gait Parameters & Side Axis Calibration
# ==================================================
STRIDE_AMP = 0.25       # Forward/backward swing amplitude (rad)
LIFT_AMP   = 0.30       # Leg vertical lift amplitude (rad)
GAIT_FREQ  = 0.6        # Gait cycle frequency (Hz)

SIDE1_COXA_DIR  = 1.0   # Forward direction sign for legs 1, 2, 3
SIDE2_COXA_DIR  = 1.0   # Forward direction sign for legs 4, 5, 6
SIDE1_FEMUR_DIR = 1.0   # Upward lift direction sign for legs 1, 2, 3
SIDE2_FEMUR_DIR = 1.0   # Upward lift direction sign for legs 4, 5, 6


class HexapodWalker(Node):
    def __init__(self):
        super().__init__('hexapod_walker')
        self.pub = self.create_publisher(
            Float64MultiArray,
            '/hexapod_position_controller/commands',
            10,
        )
        self.dt = 0.02  # 50 Hz control loop
        self.phase = 0.0
        self.mode = ' '  # Start in neutral standing pose
        self.timer = self.create_timer(self.dt, self.update)
        print(
            "\n=== Scorpion Hexapod Teleop (Tripod Gait) ===\n"
            "  W     : Walk Forward\n"
            "  S     : Walk Backward\n"
            "  A     : Rotate Left (CCW)\n"
            "  D     : Rotate Right (CW)\n"
            "  Space : Neutral Standing Pose (0.0 rad)\n"
            "  Q     : Safe Stop & Exit\n"
        )

    def read_key(self):
        if select.select([sys.stdin], [], [], 0)[0]:
            k = sys.stdin.read(1).lower()
            if k in ('w', 's', 'a', 'd', ' '):
                self.mode = k
                labels = {
                    'w': 'FORWARD',
                    's': 'BACKWARD',
                    'a': 'ROTATE LEFT',
                    'd': 'ROTATE RIGHT',
                    ' ': 'STAND (NEUTRAL)',
                }
                print(f"[MODE] {labels[k]}")
            elif k == 'q':
                raise KeyboardInterrupt

    def update(self):
        self.read_key()
        msg = Float64MultiArray()

        if self.mode == ' ':
            msg.data = [0.0] * 18
            self.pub.publish(msg)
            return

        self.phase = (self.phase + 2.0 * math.pi * GAIT_FREQ * self.dt) % (2.0 * math.pi)

        if self.mode == 'w':
            s1_mult, s2_mult = 1.0, 1.0
        elif self.mode == 's':
            s1_mult, s2_mult = -1.0, -1.0
        elif self.mode == 'a':
            s1_mult, s2_mult = -1.0, 1.0
        elif self.mode == 'd':
            s1_mult, s2_mult = 1.0, -1.0
        else:
            s1_mult, s2_mult = 0.0, 0.0

        # Tripod Group A: legs [1, 3, 5] | Tripod Group B: legs [2, 4, 6]
        cmd = []
        for leg in range(1, 7):
            leg_phase = self.phase if leg in (1, 3, 5) else (self.phase + math.pi)
            is_side1 = leg in (1, 2, 3)

            coxa_dir = SIDE1_COXA_DIR if is_side1 else SIDE2_COXA_DIR
            femur_dir = SIDE1_FEMUR_DIR if is_side1 else SIDE2_FEMUR_DIR
            mult = s1_mult if is_side1 else s2_mult

            lift = max(0.0, math.sin(leg_phase)) * LIFT_AMP * femur_dir
            swing = -math.cos(leg_phase) * STRIDE_AMP * coxa_dir * mult
            tibia = 0.0

            cmd.extend([swing, lift, tibia])

        msg.data = cmd
        self.pub.publish(msg)


def main():
    old_settings = termios.tcgetattr(sys.stdin)
    rclpy.init()
    node = HexapodWalker()
    try:
        tty.setcbreak(sys.stdin.fileno())
        rclpy.spin(node)
    except KeyboardInterrupt:
        node.pub.publish(Float64MultiArray(data=[0.0] * 18))
        print("\n[STOP] Hexapod returned to neutral pose.")
    finally:
        termios.tcsetattr(sys.stdin, termios.TCSADRAIN, old_settings)
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
