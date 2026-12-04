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
![License](https://img.shields.io/badge/Project-Proprietary_Team_Repo-DC2626?style=for-the-badge)

<br/>

**Custom 18-DOF 6-legged Scorpion Hexapod simulation built from our SolidWorks CAD assembly, calibrated for ROS 2 Jazzy & Gazebo Sim (`gz_ros2_control`), featuring real-time Tripod Gait locomotion.**

[Overview](#-project-overview) • [Visual Showcase](#-visual-showcase--demo-videos) • [Environment](#-simulation-environment) • [Joint Kinematics](#-joint-definitions--kinematics) • [Physics Calibration](#-physics--stability-calibration) • [Architecture](#-package-architecture) • [Tripod Gait](#-tripod-gait-locomotion) • [Usage](#-build--execution-guide)

</div>

---

## 🦂 Project Overview

This module contains the complete **ROS 2 Jazzy + Gazebo Sim** simulation environment developed specifically for our **Scorpion Hexapod** robot:

- **Custom Team Assets Included:** Exported STL meshes for the chassis and all 6 articulated legs (`Gazebo/robot_description/meshes/`), calibrated 18-DOF URDF (`Gazebo/urdf_xacro/scorpion_hexapod.urdf`), launch pipeline (`Gazebo/launch/gazebo.launch.py`), controller config (`Config/hexapod_controllers.yaml`), and Tripod Gait node (`Scripts/walk_hexapod.py`).
- **No Copied Open-Source Models:** Only standard system packages (`ros_gz_sim`, `gz_ros2_control`, `ros_gz_bridge`, and Gazebo's built-in `empty.sdf` world) are referenced as dependencies—never duplicated into the repository.
- **Excluded Heavy/Temporary Files:** Raw SolidWorks assemblies (`.SLDASM`/`.SLDPRT`) and colcon build folders (`build/`, `install/`, `log/`) are excluded via `.gitignore`.

---

## 🎬 Visual Showcase & Demo Videos

> **📌 Adding Media on GitHub:**  
> 1. Save your screenshots inside `Gazebo/assets/images/` as `standing_pose.png` and `gazebo_view.png`.  
> 2. Open `Gazebo/README.md` in GitHub's web editor and **drag-and-drop your `.mp4` videos** directly into the section below—GitHub automatically embeds them as playable HTML5 videos.

### 📸 Simulation Renders

| Standing Calibration (`0.0 rad`) | Gazebo Sim & DART Environment |
| :---: | :---: |
| <img src="./assets/images/standing_pose.png" alt="Standing Pose" width="400"/><br/>*Zero-drift standing posture in Gazebo Sim* | <img src="./assets/images/gazebo_view.png" alt="Gazebo View" width="400"/><br/>*18 active revolute joints under `gz_ros2_control`* |

### 🎥 Locomotion Demo Videos

- **Forward Tripod Gait Test:** *(Drag & drop `tripod_walk_demo.mp4` here in GitHub editor)*
- **In-Place Rotation & Stability Test:** *(Drag & drop `rotation_demo.mp4` here in GitHub editor)*

---

## 🖥️ Simulation Environment

| Component | Specification |
| :--- | :--- |
| **Operating System** | Ubuntu 24.04 LTS (Native Linux / WSL2) |
| **ROS 2 Distribution** | ROS 2 Jazzy Jalisco |
| **Physics Simulator** | Gazebo Sim (`ros_gz_sim`) — **DART** Physics Engine |
| **Simulation World** | Built-in `empty.sdf` (Standard flat ground plane) |
| **Control Framework** | `gz_ros2_control` + `ros2_control` |
| **Active Controllers** | `JointGroupPositionController` (18 joints) & `JointStateBroadcaster` |
| **Clock Bridge** | `ros_gz_bridge` (`/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock`) |

### Required System Packages (Ubuntu 24.04 / ROS 2 Jazzy)
```bash
sudo apt update && sudo apt install -y \
  ros-jazzy-ros-gz-sim \
  ros-jazzy-ros-gz-bridge \
  ros-jazzy-gz-ros2-control \
  ros-jazzy-ros2-control \
  ros-jazzy-ros2-controllers
```

---

## 🦾 Joint Definitions & Kinematics

The robot has **6 legs** (`leg1` – `leg6`), each with **3 revolute joints** (`coxa`, `femur`, `tibia`), totaling **18 Degrees of Freedom (18-DOF)**. Coordinate frames and rotation axes were defined in SolidWorks using `SW2URDF` and standardized for `ros2_control`.

### 18-DOF Joint Axis Mapping

| Leg Group | Joint Naming Pattern | Joint Type | Rotation Axis (`xyz`) | Kinematic Function |
| :--- | :--- | :---: | :---: | :--- |
| **Side 1 (`leg1`, `leg2`, `leg3`)** | `leg{1..3}_coxa_joint` | `revolute` | `0  1  0` | Horizontal forward/backward sweep (*Swing*) |
| **Side 1 (`leg1`, `leg2`, `leg3`)** | `leg{1..3}_femur_joint` | `revolute` | `0 -1  0` | Vertical leg elevation (*Lift*) |
| **Side 1 (`leg1`, `leg2`, `leg3`)** | `leg{1..3}_tibia_joint` | `revolute` | `0  0 -1` | Lower leg extension / ground clearance |
| **Side 2 (`leg4`, `leg5`, `leg6`)** | `leg{4..6}_coxa_joint` | `revolute` | `0  1  0` | Horizontal forward/backward sweep (*Swing*) |
| **Side 2 (`leg4`, `leg5`, `leg6`)** | `leg{4..6}_femur_joint` | `revolute` | `0  1  0` | Vertical leg elevation (*Lift*) |
| **Side 2 (`leg4`, `leg5`, `leg6`)** | `leg{4..6}_tibia_joint` | `revolute` | `0  0 -1` | Lower leg extension / ground clearance |

### Actuator Limits & Interfaces

| Parameter | Value | Description |
| :--- | :---: | :--- |
| **Position Limits** | `-1.57` to `+1.57 rad` | $\pm 90^\circ$ mechanical safety envelope per joint |
| **Max Effort (Torque)** | `10.0 N·m` | Sufficient torque to support chassis without overshoot |
| **Max Velocity** | `3.0 rad/s` | Smooth servo speed cap |
| **Command Interface** | `position` | Target angles via `/hexapod_position_controller/commands` |
| **State Interfaces** | `position`, `velocity` | Real-time joint feedback published to `/joint_states` |

---

## ⚙️ Physics & Stability Calibration

To eliminate DART ghost forces, servo oscillation, and ground drift commonly seen in SolidWorks URDF exports, the following calibrations were applied (achieving **`velocity ~ 1e-17 rad/s`** at static rest):

1. **Proportional Gain Calibration (`gz_ros2_control`):**  
   Tuned `position_proportional_gain` to **`0.2`** at **`100 Hz`**, eliminating high-frequency oscillation and involuntary chassis spin.
2. **Collision Geometry Optimization:**  
   - **Visual Meshes:** Original high-detail SolidWorks `.STL` files preserved for rendering.
   - **Foot Contact (`leg{1..6}_tibia_link`):** Replaced dense STL triangles with precision **point-contact spheres** ($r = 0.01\text{ m}$, $\mu_1 = \mu_2 = 1.5$) aligned with each tibia tip vertex.
   - **Chassis (`base_link`):** Simplified to an internal bounding `box`.
   - **Upper Links (`coxa`, `femur`):** Removed internal collision meshes to prevent self-collision push-out forces.
3. **Inertial & Dynamic Stabilization:**  
   - Applied safe minimum leg link mass (`>= 0.05 kg`; chassis `1.088 kg`) and diagonal inertia floor (`>= 0.0005 kg·m²`), zeroing noisy off-diagonal products (`ixy`, `ixz`, `iyz`).
   - Set joint dynamics to `damping = 0.2`, `friction = 0.0` to prevent DART stick-slip drift.
   - Spawn height calibrated to `-z 0.12 m` for a gentle initial touchdown.

---

## 🏗️ Package Architecture

### System Data Flow

```mermaid
flowchart LR
    A["Scripts/walk_hexapod.py<br/>(50 Hz Tripod Gait Teleop)"] -->|Float64MultiArray 18 joints| B["/hexapod_position_controller/commands"]
    B --> C["ros2_control<br/>JointGroupPositionController"]
    C <-->|gz_ros2_control 100 Hz| D["Gazebo Sim<br/>(DART Physics Engine)"]
    D -->|/clock| E["ros_gz_bridge"]
    D -->|Joint States| F["joint_state_broadcaster"]
    F --> G["/joint_states & TF2"]
```

### Repository Layout (Simulation Module)

```text
<repo-root>/
├── Config/
│   └── hexapod_controllers.yaml       # ros2_control 18-joint controller config (100 Hz)
├── Scripts/
│   └── walk_hexapod.py                # Keyboard-controlled Tripod Gait node (50 Hz)
├── Gazebo/                            # ROS 2 Package: scorpion_hexapod
│   ├── assets/
│   │   ├── hero-banner.svg            # Animated visual identity banner
│   │   ├── tripod-gait.svg            # Animated Tripod Gait schematic
│   │   └── images/                    # Simulation screenshots
│   ├── launch/
│   │   └── gazebo.launch.py           # Launches Gazebo, RSP, clock bridge & spawners
│   ├── robot_description/
│   │   └── meshes/                    # Custom SolidWorks STL meshes (body + 6 legs)
│   ├── sensors/                       # Reserved for LiDAR / IMU / Camera plugins
│   ├── urdf_xacro/
│   │   └── scorpion_hexapod.urdf      # Calibrated 18-DOF URDF + gz_ros2_control
│   ├── worlds/                        # Reserved for custom arena worlds
│   ├── CMakeLists.txt
│   ├── package.xml
│   └── README.md
└── .gitignore
```

---

## 🦿 Tripod Gait Locomotion

<div align="center">
  <img src="./assets/tripod-gait.svg" alt="Tripod Gait Schematic" width="95%"/>
</div>

<br/>

The teleoperation controller (`Scripts/walk_hexapod.py`) runs at **50 Hz** (`dt = 0.02 s`) and alternates two triangular support groups so **at least 3 legs stay on the ground** at all times:

- **Tripod Group A:** `leg1`, `leg3`, `leg5` — Phase $\phi$
- **Tripod Group B:** `leg2`, `leg4`, `leg6` — Phase $\phi + \pi$ ($180^\circ$ phase offset)

Sinusoidal trajectory equations per leg:

$$\theta_{\text{femur}} = \max(0,\ \sin(\phi_{\text{leg}})) \cdot A_{\text{lift}} \cdot d_{\text{femur}}$$

$$\theta_{\text{coxa}} = -\cos(\phi_{\text{leg}}) \cdot A_{\text{stride}} \cdot d_{\text{coxa}} \cdot m_{\text{dir}}$$

### Keyboard Controls

| Key | Action | Side 1 Multiplier | Side 2 Multiplier |
| :---: | :--- | :---: | :---: |
| **`W`** | Walk Forward | `+1.0` | `+1.0` |
| **`S`** | Walk Backward | `-1.0` | `-1.0` |
| **`A`** | Rotate Left (CCW) | `-1.0` | `+1.0` |
| **`D`** | Rotate Right (CW) | `+1.0` | `-1.0` |
| **`Space`** | Hold Neutral Standing Pose (`0.0 rad`) | `0.0` | `0.0` |
| **`Q`** | Safe Stop & Exit | — | — |

---

## 🚀 Build & Execution Guide

> **⚠️ Conda Users:** If `(base)` is active in your terminal, run `conda deactivate` before building or running ROS 2 commands.

### 1. Build the Simulation Package
From the root of the cloned repository (or inside your ROS 2 workspace `src/`):
```bash
source /opt/ros/jazzy/setup.bash
colcon build --packages-select scorpion_hexapod
source install/setup.bash
```

### 2. Launch Gazebo Simulation *(Terminal 1)*
```bash
source /opt/ros/jazzy/setup.bash
source install/setup.bash
ros2 launch scorpion_hexapod gazebo.launch.py
```
Wait until the terminal logs:
```text
[spawner]: Configured and activated hexapod_position_controller
```

### 3. Run Tripod Gait Teleoperation *(Terminal 2)*
```bash
source /opt/ros/jazzy/setup.bash
source install/setup.bash
ros2 run scorpion_hexapod walk_hexapod.py
# Or directly: python3 Scripts/walk_hexapod.py
```

---

<div align="center">

**Scorpion Hexapod Robotics Team**  
*ROS 2 Jazzy • Gazebo Sim • 18-DOF Kinematics*

</div>
