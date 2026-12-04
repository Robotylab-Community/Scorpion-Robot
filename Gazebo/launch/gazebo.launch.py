import os
import re
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import IncludeLaunchDescription, SetEnvironmentVariable
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch_ros.actions import Node


def generate_launch_description():
    pkg_name = 'scorpion_hexapod'
    pkg_share = get_package_share_directory(pkg_name)

    urdf_file = os.path.join(pkg_share, 'urdf_xacro', 'scorpion_hexapod.urdf')
    controllers_yaml = os.path.join(pkg_share, 'config', 'hexapod_controllers.yaml')

    # Fallback: resolve repo-root Config/ if launched directly from source tree
    if not os.path.exists(controllers_yaml):
        repo_cfg = os.path.abspath(
            os.path.join(os.path.dirname(__file__), '..', '..', 'Config', 'hexapod_controllers.yaml')
        )
        if os.path.exists(repo_cfg):
            controllers_yaml = repo_cfg

    with open(urdf_file, 'r', encoding='utf-8') as f:
        robot_desc = f.read()

    # Dynamically inject this machine's controllers YAML path into gz_ros2_control
    if 'CONTROLLERS_YAML_PATH' in robot_desc:
        robot_desc = robot_desc.replace('CONTROLLERS_YAML_PATH', controllers_yaml)
    else:
        robot_desc = re.sub(
            r'<parameters>.*?</parameters>',
            f'<parameters>{controllers_yaml}</parameters>',
            robot_desc,
        )

    # Ensure Gazebo Sim can locate package://scorpion_hexapod/meshes/*.STL
    gz_resource_path = SetEnvironmentVariable(
        name='GZ_SIM_RESOURCE_PATH',
        value=os.path.dirname(pkg_share) + ':' + os.environ.get('GZ_SIM_RESOURCE_PATH', ''),
    )

    robot_state_publisher = Node(
        package='robot_state_publisher',
        executable='robot_state_publisher',
        output='screen',
        parameters=[{'robot_description': robot_desc, 'use_sim_time': True}],
    )

    gazebo = IncludeLaunchDescription(
        PythonLaunchDescriptionSource([
            os.path.join(get_package_share_directory('ros_gz_sim'), 'launch', 'gz_sim.launch.py')
        ]),
        launch_arguments={'gz_args': '-r empty.sdf'}.items(),
    )

    spawn_robot = Node(
        package='ros_gz_sim',
        executable='create',
        arguments=['-topic', 'robot_description', '-name', 'scorpion_hexapod', '-z', '0.12'],
        output='screen',
    )

    clock_bridge = Node(
        package='ros_gz_bridge',
        executable='parameter_bridge',
        arguments=['/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock'],
        output='screen',
    )

    joint_state_broadcaster = Node(
        package='controller_manager',
        executable='spawner',
        arguments=['joint_state_broadcaster', '--controller-manager', '/controller_manager'],
        output='screen',
    )

    position_controller = Node(
        package='controller_manager',
        executable='spawner',
        arguments=['hexapod_position_controller', '--controller-manager', '/controller_manager'],
        output='screen',
    )

    return LaunchDescription([
        gz_resource_path,
        robot_state_publisher,
        gazebo,
        spawn_robot,
        clock_bridge,
        joint_state_broadcaster,
        position_controller,
    ])
