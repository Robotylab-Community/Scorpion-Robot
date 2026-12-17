<div align="center">

<a name="top"></a>

<img src="./Documentation/scorpion-360.gif" width="100%" alt="Scorpion Robot">

<br><br>

<img src="https://readme-typing-svg.demolab.com?font=Orbitron&weight=700&size=28&duration=3200&pause=1200&color=FFCA30&center=true&vCenter=true&width=850&height=65&lines=SCORPION+ROBOT;BIO-INSPIRED+ROBOTICS;INTELLIGENT+LOCOMOTION;COMPUTER+VISION+%26+AI;ROBOTYLAB+COMMUNITY" width="90%" alt="Scorpion Robot">

<p align="center">
<b>ROBOTICS &nbsp; / &nbsp; ARTIFICIAL INTELLIGENCE &nbsp; / &nbsp; SIMULATION</b>
</p>

<img src="https://img.shields.io/badge/STATUS-IN_DEVELOPMENT-FFCA30?style=for-the-badge&labelColor=08080D">
<img src="https://img.shields.io/badge/PLATFORM-HEXAPOD-FFCA30?style=for-the-badge&labelColor=08080D">
<img src="https://img.shields.io/badge/TEAM-ROBOTYLAB-FFCA30?style=for-the-badge&labelColor=08080D">

<br><br>

<a href="#overview">
<img src="https://img.shields.io/badge/01_OVERVIEW-08080D?style=for-the-badge&logo=readme&logoColor=FFCA30">
</a>
<a href="#architecture">
<img src="https://img.shields.io/badge/02_ARCHITECTURE-08080D?style=for-the-badge&logo=diagramsdotnet&logoColor=FFCA30">
</a>
<a href="#systems">
<img src="https://img.shields.io/badge/03_SYSTEMS-08080D?style=for-the-badge&logo=arduino&logoColor=FFCA30">
</a>
<a href="#technology">
<img src="https://img.shields.io/badge/04_TECHNOLOGY-08080D?style=for-the-badge&logo=git&logoColor=FFCA30">
</a>

<br>

<a href="#modules">
<img src="https://img.shields.io/badge/05_MODULES-08080D?style=for-the-badge&logo=github&logoColor=FFCA30">
</a>
<a href="#installation">
<img src="https://img.shields.io/badge/06_SETUP-08080D?style=for-the-badge&logo=gnubash&logoColor=FFCA30">
</a>
<a href="#roadmap">
<img src="https://img.shields.io/badge/07_ROADMAP-08080D?style=for-the-badge&logo=gitbook&logoColor=FFCA30">
</a>
<a href="#team">
<img src="https://img.shields.io/badge/08_TEAM-08080D?style=for-the-badge&logo=github&logoColor=FFCA30">
</a>

<br><br>

<a href="./Documentation/scorpion-viewer.html?raw=true">
<img src="https://img.shields.io/badge/EXPLORE_360°_MODEL-FFCA30?style=for-the-badge&logo=html5&logoColor=08080D" height="40">
</a>

<br><br>

<sub>ROTATE &nbsp; • &nbsp; PAUSE &nbsp; • &nbsp; INSPECT &nbsp; • &nbsp; EXPLORE</sub>

<br>

<sub>Download the interactive viewer and open it in your browser.</sub>

<br><br>

---

<a name="overview"></a>

<h2 align="center">◈ &nbsp; 01 &nbsp; / &nbsp; PROJECT OVERVIEW</h2>

<p align="center">
<strong>Inspired by nature. Engineered through robotics.</strong>
</p>

<p align="center">
Scorpion is a bio-inspired robotic platform developed by RobotyLab Community,
combining mechanical engineering, artificial intelligence, computer vision
and physics-based simulation.
</p>

<p align="center">
The project explores coordinated locomotion, environmental perception
and intelligent robotic control through a modular software architecture.
</p>

<br>

<table align="center">
<tr>

<td align="center" width="210">
<h1>06</h1>
<b>ARTICULATED LEGS</b>
<br>
<sub>Hexapod locomotion</sub>
</td>

<td align="center" width="210">
<h1>02</h1>
<b>MECHANICAL PINCERS</b>
<br>
<sub>Object manipulation</sub>
</td>

