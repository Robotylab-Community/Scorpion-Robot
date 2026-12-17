<p align="center">
  <img src="./Documentation/scorpion-360.gif" width="100%">
</p>
<p align="center">
  <img src="./Documentation/scorpion-360.gif" width="100%" alt="Scorpion Robot 360°">
</p>

<h1 align="center">SCORPION ROBOT</h1>

<p align="center">
  <strong>Bio-Inspired Robotics • Computer Vision • Intelligent Motion</strong>
</p>

<p align="center">
  Designed and developed by the RobotyLab Community
</p>

<p align="center">
  <img src="https://img.shields.io/badge/STATUS-IN%20DEVELOPMENT-FFCC00?style=for-the-badge&labelColor=101010">
  <img src="https://img.shields.io/badge/ROBOTICS-HEXAPOD-FFCC00?style=for-the-badge&labelColor=101010">
  <img src="https://img.shields.io/badge/TEAM-ROBOTYLAB-FFCC00?style=for-the-badge&labelColor=101010">
</p>

<br>

<p align="center">
  <a href="#overview"><b>OVERVIEW</b></a>
  &nbsp; • &nbsp;
  <a href="#architecture"><b>ARCHITECTURE</b></a>
  &nbsp; • &nbsp;
  <a href="#systems"><b>SYSTEMS</b></a>
  &nbsp; • &nbsp;
  <a href="#technology"><b>TECHNOLOGY</b></a>
  &nbsp; • &nbsp;
  <a href="#roadmap"><b>ROADMAP</b></a>
  &nbsp; • &nbsp;
  <a href="#team"><b>TEAM</b></a>
</p>

---

<h2 id="overview">01 — Project Overview</h2>

**Scorpion** is a bio-inspired robotic platform developed by RobotyLab Community, combining mechanical engineering, artificial intelligence, computer vision and robotic simulation.

Inspired by the movement and physical structure of a scorpion, the project explores how a six-legged robotic system can perceive its surroundings, coordinate its movements and interact with its environment.

The robot is designed around three pairs of articulated legs, two front pincers and a segmented mechanical tail.

### Project Objectives

- Develop coordinated multi-legged locomotion.
- Implement forward and inverse kinematics.
- Integrate computer vision and object detection.
- Build a physics-based simulation environment.
- Develop an interactive robot control dashboard.
- Connect software modules with physical hardware.

<br>

<h2 align="center">360° MODEL EXPLORER</h2>

<p align="center">
  <a href="./Documentation/scorpion-viewer.html?raw=true">
    <img src="https://img.shields.io/badge/◉_EXPLORE_3D_MODEL-FFCC00?style=for-the-badge&labelColor=101010">
  </a>
</p>

<p align="center">
  Download the interactive viewer and open it in your browser.
  <br>
  Rotate the model, pause the animation and explore individual subsystems.
</p>

<details>
<summary><b>Model Information</b></summary>

| Component | Description |
|---|---|
| Robot Type | Scorpion-inspired hexapod |
| Locomotion | Six articulated legs |
| Manipulation | Dual mechanical pincers |
| Tail | Articulated segmented structure |
| Control | Modular robotic control system |
| Simulation | Gazebo |
| Development | RobotyLab Community |

The interactive model is a visual reconstruction based on the available CAD reference. Hidden geometry is approximate.

</details>

---

<h2 id="architecture">02 — System Architecture</h2>

The planned software architecture connects perception, decision-making and motion control through independent modules.

```mermaid
flowchart TD
    A[Camera and Sensors] --> B[Computer Vision]
    B --> C[AI Object Detection]
    C --> D{Target Detected?}
    D -->|Yes| E[Mission Manager]
    D -->|No| F[Hold Position]
    E --> G[Motion Planning]
    G --> H[Inverse Kinematics]
    H --> I[Joint Control]
    I --> J[Gazebo Simulation]
    I --> K[Physical Robot]
    J --> L[Telemetry]
    K --> L
    L --> M[Flutter Dashboard]

    classDef yellow fill:#FFCC00,stroke:#FFCC00,color:#111111
    classDef dark fill:#161616,stroke:#FFCC00,color:#FFFFFF

    class A,C,E,H,M yellow
    class B,D,F,G,I,J,K,L dark
```

---

