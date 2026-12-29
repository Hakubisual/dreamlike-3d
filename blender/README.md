# DREAM_WATER for Blender

`dream_water.blend` holds three compositor node groups (Blender 5.3 or later):

- **DREAM_WATER**: for renders. Inputs Image, Depth (0 far, 1 near), Subject mask (1 subject). Only Image is needed.
- **DREAM_WATER_FOOTAGE**: the same with starting values for ordinary footage.
- **DREAM_Z_TO_DEPTH**: turns the depth pass of a render into the Depth input.

File > Append > `dream_water.blend` > NodeTree, add it in the Compositor between your picture and Group Output. View Transform: Standard. Depth and mask images: Color Space Non-Color. Set Compositor > Device to GPU: about 0.2 s for a 720p frame on an RTX 3090, many times slower on the CPU. Amount 0 gives your picture back.

Moving camera: `python ground.py FRAMES_DIR MASK_DIR ground.json` (numpy, scipy, opencv), then run `ground_keys.py` inside Blender. It fixes light and clouds to the ground.

## 한국어

불러오기
1. 블렌더에서 File > Append > dream_water.blend > NodeTree > DREAM_WATER 선택.
   일반 영상에는 DREAM_WATER_FOOTAGE를 쓰세요. 같은 셰이더이고, 시작값만 영상용입니다 (Grade 0.6 등).
   (에셋 브라우저를 쓰시면 이 파일이 있는 폴더를 라이브러리로 등록하고 끌어다 놓으면 됩니다.)
2. Compositing 화면을 열고 새 노드 트리를 만든 뒤 DREAM_WATER를 추가.
3. Image 또는 Movie Clip 노드 → Image 입력 → 출력은 Group Output(최종)으로 연결.
4. 색 관리: View Transform을 Standard로. (이미 완성된 영상에 쓰는 셰이더입니다.)

입력
- Image: 일반 영상이면 됩니다. 이것만 연결해도 작동합니다.
- Depth(선택): 0은 멀리, 1은 가까이. 빛무늬가 몸과 바닥의 깊이를 따라 휩니다.
- Subject mask(선택): 1은 주인공, 0은 배경. 구름은 뒤로, 빛은 주인공에게 갑니다.
- Depth와 Subject mask 이미지는 Color Space를 Non-Color로 바꾸세요. 그대로 두면 값이 틀어집니다.
  3D 렌더의 깊이 패스는 같은 파일의 DREAM_Z_TO_DEPTH를 거쳐 연결하세요.

슬라이더 (모두 0에서 1, 0이면 꺼짐)
- Amount: 전체 세기. 0이면 원본 그대로.
- Refraction: 물속처럼 화면이 천천히 일렁임.
- Caustics: 물결 빛무늬의 밝기. 흰옷이나 밝은 화면은 0.55쯤이 좋습니다.
- Caustic scale: 0은 크고 느긋한 무늬, 1은 잘고 촘촘한 무늬.
- Caustic speed: 빛무늬의 속도. 0이면 멈춤.
- Clouds: 뒤쪽의 옅은 구름결.
- Halation: 가장 밝은 곳 둘레의 주황빛 번짐.
- Grade: 청록과 주황으로 색을 모음. 피부와 붉은색은 보호되고, 잎의 초록과 하늘의 파랑은 조금 남습니다.
- Lifted blacks: 검정을 부드럽게 띄움.
- Grain: 필름 입자.

Water movement (접힌 칸)
- Loop seconds: 이 시간마다 이음매 없이 반복. 영상 길이에 맞추면 루프가 됩니다.
- Clouds in front: 구름 일부가 주인공 앞을 지나감. 깊이와 마스크가 필요합니다.
- Drift X, Drift Y: 물이 흐르는 방향과 양.

Ground movement (접힌 칸)
- 카메라가 움직이는 영상에서 빛과 구름을 바닥에 붙여 줍니다. 비워 두면 아무 일도 없습니다.
  ground.py로 영상 프레임에서 ground.json을 만들고, ground_keys.py를 블렌더에서 실행하면 키프레임이 들어갑니다.

금붕어에 쓴 값: 기본값 + Caustics 0.8, Clouds in front 0.75, Drift X -0.12, Drift Y 1.0
춤추는 사람 영상에 쓴 값: DREAM_WATER_FOOTAGE의 시작값 그대로 (Grade 0.6, Caustics 0.55, Halation 0.45, Clouds in front 0.3)

속도: 렌더 설정의 Compositor > Device를 GPU로 바꾸세요. RTX 3090에서 720p 한 장에 약 0.2초입니다. CPU로는 수십 배 느립니다.