<td align="center" width="210">
<h1>01</h1>
<b>SEGMENTED TAIL</b>
<br>
<sub>Articulated structure</sub>
</td>

</tr>
</table>

<br>

<img src="./Documentation/scorpion-systems.svg" width="100%" alt="Animated robotic systems">

<br>

<sub>VISION TRACKING &nbsp; / &nbsp; TRIPOD GAIT &nbsp; / &nbsp; SIMULATED TELEMETRY</sub>

<br><br>

<details align="center">
<summary><b>◉ &nbsp; TECHNICAL SPECIFICATIONS</b></summary>

<br>

<table align="center">
<tr>
<th align="center">Parameter</th>
<th align="center">Specification</th>
</tr>
<tr>
<td align="center">Robot Classification</td>
<td align="center">Bio-inspired Hexapod</td>
</tr>
<tr>
<td align="center">Mechanical Structure</td>
<td align="center">Segmented Chassis</td>
</tr>
<tr>
<td align="center">Locomotion</td>
<td align="center">Six Articulated Legs</td>
</tr>
<tr>
<td align="center">Manipulation</td>
<td align="center">Dual Mechanical Pincers</td>
</tr>
<tr>
<td align="center">Tail Structure</td>
<td align="center">Articulated Segments</td>
</tr>
<tr>
<td align="center">Planned Walking Pattern</td>
<td align="center">Alternating Tripod Gait</td>
</tr>
<tr>
<td align="center">Simulation Environment</td>
<td align="center">Gazebo</td>
</tr>
<tr>
<td align="center">Control Interface</td>
<td align="center">Flutter Prototype</td>
</tr>
<tr>
<td align="center">Development Status</td>
<td align="center">In Development</td>
</tr>
</table>

<br>

<sub>The interactive model is reconstructed from a CAD reference. Hidden geometry is approximate.</sub>

</details>

<br>

---

<a name="architecture"></a>

<h2 align="center">⬡ &nbsp; 02 &nbsp; / &nbsp; SYSTEM ARCHITECTURE</h2>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=17&duration=2800&pause=900&color=FFCA30&center=true&vCenter=true&width=700&lines=PERCEPTION+%E2%86%92+PLANNING+%E2%86%92+CONTROL;SENSOR+INPUT+%E2%86%92+INTELLIGENT+DECISIONS;KINEMATICS+%E2%86%92+ROBOT+MOTION" width="90%">

<p align="center">
The proposed architecture separates perception, decision-making,
motion planning and low-level control into independent software modules.
</p>

<br>

```mermaid
flowchart TD

A[Camera and Sensors] --> B[Computer Vision]
B --> C[AI Detection Engine]
C --> D{Valid Detection?}

D -->|Yes| E[Mission Manager]
D -->|No| F[Hold Position]

E --> G[Motion Planning]
G --> H[Inverse Kinematics]
H --> I[Joint Controller]

I --> J[Gazebo Simulation]
I --> K[Physical Prototype]

J --> L[Telemetry]
K --> L

L --> M[Flutter Dashboard]

classDef gold fill:#FFCA30,stroke:#FFCA30,color:#08080D,stroke-width:2px
classDef dark fill:#08080D,stroke:#FFCA30,color:#FFFFFF,stroke-width:2px
classDef secondary fill:#202027,stroke:#66666F,color:#FFFFFF

class A,C,E,H,M gold
class B,G,I,J,K,L dark
class D,F secondary
```

<br>

<a href="./ComputerVision/">
<img src="https://img.shields.io/badge/INPUT-CAMERA-FFCA30?style=flat-square&labelColor=08080D">
</a>

&nbsp; ➜ &nbsp;

<a href="./AI/">
<img src="https://img.shields.io/badge/PROCESSING-AI-FFCA30?style=flat-square&labelColor=08080D">
</a>

&nbsp; ➜ &nbsp;

<a href="./MotionControl/">
<img src="https://img.shields.io/badge/OUTPUT-MOTION-FFCA30?style=flat-square&labelColor=08080D">
</a>

<br><br>

---

<a name="systems"></a>

<h2 align="center">⚙ &nbsp; 03 &nbsp; / &nbsp; ROBOTIC SYSTEMS</h2>