<h2 id="systems">03 — Robotic Systems</h2>

Select a subsystem to explore its functionality.

<details>
<summary><b>◉ &nbsp; Artificial Intelligence & Computer Vision</b></summary>

### Perception System

The perception module is designed to process camera frames and extract information about the surrounding environment.

#### Planned Capabilities

- Real-time object detection
- Human detection
- Target localization
- Bounding box estimation
- Confidence measurement
- Camera integration

#### Example Detection Output

```json
{
  "target_detected": true,
  "target_class": "object",
  "confidence": 0.96,
  "center_x": 320,
  "center_y": 240,
  "width": 120,
  "height": 180
}
```

[Explore AI](./AI/) · [Explore Computer Vision](./ComputerVision/)

</details>

<details>
<summary><b>⬡ &nbsp; Kinematics & Locomotion</b></summary>

### Movement System

The locomotion system focuses on calculating joint angles and coordinating the movement of all six legs.

#### Planned Capabilities

- Forward kinematics
- Inverse kinematics
- Tripod gait
- Joint angle calculation
- Body stabilization
- Movement coordination

[Explore Kinematics](./Kinematics/) · [Motion Control](./MotionControl/)

</details>

<details>
<summary><b>◇ &nbsp; Gazebo Simulation</b></summary>

### Virtual Testing Environment

The simulation environment will allow the team to evaluate the mechanical structure and movement algorithms before physical deployment.

#### Simulation Objectives

- Physics-based motion
- Gravity and friction analysis
- Joint limit validation
- Collision detection
- Balance evaluation
- Virtual sensor testing

[Explore Gazebo](./Gazebo/)

</details>

<details>
<summary><b>▣ &nbsp; Control Panel & Telemetry</b></summary>

### Flutter Dashboard

The Flutter prototype provides a graphical interface for monitoring and controlling the simulated robot.

#### Dashboard Modules

- Robot status
- Battery monitoring
- Camera visualization
- Map and trajectory
- Face database
- Audio and event logs
- Movement controls

The current prototype uses simulated data and sample video.

