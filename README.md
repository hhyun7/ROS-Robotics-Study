# ROS 1 Basic: Talker & Listener (Publish/Subscribe)

이 저장소는 ROS 1 환경에서 가장 기초적인 노드 간 통신 방식인 **Topic (Publish/Subscribe)** 모델을 구현하고 테스트한 실습 패키지입니다.

## 환경 설정 (Environment)
* **OS:** Ubuntu 20.04 (WSL2)
* **ROS Version:** ROS 1 Noetic
* **Build System:** catkin (CMake)

## 핵심 학습 내용 (Concepts Learned)
본 실습을 통해 ROS의 물리적/소프트웨어적 통신 구조를 이해했습니다.

* **ROS Master & Parameter Server:** 노드 간의 통신을 중재하고 서로의 연락처(이름, IP 주소 등)를 등록 및 관리하는 중앙 관제탑 역할을 이해함.
* **Topic 통신 (Publish / Subscribe):** * `Talker` 노드: 지속적으로 메시지를 생성하여 특정 토픽으로 발행(Publish).
    * `Listener` 노드: 해당 토픽을 구독(Subscribe)하여 실시간으로 메시지를 수신.
* **Build System (Catkin & CMake):** * `catkin_make`를 통해 작업 공간(Workspace)을 빌드.
    * `CMakeLists.txt`를 수정하여 작성한 C++ 코드(`talker.cpp`, `listener.cpp`)를 실제 실행 가능한 파일로 변환(컴파일)하는 과정 실습.

## 실행 방법 (How to Run)
아래 명령어를 각각 다른 터미널을 열어 순서대로 실행합니다.

1. **ROS Master 실행**
```bash
roscore
```

2. **Talker 노드 실행(메시지 송신)**
```bash
source ~/catkin_ws/devel/setup.bash
rosrun tutorial talker
```

3. **Listener 노드 실행(메시지 수신)**
```bash
source ~/catkin_ws/devel/setup.bash
rosrun tutorial listener
```