<sub>SELECT A MODULE TO EXPLORE ITS TECHNICAL DETAILS</sub>

<br><br>

<details align="center">
<summary><b>◉ &nbsp; 01 &nbsp; COMPUTER VISION & ARTIFICIAL INTELLIGENCE</b></summary>

<br>

<img src="https://skillicons.dev/icons?i=python,opencv,pytorch">

<h3>Visual Perception</h3>

<p align="center">
The perception system is designed to transform camera frames into structured
information for robotic decision-making and motion planning.
</p>

<table align="center">
<tr>
<th align="center">Processing Stage</th>
<th align="center">Function</th>
</tr>
<tr>
<td align="center">Frame Acquisition</td>
<td align="center">Capture camera input</td>
</tr>
<tr>
<td align="center">Preprocessing</td>
<td align="center">Prepare image data</td>
</tr>
<tr>
<td align="center">Object Detection</td>
<td align="center">Identify objects</td>
</tr>
<tr>
<td align="center">Localization</td>
<td align="center">Calculate image coordinates</td>
</tr>
<tr>
<td align="center">Data Output</td>
<td align="center">Generate structured detection data</td>
</tr>
</table>

<h3>Example Detection Output</h3>

```json
{
  "target_detected": true,
  "target_class": "marker",
  "confidence": 0.96,
  "center_x": 160,
  "center_y": 240,
  "width": 120,
  "height": 180
}
```

<h3>Image Coordinate Analysis</h3>

$$e_x = x_{target} - \frac{W}{2}$$

$$e_y = y_{target} - \frac{H}{2}$$

<p align="center">
The horizontal and vertical offsets represent the displacement
between the detected object and the image center.
</p>

<br>

<a href="./AI/">
<img src="https://img.shields.io/badge/ARTIFICIAL_INTELLIGENCE-FFCA30?style=for-the-badge&logo=python&logoColor=08080D">
</a>

<a href="./ComputerVision/">
<img src="https://img.shields.io/badge/COMPUTER_VISION-08080D?style=for-the-badge&logo=opencv&logoColor=FFCA30">
</a>

</details>

<br>

<details align="center">
<summary><b>⬡ &nbsp; 02 &nbsp; KINEMATICS & LOCOMOTION</b></summary>

<br>

<img src="https://skillicons.dev/icons?i=cpp,python,ros">

<h3>Mathematical Motion Modeling</h3>

<p align="center">
The locomotion system translates desired foot positions into coordinated
joint movements through mathematical kinematic models.
</p>

<h3>Forward Kinematics</h3>

$$\mathbf{p}=f(\mathbf{q})$$

<h3>Inverse Kinematics</h3>

$$f(\mathbf{q})=\mathbf{p}_{desired}$$

<p align="center">
The inverse kinematics solver searches for joint angles that reach
the desired foot position while respecting mechanical limits.
</p>

<h3>Two-Link Planar Leg Model</h3>

$$x=L_1\cos(\theta_1)+L_2\cos(\theta_1+\theta_2)$$

$$y=L_1\sin(\theta_1)+L_2\sin(\theta_1+\theta_2)$$

<p align="center">
These equations illustrate a simplified two-link section of a leg.
The complete model depends on the final mechanical geometry.
</p>

<h3>Alternating Tripod Gait</h3>

<table align="center">
<tr>
<th align="center">Group A</th>
<th align="center">Group B</th>
</tr>
<tr>
<td align="center">Left Front</td>
<td align="center">Right Front</td>
</tr>
<tr>
<td align="center">Right Middle</td>
<td align="center">Left Middle</td>
</tr>
<tr>
<td align="center">Left Rear</td>
<td align="center">Right Rear</td>
</tr>
</table>

<br>

<p align="center">
Each tripod alternates between stance and swing phases.
One group supports the body while the opposite group advances.
</p>

<a href="./Kinematics/">
<img src="https://img.shields.io/badge/KINEMATICS-FFCA30?style=for-the-badge&logo=cplusplus&logoColor=08080D">
</a>

<a href="./MotionControl/">
<img src="https://img.shields.io/badge/MOTION_CONTROL-08080D?style=for-the-badge&logo=ros&logoColor=FFCA30">
</a>

</details>

<br>