[Explore GUI](./GUI/) · [View Prototype](https://github.com/Robotylab-Community/Scorpion-Robot/pull/1)

</details>

<details>
<summary><b>⚙ &nbsp; Mechanical Design & Hardware</b></summary>

### Mechanical Structure

The mechanical design combines a segmented chassis with articulated legs, dual pincers and a flexible tail assembly.

#### Engineering Focus

- Lightweight construction
- Structural stability
- Servo integration
- Power distribution
- Mechanical assembly
- Hardware testing

[Explore Hardware](./Hardware/)

</details>

<details>
<summary><b>⌖ &nbsp; Navigation & SLAM</b></summary>

### Environmental Awareness

Future navigation modules will explore localization, mapping and autonomous movement.

- Environmental mapping
- Position estimation
- Obstacle avoidance
- Path planning
- Sensor fusion

[Navigation](./Navigation/) · [SLAM](./SLAM/)

</details>

---

<h2 id="technology">04 — Technology Stack</h2>

<p align="center">
  <img src="https://skillicons.dev/icons?i=python,cpp,opencv,pytorch,flutter,dart,ros,linux,git,github,vscode&perline=6" alt="Technology Stack">
</p>

### Software & Engineering

| Technology | Purpose |
|---|---|
| Python | AI and computer vision development |
| C++ | Robotic control and performance-critical modules |
| OpenCV | Image processing |
| PyTorch | Deep learning experiments |
| ROS 2 | Planned robotic communication infrastructure |
| Gazebo | Physics-based simulation |
| Flutter | Control dashboard |
| Dart | Application development |
| Git | Version control |

Technologies include both prototype dependencies and planned development tools.

---

<h2>05 — Repository Structure</h2>

| Module | Responsibility |
|---|---|
| [AI](./AI/) | Artificial intelligence |
| [Audio](./Audio/) | Audio processing |
| [Communication](./Communication/) | Communication protocols |
| [ComputerVision](./ComputerVision/) | Visual perception |
| [Config](./Config/) | System configuration |
| [Data](./Data/) | Data management |
| [Documentation](./Documentation/) | Technical documentation |
| [GUI](./GUI/) | Graphical control interface |
| [Gazebo](./Gazebo/) | Simulation environment |
| [Hardware](./Hardware/) | Physical components |
| [Kinematics](./Kinematics/) | Mathematical motion models |
| [Memory](./Memory/) | System memory |
| [MissionManager](./MissionManager/) | Mission coordination |
| [MotionControl](./MotionControl/) | Movement execution |
| [Navigation](./Navigation/) | Navigation algorithms |
| [SLAM](./SLAM/) | Localization and mapping |
| [Scripts](./Scripts/) | Development utilities |
| [Tests](./Tests/) | Testing and validation |

---

<h2>06 — Getting Started</h2>

### Clone the Repository

```bash
git clone https://github.com/Robotylab-Community/Scorpion-Robot.git
cd Scorpion-Robot
```

<details>
<summary><b>Run the Flutter Dashboard Prototype</b></summary>

Install Flutter and verify your development environment.

```bash
flutter doctor
```

To preview the GUI submitted in pull request #1, use a separate working directory.

```bash
git fetch origin refs/pull/1/head
git worktree add --detach ../scorpion-gui FETCH_HEAD
cd ../scorpion-gui/GUI
flutter pub get
flutter run -d chrome
```

### Run Tests

```bash
flutter analyze
flutter test
```

</details>

<details>
<summary><b>Development Guidelines</b></summary>

Create a separate branch for each feature.

```bash
git switch -c feature/module-name
```

Commit your changes after testing.

```bash
git add .
git commit -m "Add module functionality"
git push origin feature/module-name
```

Open a pull request and provide a description of the changes, testing steps and observed results.

</details>

---

<h2 id="roadmap">07 — Development Roadmap</h2>

### Phase 01 — Foundation

- [x] Project definition
- [x] Repository architecture
- [x] Initial mechanical design
- [x] Software module organization
- [x] Initial GUI prototype

### Phase 02 — Software Development

- [ ] Computer vision pipeline
- [ ] Object detection integration
- [ ] Kinematic calculations
- [ ] Motion control algorithms
- [ ] Communication infrastructure

### Phase 03 — Simulation

- [ ] Gazebo environment setup
- [ ] Robot model integration
- [ ] Joint control implementation
- [ ] Walking pattern development
- [ ] Stability testing

### Phase 04 — Hardware Integration

- [ ] Mechanical manufacturing
- [ ] Electronic assembly
- [ ] Servo calibration
- [ ] Hardware communication
- [ ] Physical movement testing

### Phase 05 — Autonomous Operation

- [ ] Navigation algorithms
- [ ] Environmental mapping
- [ ] Autonomous movement
- [ ] Full system integration
- [ ] Final performance evaluation

---

<h2 id="team">08 — Project Team</h2>

<p align="center">
  <strong>ROBOTYLAB COMMUNITY</strong>
</p>

<p align="center">
  Robotics • Artificial Intelligence • Software • Electronics • Mechanical Engineering
</p>

Scorpion is developed collaboratively by RobotyLab volunteers across multiple engineering disciplines.

<p align="center">
  <a href="https://github.com/Robotylab-Community/Scorpion-Robot/graphs/contributors">
    <img src="https://contrib.rocks/image?repo=Robotylab-Community/Scorpion-Robot" alt="Project Contributors">
  </a>
</p>

---

<h2 align="center">PROJECT ACTIVITY</h2>

<p align="center">
  <img src="https://img.shields.io/github/last-commit/Robotylab-Community/Scorpion-Robot?style=for-the-badge&color=FFCC00&labelColor=101010">
  <img src="https://img.shields.io/github/contributors/Robotylab-Community/Scorpion-Robot?style=for-the-badge&color=FFCC00&labelColor=101010">
  <img src="https://img.shields.io/github/issues/Robotylab-Community/Scorpion-Robot?style=for-the-badge&color=FFCC00&labelColor=101010">
</p>

<p align="center">
  <a href="https://github.com/Robotylab-Community">
    <img src="https://img.shields.io/badge/ROBOTYLAB-COMMUNITY-FFCC00?style=for-the-badge&logo=github&logoColor=white&labelColor=101010">
  </a>
</p>

<p align="center">
  <sub>Designed and developed with passion by RobotyLab Community.</sub>
</p>

<p align="center">
  <a href="#overview">↑ Back to top</a>
</p>
