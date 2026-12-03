<div align="center">

<!-- Custom Animated Visual Identity Banner -->
<img src="./assets/hero-banner.svg" alt="Scorpion Hexapod Banner" width="100%"/>

<br/><br/>

<!-- Tech Stack Badges -->
![ROS 2](https://img.shields.io/badge/ROS_2-Jazzy_Jalisco-22314E?style=for-the-badge&logo=ros&logoColor=white)
![Gazebo Sim](https://img.shields.io/badge/Gazebo_Sim-DART_Physics-F59E0B?style=for-the-badge&logo=gazebo&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04_LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![DOF](https://img.shields.io/badge/Actuation-18_DOF_Revolute-06B6D4?style=for-the-badge)
![Status](https://img.shields.io/badge/License-Proprietary_/_Closed--Source-DC2626?style=for-the-badge)

<br/>

**A high-stability 18-DOF 6-legged hexapod simulation built from custom SolidWorks CAD, calibrated for ROS 2 Jazzy & Gazebo Sim (`gz_ros2_control`), featuring real-time Tripod Gait locomotion.**

[Overview](#-project-overview) • [Visual Showcase](#-visual-showcase--demo-videos) • [Environment](#-simulation-environment) • [Joint Kinematics](#-joint-definitions--kinematics) • [Physics Calibration](#-physics--stability-calibration) • [Architecture](#-package-architecture) • [Tripod Gait](#-tripod-gait-locomotion) • [Usage](#-build--execution-guide)

</div>

---

## 🦂 Project Overview

**Scorpion Hexapod** is a custom-engineered 6-legged walking robot designed in **SolidWorks** and integrated into **ROS 2 Jazzy** and **Gazebo Sim** for kinematic validation, physics stability testing, and gait development prior to hardware deployment.

> **🔒 Intellectual Property & Closed-Source Notice:**  
> To protect the team's proprietary mechanical design and competition assets, **raw SolidWorks CAD assemblies (`.SLDASM` / `.SLDPRT`) and production 3D mesh files (`.STL`) are intentionally excluded from this public showcase repository.** This repository serves as complete technical documentation covering the simulation environment, 18-DOF joint definitions, DART physics tuning, and locomotion architecture.

---

## 🎬 Visual Showcase & Demo Videos

> **📌 How to add your media on GitHub:**  
> 1. Place your screenshots inside the `assets/images/` folder and update the paths below.  
> 2. For **videos (`.mp4`)**, simply open `README.md` in GitHub's web editor and **drag-and-drop your `.mp4` files** directly into the video section — GitHub automatically hosts and embeds them as playable HTML5 video players.

### 📸 Simulation & CAD Renders

| Standing Calibration (`0.0 rad`) | Gazebo Physics & Collision View |
| :---: | :---: |
| <img src="./assets/images/standing_pose.png" alt="Standing Pose" width="400"/><br/>*Stable zero-drift standing posture in Gazebo Sim* | <img src="./assets/images/gazebo_view.png" alt="Gazebo View" width="400"/><br/>*DART simulation environment with 18 active revolute joints* |

### 🎥 Locomotion Demo Videos

<!-- Drag & drop your .mp4 video directly below in GitHub's editor -->
- **Forward Tripod Gait Test:** *(Drag & drop `tripod_walk_demo.mp4` here on GitHub)*
- **In-Place Rotation & Stability Test:** *(Drag & drop `rotation_demo.mp4` here on GitHub)*

---

## 🖥️ Simulation Environment

| Component | Specification |
| :--- | :--- |
| **Operating System** | Ubuntu 24.04 LTS (Native Linux / WSL2) |
| **ROS 2 Distribution** | ROS 2 Jazzy Jalisco |
| **Physics Simulator** | Gazebo Sim (`ros_gz_sim`) — **DART** Physics Engine |
| **Simulation World** | `empty.sdf` (Flat high-friction ground plane) |
| **Control Framework** | `gz_ros2_control` + `ros2_control` |
| **Active Controllers** | `JointGroupPositionController` (18 joints) & `JointStateBroadcaster` |
| **Clock Synchronization** | `ros_gz_bridge` (`/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock`) |

### System Dependencies
```bash
sudo apt update && sudo apt install -y   ros-jazzy-ros-gz-sim   ros-jazzy-ros-gz-bridge   ros-jazzy-gz-ros2-control   ros-jazzy-ros2-control   ros-jazzy-ros2-controllers
```

---

## 🦾 Joint Definitions & Kinematics

The robot features **6 symmetrical legs** (`leg1` – `leg6`), each driven by **3 revolute actuators** (`coxa`, `femur`, `tibia`) for a total of **18 Degrees of Freedom (18-DOF)**. Coordinate frames and rotation axes were exported from SolidWorks via `SW2URDF` and standardized for `ros2_control`.

### 18-DOF Joint Axis Mapping

| Leg Group | Joint Naming Pattern | Joint Type | Rotation Axis (`xyz`) | Kinematic Function |
| :--- | :--- | :---: | :---: | :--- |
| **Side 1 (`leg1`, `leg2`, `leg3`)** | `leg{1..3}_coxa_joint` | `revolute` | `0  1  0` | Horizontal forward/backward sweep (*Swing*) |
| **Side 1 (`leg1`, `leg2`, `leg3`)** | `leg{1..3}_femur_joint` | `revolute` | `0 -1  0` | Vertical leg elevation (*Lift*) |
| **Side 1 (`leg1`, `leg2`, `leg3`)** | `leg{1..3}_tibia_joint` | `revolute` | `0  0 -1` | Lower leg extension / ground clearance |
| **Side 2 (`leg4`, `leg5`, `leg6`)** | `leg{4..6}_coxa_joint` | `revolute` | `0  1  0` | Horizontal forward/backward sweep (*Swing*) |
| **Side 2 (`leg4`, `leg5`, `leg6`)** | `leg{4..6}_femur_joint` | `revolute` | `0  1  0` | Vertical leg elevation (*Lift*) |
| **Side 2 (`leg4`, `leg5`, `leg6`)** | `leg{4..6}_tibia_joint` | `revolute` | `0  0 -1` | Lower leg extension / ground clearance |

### Actuator Limits & Control Interfaces

| Parameter | Value | Description |
| :--- | :---: | :--- |
| **Position Limits** | `-1.57` to `+1.57 rad` | $\pm 90^\circ$ mechanical safety envelope per joint |
| **Max Effort (Torque)** | `10.0 N·m` | Sufficient torque to lift chassis without overshoot |
| **Max Velocity** | `3.0 rad/s` | Smooth actuator response cap |
| **Command Interface** | `position` | Target angle commands via `/hexapod_position_controller/commands` |
| **State Interfaces** | `position`, `velocity` | Real-time feedback published to `/joint_states` |

---

## ⚙️ Physics & Stability Calibration

Exporting complex multi-body SolidWorks assemblies directly into Gazebo Sim (DART) often introduces ghost forces, high-frequency joint jitter, or ground slipping. The following engineering calibrations were applied to achieve **zero-drift static stability** (`velocity ~ 1e-17 rad/s` at rest):

1. **Proportional Gain Tuning (`gz_ros2_control`):**  
   Lowered `position_proportional_gain` from unstable high values (`> 1.0`) to **`0.2`** at **`100 Hz`**, eliminating 50 Hz servo oscillation and involuntary chassis rotation.
2. **Primitive Collision Optimization:**  
   - **Visuals:** Preserved high-detail SolidWorks STL geometry.
   - **Foot Contact (`tibia`):** Replaced dense STL triangles with precision **point-contact spheres** ($r = 0.01	ext{ m}$, friction $\mu_1 = \mu_2 = 1.5$) placed programmatically at each tibia tip vertex.
   - **Chassis (`base_link`):** Simplified to an internal bounding `box`.
   - **Upper Links (`coxa`, `femur`):** Disabled internal self-collision meshes to eliminate solver push-out forces.
3. **Inertial & Damping Stabilization:**  
   - Enforced stable minimum mass (`>= 0.05 kg` for leg links; `1.088 kg` chassis) and diagonal inertia floor (`>= 0.0005 kg·m²`), zeroing noisy off-diagonal terms (`ixy`, `ixz`, `iyz`).
   - Configured joint dynamics to `damping = 0.2` and `friction = 0.0` to prevent DART stick-slip drift.
   - Set spawn altitude to `-z 0.12 m` for a soft initial ground touchdown.

---

## 🏗️ Package Architecture

### System Data Flow

```mermaid
flowchart LR
    A["walk_hexapod.py<br/>(50 Hz Tripod Gait Teleop)"] -->|Float64MultiArray 18 joints| B["/hexapod_position_controller/commands"]
    B --> C["ros2_control<br/>JointGroupPositionController"]
    C <-->|gz_ros2_control 100 Hz| D["Gazebo Sim<br/>(DART Physics Engine)"]
    D -->|/clock| E["ros_gz_bridge"]
    D -->|Joint States| F["joint_state_broadcaster"]
    F --> G["/joint_states & TF2"]
```

### Repository Structure

```text
scorpion_hexapod/
├── assets/
│   ├── hero-banner.svg            # Animated visual identity header
│   ├── tripod-gait.svg            # Animated Tripod Gait phase schematic
│   └── images/                    # Simulation screenshots & renders
├── config/
│   └── hexapod_controllers.yaml   # ros2_control & 18-joint controller config
├── launch/
│   └── gazebo.launch.py           # Launches Gazebo, RSP, bridge & spawners
├── meshes/                        # [PRIVATE / EXCLUDED] SolidWorks STL assets
├── scripts/
│   └── walk_hexapod.py            # Keyboard-controlled Tripod Gait node
├── urdf/
│   └── scorpion_hexapod.urdf      # Calibrated 18-DOF URDF + gz_ros2_control
├── .gitignore
├── CMakeLists.txt
├── package.xml
└── README.md
```

---

## 🦿 Tripod Gait Locomotion

<div align="center">
  <img src="./assets/tripod-gait.svg" alt="Tripod Gait Schematic" width="95%"/>
</div>

<br/>

The locomotion controller (`walk_hexapod.py`) runs at **50 Hz** (`dt = 0.02 s`) and coordinates two alternating tripods so that **at least three legs remain grounded** at every instant:

- **Tripod Group A:** `leg1`, `leg3`, `leg5` — Phase $\phi$
- **Tripod Group B:** `leg2`, `leg4`, `leg6` — Phase $\phi + \pi$ ($180^\circ$ offset)

For each leg, smooth sinusoidal trajectories drive the `femur` (lift) and `coxa` (swing) joints:

$$	heta_{	ext{femur}} = \max(0,\ \sin(\phi_{	ext{leg}})) \cdot A_{	ext{lift}} \cdot d_{	ext{femur}}$$

$$	heta_{	ext{coxa}} = -\cos(\phi_{	ext{leg}}) \cdot A_{	ext{stride}} \cdot d_{	ext{coxa}} \cdot m_{	ext{dir}}$$

### Keyboard Teleoperation Controls

| Key | Action | Side 1 Multiplier | Side 2 Multiplier |
| :---: | :--- | :---: | :---: |
| **`W`** | Walk Forward | `+1.0` | `+1.0` |
| **`S`** | Walk Backward | `-1.0` | `-1.0` |
| **`A`** | Rotate Counter-Clockwise (Left) | `-1.0` | `+1.0` |
| **`D`** | Rotate Clockwise (Right) | `+1.0` | `-1.0` |
| **`Space`** | Hold Neutral Standing Pose (`0.0 rad`) | `0.0` | `0.0` |
| **`Q`** | Safe Stop & Exit | — | — |

---

## 🚀 Build & Execution Guide

> **⚠️ Conda Users:** If a Conda environment (`(base)`) is active, run `conda deactivate` before building or launching ROS 2 nodes to avoid Python library conflicts.

### 1. Build the Workspace
```bash
cd ~/ros2_ws
colcon build --packages-select scorpion_hexapod
source install/setup.bash
```

### 2. Launch Gazebo Simulation *(Terminal 1)*
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
ros2 launch scorpion_hexapod gazebo.launch.py
```
Wait until the terminal logs:
```text
[spawner]: Configured and activated hexapod_position_controller
```

### 3. Run Tripod Gait Teleoperation *(Terminal 2)*
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
python3 ~/ros2_ws/src/scorpion_hexapod/scripts/walk_hexapod.py
```

---

<div align="center">

**Built with precision for the Scorpion Hexapod Robotics Team**  
*ROS 2 Jazzy • Gazebo Sim • 18-DOF Kinematics*

</div>