<details align="center">
<summary><b>◇ &nbsp; 03 &nbsp; PHYSICS SIMULATION & DIGITAL TWIN</b></summary>

<br>

<img src="https://skillicons.dev/icons?i=ros,linux,cpp">

<h3>Gazebo Simulation</h3>

<p align="center">
The project aims to develop a digital representation of the physical
robot for testing mechanical behavior and control algorithms
before hardware integration.
</p>

<table align="center">
<tr>
<th align="center">Simulation Area</th>
<th align="center">Engineering Objective</th>
</tr>
<tr>
<td align="center">Gravity</td>
<td align="center">Evaluate physical behavior</td>
</tr>
<tr>
<td align="center">Friction</td>
<td align="center">Analyze ground interaction</td>
</tr>
<tr>
<td align="center">Joint Limits</td>
<td align="center">Validate movement constraints</td>
</tr>
<tr>
<td align="center">Collision</td>
<td align="center">Inspect mechanical interference</td>
</tr>
<tr>
<td align="center">Stability</td>
<td align="center">Evaluate balance</td>
</tr>
<tr>
<td align="center">Locomotion</td>
<td align="center">Test coordinated walking</td>
</tr>
</table>

<br>

<a href="./Gazebo/">
<img src="https://img.shields.io/badge/GAZEBO_SIMULATION-FFCA30?style=for-the-badge&logo=ros&logoColor=08080D">
</a>

</details>

<br>

<details align="center">
<summary><b>▣ &nbsp; 04 &nbsp; CONTROL PANEL & TELEMETRY</b></summary>

<br>

<img src="https://skillicons.dev/icons?i=flutter,dart">

<h3>Robot Control Interface</h3>

<p align="center">
The Flutter dashboard provides a graphical interface for monitoring
the simulated robot and interacting with its controls.
</p>

<table align="center">
<tr>
<th align="center">Module</th>
<th align="center">Purpose</th>
</tr>
<tr>
<td align="center">Dashboard</td>
<td align="center">System overview</td>
</tr>
<tr>
<td align="center">Vision</td>
<td align="center">Camera visualization</td>
</tr>
<tr>
<td align="center">Face Database</td>
<td align="center">Profile management</td>
</tr>
<tr>
<td align="center">Map</td>
<td align="center">Position visualization</td>
</tr>
<tr>
<td align="center">Controls</td>
<td align="center">Movement commands</td>
</tr>
<tr>
<td align="center">Telemetry</td>
<td align="center">Robot state monitoring</td>
</tr>
</table>

<br>

<sub>The current prototype uses simulated telemetry and sample video.</sub>

<br><br>

<a href="https://github.com/Robotylab-Community/Scorpion-Robot/pull/1">
<img src="https://img.shields.io/badge/VIEW_FLUTTER_PROTOTYPE-FFCA30?style=for-the-badge&logo=flutter&logoColor=08080D">
</a>

</details>

<br>

<details align="center">
<summary><b>⚙ &nbsp; 05 &nbsp; MECHANICAL DESIGN & HARDWARE</b></summary>

<h3>Mechanical Engineering</h3>

<p align="center">
The mechanical structure combines a segmented body,
articulated legs, independently mounted pincers and a flexible tail assembly.
</p>

<table align="center">
<tr>
<th align="center">Component</th>
<th align="center">Engineering Focus</th>
</tr>
<tr>
<td align="center">Chassis</td>
<td align="center">Weight distribution</td>
</tr>
<tr>
<td align="center">Leg Assembly</td>
<td align="center">Mobility and stability</td>
</tr>
<tr>
<td align="center">Servo System</td>
<td align="center">Joint actuation</td>
</tr>
<tr>
<td align="center">Pincers</td>
<td align="center">Mechanical interaction</td>
</tr>
<tr>
<td align="center">Power System</td>
<td align="center">Energy management</td>
</tr>
</table>

<br>

<a href="./Hardware/">
<img src="https://img.shields.io/badge/HARDWARE-FFCA30?style=for-the-badge&logo=arduino&logoColor=08080D">
</a>

</details>

<br>

<details align="center">
<summary><b>⌖ &nbsp; 06 &nbsp; NAVIGATION & SLAM</b></summary>

<h3>Environmental Awareness</h3>

