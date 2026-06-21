## 로보틱스 스터디
로봇 소프트웨어 및 제어 시스템을 공부하며 실습한 코드와 기록을 누적하는 공간입니다.

---

# [1] ROS 1 Basic: Talker & Listener (Publish/Subscribe)

ROS 1 환경에서 가장 기초적인 노드 간 통신 방식인 **Topic (Publish/Subscribe)** 모델을 구현하고 테스트한 실습입니다.

## 환경 설정
* **OS:** Ubuntu 20.04 (WSL2)
* **ROS Version:** ROS 1 Noetic
* **Build System:** catkin (CMake)

* **ROS Master & Parameter Server:** 노드 간의 통신을 중재하고 서로의 연락처(이름, IP 주소 등)를 등록 및 관리하는 중앙 관제탑 역할을 이해함.
* **Topic 통신 (Publish / Subscribe):** * `Talker` 노드: 지속적으로 메시지를 생성하여 특정 토픽으로 발행(Publish).
    * `Listener` 노드: 해당 토픽을 구독(Subscribe)하여 실시간으로 메시지를 수신.
* **Build System (Catkin & CMake):** * `catkin_make`를 통해 작업 공간(Workspace)을 빌드.
    * `CMakeLists.txt`를 수정하여 작성한 C++ 코드(`talker.cpp`, `listener.cpp`)를 실제 실행 가능한 파일로 변환(컴파일)하는 과정 실습.

## 실행 방법 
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

---


## [2] MATLAB & URDF 실습: 3자유도 평면 로봇 팔

MATLAB 환경에서 URDF 파일을 불러와 3자유도 평면 로봇 팔(planar3b)을 3D 공간에 시각화하고 특정 자세를 확인하는 실습을 진행했습니다.

### 관련 폴더 및 파일
* `matlab_urdf/`: 이번 실습 소스코드와 결과 사진을 모아둔 폴더
  * `planar3b.urdf`: 로봇의 링크 크기, 색상 및 관절(회전축, 부모-자식 관계)을 정의한 마크업 파일
  * `mycall_planar3.m`: 로봇 모델을 로드하고 설정한 각도로 화면에 띄우는 MATLAB 스크립트 파일

### 학습 및 수정 내용
* **MATLAB 데이터 포맷 설정**: `r.DataFormat = 'row'` 설정을 통해 관절 각도 데이터를 가로 배열(행 벡터) 형태로 에러 없이 입력하는 방법을 익힘.
* **고정 자세 시각화**: `show(r, [0 pi/4 pi/2])` 명령어로 각 관절이 $0$, $45^\circ$, $90^\circ$로 꺾인 고정 상태의 Figure 창을 생성함.
* **카메라 시점 조정**: `view(0, 90)` 명령어를 사용해 Z축 위에서 아래를 똑바로 내려다보는 시점으로 전환하여 평면 로봇의 움직임 확인 지점을 세팅함.

### 실행 방법
MATLAB 명령창에서 해당 폴더로 위치를 맞춘 후 아래 명령어를 실행합니다.

```matlab
mycall
```

---


## [3] SolidWorks & MATLAB 실습: 3자유도 평면 로봇 팔 직접 모델링 및 URDF 변환

 SolidWorks를 이용해 3자유도 평면 로봇 팔의 부품을 직접 모델링하고 조립한 뒤 URDF 패키지로 추출하여 MATLAB에서 검증하는 실습을 진행했습니다.

### 관련 폴더 및 파일
* `solidworks_urdf/`: 이번 실습 소스코드와 3D 모델 원본을 모아둔 폴더
  * `cad_files/`: SolidWorks 원본 파트 및 어셈블리 파일 
  * `planar3_robot/`: `sw2urdf` 플러그인을 통해 추출된 ROS 호환 URDF 패키지 (urdf, meshes 폴더 및 패키지 설정 파일 포함)

### 학습 및 수정 내용
* **부품 조립(Mate) 방식 숙지:** 부품 간 조립 시 모서리 선이 아닌 '꼭짓점 일치'로 메이트를 설정하여 평면 회전을 구현함.
* **회전축(Z축) 좌표계 세팅:** 관절의 회전 중심축이 무조건 Z축을 향하도록 Reference Coordinate System을 설정하여 MATLAB 환경에서 로봇 팔이 벽이 아닌 평면에 맞게 회전하도록 수정함.
* **URDF 추출 및 검증:** 생성된 URDF 패키지를 MATLAB의 `importrobot`으로 불러오고 각 관절에 특정 라디안 값(1.0, -1.5, 0.8)을 입력하여 기구학 체인이 정상 작동함을 최종 확인함.

### 실행 방법
MATLAB 명령창에서 파일이 저장된 폴더로 위치를 맞춘 후 아래 코드를 순서대로 실행합니다.

```matlab
% 1. 로봇 뼈대 및 3D 메쉬 데이터 불러오기
robot = importrobot('planar3_robot/urdf/planar3_robot.urdf');

% 2. 관절별 타겟 각도(라디안) 설정
q = homeConfiguration(robot);
q(1).JointPosition = 1.0; 
q(2).JointPosition = -1.5; 
q(3).JointPosition = 0.8; 

% 3. 설정한 자세로 로봇 3D 시각화
show(robot, q);