<p align="center">
Future development will focus on localization, environmental mapping,
obstacle avoidance and autonomous navigation.
</p>

<br>

<a href="./Navigation/">
<img src="https://img.shields.io/badge/NAVIGATION-FFCA30?style=for-the-badge">
</a>

<a href="./SLAM/">
<img src="https://img.shields.io/badge/SLAM-08080D?style=for-the-badge">
</a>

</details>

<br><br>

---

<a name="technology"></a>

<h2 align="center">⌘ &nbsp; 04 &nbsp; / &nbsp; TECHNOLOGY STACK</h2>

<br>

<img src="https://skillicons.dev/icons?i=python,cpp,opencv,pytorch,ros,flutter,dart,linux,git,github,vscode&perline=6" width="60%" alt="Technology Stack">

<br><br>

<table align="center">
<tr>
<th align="center">Technology</th>
<th align="center">Application</th>
</tr>
<tr>
<td align="center">Python</td>
<td align="center">Artificial Intelligence & Computer Vision</td>
</tr>
<tr>
<td align="center">C++</td>
<td align="center">Robotic Control Algorithms</td>
</tr>
<tr>
<td align="center">OpenCV</td>
<td align="center">Image Processing</td>
</tr>
<tr>
<td align="center">PyTorch</td>
<td align="center">Deep Learning</td>
</tr>
<tr>
<td align="center">ROS 2</td>
<td align="center">Robotic Communication</td>
</tr>
<tr>
<td align="center">Gazebo</td>
<td align="center">Physics Simulation</td>
</tr>
<tr>
<td align="center">Flutter & Dart</td>
<td align="center">Control Interface</td>
</tr>
<tr>
<td align="center">Git & GitHub</td>
<td align="center">Version Control</td>
</tr>
</table>

<br>

<sub>The technology stack includes prototype dependencies and planned development tools.</sub>

<br><br>

---

<a name="modules"></a>

<h2 align="center">▦ &nbsp; 05 &nbsp; / &nbsp; SOFTWARE MODULES</h2>

<br>

<table align="center">
<tr>
<th align="center">Subsystem</th>
<th align="center">Repository Modules</th>
</tr>

<tr>
<td align="center"><b>Perception</b></td>
<td align="center">
<a href="./AI/">AI</a> ·
<a href="./ComputerVision/">Computer Vision</a> ·
<a href="./Audio/">Audio</a>
</td>
</tr>

<tr>
<td align="center"><b>Locomotion</b></td>
<td align="center">
<a href="./Kinematics/">Kinematics</a> ·
<a href="./MotionControl/">Motion Control</a>
</td>
</tr>

<tr>
<td align="center"><b>Simulation</b></td>
<td align="center">
<a href="./Gazebo/">Gazebo</a> ·
<a href="./Hardware/">Hardware</a>
</td>
</tr>

<tr>
<td align="center"><b>Navigation</b></td>
<td align="center">
<a href="./SLAM/">SLAM</a> ·
<a href="./Navigation/">Navigation</a> ·
<a href="./MissionManager/">Mission Manager</a>
</td>
</tr>

<tr>
<td align="center"><b>Interface</b></td>
<td align="center">
<a href="./GUI/">GUI</a> ·
<a href="./Communication/">Communication</a>
</td>
</tr>

<tr>
<td align="center"><b>Data Management</b></td>
<td align="center">
<a href="./Data/">Data</a> ·
<a href="./Memory/">Memory</a> ·
<a href="./Config/">Configuration</a>
</td>
</tr>

<tr>
<td align="center"><b>Development</b></td>
<td align="center">
<a href="./Scripts/">Scripts</a> ·
<a href="./Tests/">Tests</a> ·
<a href="./Documentation/">Documentation</a>
</td>
</tr>

</table>

<br><br>

---

<a name="installation"></a>

<h2 align="center">ϟ &nbsp; 06 &nbsp; / &nbsp; GETTING STARTED</h2>

<h3>Clone the Repository</h3>

```bash
git clone https://github.com/Robotylab-Community/Scorpion-Robot.git
cd Scorpion-Robot
```

<details align="center">
<summary><b>▸ &nbsp; RUN THE FLUTTER DASHBOARD</b></summary>

<br>

Install Flutter and Chrome before running the dashboard prototype.

```bash
flutter doctor
git fetch origin refs/pull/1/head
git worktree add --detach ../scorpion-gui FETCH_HEAD
cd ../scorpion-gui/GUI
flutter pub get
flutter run -d chrome
```

<h3>Testing & Validation</h3>

```bash
flutter analyze
flutter test
```

</details>

<br>

<details align="center">
<summary><b>▸ &nbsp; DEVELOPMENT GUIDELINES</b></summary>

<br>

Create an independent feature branch.

```bash
git switch -c feature/module-name
```

Record your changes after testing.

```bash
git add .
git commit -m "Implement module functionality"
git push origin feature/module-name
```

Open a pull request with a technical description and testing results.

</details>

<br><br>

---

<a name="roadmap"></a>

<h2 align="center">◫ &nbsp; 07 &nbsp; / &nbsp; DEVELOPMENT ROADMAP</h2>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=16&duration=3000&pause=1000&color=FFCA30&center=true&vCenter=true&width=700&lines=DESIGN+%E2%86%92+DEVELOPMENT+%E2%86%92+SIMULATION;SIMULATION+%E2%86%92+INTEGRATION+%E2%86%92+VALIDATION" width="90%">

<br><br>

<table align="center">
<tr>
<th align="center">Phase</th>
<th align="center">Milestone</th>
<th align="center">Stage</th>
</tr>

<tr>
<td align="center">01</td>
<td align="center">Project Architecture</td>
<td align="center"><img src="https://img.shields.io/badge/ESTABLISHED-FFCA30?style=flat-square"></td>
</tr>

<tr>
<td align="center">02</td>
<td align="center">Mechanical Design</td>
<td align="center"><img src="https://img.shields.io/badge/INITIAL_DESIGN-FFCA30?style=flat-square"></td>
</tr>

<tr>
<td align="center">03</td>
<td align="center">Control Dashboard</td>
<td align="center"><img src="https://img.shields.io/badge/PROTOTYPE-FFCA30?style=flat-square"></td>
</tr>

<tr>
<td align="center">04</td>
<td align="center">AI and Kinematics</td>
<td align="center"><img src="https://img.shields.io/badge/PLANNED-17181E?style=flat-square"></td>
</tr>

<tr>
<td align="center">05</td>
<td align="center">Gazebo Integration</td>
<td align="center"><img src="https://img.shields.io/badge/PLANNED-17181E?style=flat-square"></td>
</tr>

<tr>
<td align="center">06</td>
<td align="center">Hardware Assembly</td>
<td align="center"><img src="https://img.shields.io/badge/PLANNED-17181E?style=flat-square"></td>
</tr>

<tr>
<td align="center">07</td>
<td align="center">Autonomous Navigation</td>
<td align="center"><img src="https://img.shields.io/badge/PLANNED-17181E?style=flat-square"></td>
</tr>

</table>

<br><br>

---

<a name="team"></a>

<h2 align="center">◈ &nbsp; 08 &nbsp; / &nbsp; PROJECT TEAM</h2>

<img src="https://readme-typing-svg.demolab.com?font=Orbitron&weight=600&size=19&duration=3500&pause=1500&color=FFCA30&center=true&vCenter=true&width=650&lines=ROBOTYLAB+COMMUNITY;MEET+THE+ENGINEERING+TEAM" width="80%">

<br><br>

<p align="center">

<a href="https://github.com/Zeynahalill">
<img src="https://wsrv.nl/?url=github.com/Zeynahalill.png&w=140&h=140&fit=cover&mask=circle&output=png" width="70" height="70" alt="Zeyna Halil" title="Zeyna Halil — Project Lead">
</a>

<br>

<a href="https://github.com/Zeynahalill">
<b>Zeyna Halil</b>
</a>

<br>

<img src="https://img.shields.io/badge/PROJECT_LEAD-FFCA30?style=flat-square&logo=github&logoColor=08080D">

</p>

<br>

<p align="center">

<a href="https://github.com/Ahmedrahhal">
<img src="https://wsrv.nl/?url=github.com/Ahmedrahhal.png&w=120&h=120&fit=cover&mask=circle&output=png" width="60" height="60" alt="Ahmedrahhal" title="Ahmedrahhal">
</a>

&nbsp;&nbsp;

<a href="https://github.com/yusufbassem7">
<img src="https://wsrv.nl/?url=github.com/yusufbassem7.png&w=120&h=120&fit=cover&mask=circle&output=png" width="60" height="60" alt="yusufbassem7" title="yusufbassem7">
</a>

&nbsp;&nbsp;

<a href="https://github.com/rahim9turk-glitch">
<img src="https://wsrv.nl/?url=github.com/rahim9turk-glitch.png&w=120&h=120&fit=cover&mask=circle&output=png" width="60" height="60" alt="rahim9turk-glitch" title="rahim9turk-glitch">
</a>

&nbsp;&nbsp;

<a href="https://github.com/qusay-tahan">
<img src="https://wsrv.nl/?url=github.com/qusay-tahan.png&w=120&h=120&fit=cover&mask=circle&output=png" width="60" height="60" alt="qusay-tahan" title="qusay-tahan">
</a>

&nbsp;&nbsp;

<a href="https://github.com/alesaralkateb-debug">
<img src="https://wsrv.nl/?url=github.com/alesaralkateb-debug.png&w=120&h=120&fit=cover&mask=circle&output=png" width="60" height="60" alt="alesaralkateb-debug" title="alesaralkateb-debug">
</a>

</p>

<p align="center">
<sub>
<a href="https://github.com/Ahmedrahhal">Ahmedrahhal</a>
&nbsp; · &nbsp;
<a href="https://github.com/yusufbassem7">yusufbassem7</a>
&nbsp; · &nbsp;
<a href="https://github.com/rahim9turk-glitch">rahim9turk-glitch</a>
&nbsp; · &nbsp;
<a href="https://github.com/qusay-tahan">qusay-tahan</a>
&nbsp; · &nbsp;
<a href="https://github.com/alesaralkateb-debug">alesaralkateb-debug</a>
</sub>
</p>

<br>

<sub>ROBOTICS &nbsp; • &nbsp; SOFTWARE &nbsp; • &nbsp; ELECTRONICS &nbsp; • &nbsp; MECHANICAL ENGINEERING</sub>

<br><br>

---

<h2 align="center">◉ &nbsp; PROJECT ACTIVITY</h2>

<p align="center">

<a href="https://github.com/Robotylab-Community/Scorpion-Robot/commits/main">
<img src="https://img.shields.io/github/last-commit/Robotylab-Community/Scorpion-Robot?style=for-the-badge&color=FFCA30&labelColor=08080D&logo=github&logoColor=FFCA30">
</a>

<a href="https://github.com/Robotylab-Community/Scorpion-Robot/graphs/contributors">
<img src="https://img.shields.io/github/contributors/Robotylab-Community/Scorpion-Robot?style=for-the-badge&color=FFCA30&labelColor=08080D&logo=github&logoColor=FFCA30">
</a>

<a href="https://github.com/Robotylab-Community/Scorpion-Robot/issues">
<img src="https://img.shields.io/github/issues/Robotylab-Community/Scorpion-Robot?style=for-the-badge&color=FFCA30&labelColor=08080D&logo=github&logoColor=FFCA30">
</a>

</p>

<br>

<a href="https://github.com/Robotylab-Community">
<img src="https://img.shields.io/badge/ROBOTYLAB_COMMUNITY-FFCA30?style=for-the-badge&logo=github&logoColor=08080D" height="36">
</a>

<br><br>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=15&duration=3500&pause=1500&color=FFCA30&center=true&vCenter=true&width=700&lines=DESIGNED+AND+DEVELOPED+BY+ROBOTYLAB;BUILDING+INTELLIGENT+ROBOTIC+SYSTEMS" width="85%">

<br>

<a href="#top">
<img src="https://img.shields.io/badge/↑_BACK_TO_TOP-08080D?style=for-the-badge">
</a>

<br><br>

---

<br>

<a href="https://hits.sh/github.com/Robotylab-Community/Scorpion-Robot/">
<img src="https://hits.sh/github.com/Robotylab-Community/Scorpion-Robot.svg?style=for-the-badge&label=PROJECT%20VIEWS&color=FFCA30&labelColor=08080D" alt="Project Views">
</a>

<br><br>

</div>
