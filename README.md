# Clones.Env
Essential Clone Enviornment, For training Large number of Clones Fleet ;)

<img width="1500" height="988" alt="71nqRdYrCeL _AC_SL1500_ jpg" src="https://github.com/user-attachments/assets/46bd6b5d-3027-4e5f-a7a1-6716c63e2a25" />





<div align="center">

```
                        ╔═══════════════════════════╗
                        ║     C L O N E S . E N V   ║
                        ╚═══════════════════════════╝
            _______           _______           _______
           /  ___  \         /  ___  \         /  ___  \
          |  |o_o|  |       |  |o_o|  |       |  |o_o|  |
          |  |___|  |       |  |___|  |       |  |___|  |
         _|__[===]__|_     _|__[===]__|_     _|__[===]__|_
        |  \_/   \_/  |   |  \_/   \_/  |   |  \_/   \_/  |
     ___|   |  _  |   |___|   |  _  |   |___|   |  _  |   |___
    /___\__|_|/ \|_|__/___\___|_|/ \|_|___/___\__|_|/ \|_|__/___\
     CLONE-001        CLONE-002        CLONE-003   ...   CLONE-N
```

# 🤖 Clones.Env

### Essential Clone Environment for Training a Large Fleet of Clones 🦾

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?logo=python&logoColor=white)
![PyTorch](https://img.shields.io/badge/PyTorch-2.x-EE4C2C?logo=pytorch&logoColor=white)
![Gym](https://img.shields.io/badge/API-Gymnasium-0081A5)
![Docker](https://img.shields.io/badge/Docker-ready-2496ED?logo=docker&logoColor=white)
![Status](https://img.shields.io/badge/status-research%20preview-orange)
![License](https://img.shields.io/badge/license-MIT-green)

**Simulate. Parallelize. Clone. Scale.** 🚀

[📖 Overview](#-overview) · [🧠 Research Motivation](#-research-motivation) · [🏗️ Architecture](#️-architecture) · [🗄️ Data Model](#️-data-model-dbms) · [⚡ Quickstart](#-quickstart) · [🧪 Experiments](#-experiments) · [🗺️ Roadmap](#️-roadmap)

</div>

---

## 📖 Overview

**Clones.Env** is the essentials environment layer for training **large fleets of robotic clone agents** in parallel. It is the direct extension of our earlier **Clone Robotics** arm project 🦾 (a custom LLM for fluent robotic-arm mechatronics), generalizing it from *one arm* to *N arms* that learn, share experience, and are evaluated as a fleet.

| Capability | Description |
|---|---|
| 🦾 **Clone Arm Core** | Kinematic + dynamic model of the clone arm (joints, actuators, end-effector) |
| 🧬 **Fleet Spawner** | Spawn, fork and mutate hundreds to thousands of clones from a base policy |
| 🔁 **Vectorized Rollouts** | Batched simulation for high-throughput experience collection |
| 🧠 **LLM Planner Hook** | Natural-language task → sub-goal plan → low-level controller |
| 🗄️ **Experience Store** | Relational schema for episodes, policies, rewards and lineage |
| 📊 **Fleet Telemetry** | Per-clone and fleet-wide metrics, dashboards, reproducible seeds |

---

## 🧠 Research Motivation

Training one robot is a solved-ish problem; training **a fleet whose members share knowledge** is not. Clones.Env is built around four research questions:

1. **RQ1 – Scaling:** How does sample efficiency scale with fleet size *N* under shared vs. independent replay?
2. **RQ2 – Diversity:** Does population-style mutation of clones (physics + policy) improve sim-to-real robustness over a single agent?
3. **RQ3 – Language grounding:** Can an LLM planner reduce reward-engineering effort for multi-step arm tasks?
4. **RQ4 – Lineage:** Does tracking clone ancestry (policy forks) enable better credit assignment and ablations?

### 📚 Related Work & Foundations

- Schulman et al., **PPO**, 2017: stable on-policy optimisation used as the default learner.
- Tobin et al., **Domain Randomization**, 2017: basis for per-clone physics perturbation.
- Jaderberg et al., **Population Based Training**, 2017: inspiration for fleet-level mutation/selection.
- Makoviychuk et al., **Isaac Gym**, 2021 and Todorov et al., **MuJoCo**, 2012: GPU / CPU physics backends for massive parallelism.
- Brohan et al., **RT-2**, 2023: vision-language-action motivation for the planner hook.
- Moritz et al., **Ray**, 2018: distributed execution pattern for fleet orchestration.

> ⚠️ Citations are provided as design inspiration. Verify exact titles/venues before publishing a paper.

---

## 🏗️ Architecture

```
                    ┌────────────────────────────────────────┐
                    │          🗣️  TASK / LLM PLANNER         │
                    │   "pick the red cube and stack it"      │
                    └───────────────────┬────────────────────┘
                                        │ sub-goals
                    ┌───────────────────▼────────────────────┐
                    │          🧬  FLEET CONTROLLER           │
                    │  spawn · fork · mutate · select · kill  │
                    └───┬───────────┬───────────┬────────────┘
                        │           │           │
                 ┌──────▼───┐ ┌─────▼────┐ ┌────▼─────┐
                 │ 🦾 Clone1 │ │ 🦾 Clone2 │ │ 🦾 CloneN │   ← vectorized envs
                 │ policy πᵢ │ │ policy πⱼ │ │ policy πₖ │
                 └──────┬───┘ └─────┬────┘ └────┬─────┘
                        │           │           │
                    ┌───▼───────────▼───────────▼────┐
                    │      🗄️  EXPERIENCE STORE        │
                    │   episodes · rewards · lineage   │
                    └───────────────┬─────────────────┘
                                    │
                    ┌───────────────▼─────────────────┐
                    │  🧠 LEARNER (PPO / SAC / custom)  │
                    └───────────────┬─────────────────┘
                                    │ updated weights
                                    └──────► back to Fleet Controller
```

# Clone ProtoForm SnapShots

<img width="736" height="920" alt="Augmentation Digest EP-2 Empower Your Potential_ The Next Step in Human Evolution - - - #cybernetic #cybernetic #augmentation #cyborg #cyberpunk #cyberart #cybertribe" src="https://github.com/user-attachments/assets/b110779a-0cb3-440d-984a-26caa286dc41" />



<img width="736" height="736" alt="Potassium Stuff" src="https://github.com/user-attachments/assets/1396fa05-8983-4b31-82fa-2f7858d23090" />




### 🔄 Training Loop

```mermaid
flowchart LR
    A[🧬 Spawn Clones] --> B[🌍 Randomize Physics]
    B --> C[🎮 Parallel Rollouts]
    C --> D[🗄️ Log Episodes]
    D --> E[🧠 Update Policy]
    E --> F{📊 Fitness}
    F -->|top-k| G[🔱 Fork & Mutate]
    F -->|bottom-k| H[💀 Retire]
    G --> B
    H --> A
```

---

## 🗄️ Data Model (DBMS)

All fleet state is stored relationally so every result is **queryable and reproducible**.

```mermaid
erDiagram
    FLEET ||--o{ CLONE : contains
    CLONE ||--o{ EPISODE : runs
    CLONE }o--|| POLICY : uses
    POLICY ||--o{ POLICY : "forked_from"
    EPISODE ||--o{ STEP : records
    EPISODE }o--|| TASK : solves
    CLONE ||--|| ARM_CONFIG : has
    EPISODE ||--o{ METRIC : produces

    FLEET {
        uuid fleet_id PK
        string name
        int size
        timestamp created_at
    }
    CLONE {
        uuid clone_id PK
        uuid fleet_id FK
        uuid policy_id FK
        uuid arm_config_id FK
        int generation
        string status
    }
    ARM_CONFIG {
        uuid arm_config_id PK
        int dof
        json joint_limits
        json physics_params
        string end_effector
    }
    POLICY {
        uuid policy_id PK
        uuid parent_policy_id FK
        string algo
        string weights_uri
        json hyperparams
    }
    TASK {
        uuid task_id PK
        string name
        text language_instruction
        json reward_spec
    }
    EPISODE {
        uuid episode_id PK
        uuid clone_id FK
        uuid task_id FK
        int seed
        float total_reward
        bool success
        timestamp started_at
    }
    STEP {
        uuid step_id PK
        uuid episode_id FK
        int t
        json observation
        json action
        float reward
    }
    METRIC {
        uuid metric_id PK
        uuid episode_id FK
        string name
        float value
    }
```

### 🔎 Example Query: Best Lineage per Generation

```sql
SELECT c.generation,
       c.clone_id,
       AVG(e.total_reward) AS mean_reward,
       AVG(e.success::int) AS success_rate
FROM   clone c
JOIN   episode e ON e.clone_id = c.clone_id
GROUP  BY c.generation, c.clone_id
ORDER  BY c.generation, mean_reward DESC;
```

---

## 📁 Repository Structure

```
Clones.Env/
├── 🦾 arms/            # arm models, URDF/MJCF, kinematics
├── 🌍 envs/            # Gymnasium-compatible clone environments
├── 🧬 fleet/           # spawner, mutation, selection, scheduler
├── 🧠 agents/          # PPO / SAC / LLM-planner policies
├── 🗄️ db/              # schema, migrations, queries
├── 📊 telemetry/       # logging, dashboards, evaluation
├── 🧪 experiments/     # configs for RQ1–RQ4
├── 🐳 docker/          # reproducible containers
└── 📘 docs/            # design notes and figures
```

---

## ⚡ Quickstart

```bash
# 1. Clone the repo
git clone https://github.com/<your-username>/Clones.Env.git
cd Clones.Env

# 2. Create environment
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt

# 3. Initialise the experience store
python -m db.init --url sqlite:///clones.db

# 4. Launch a 64-clone fleet
python -m fleet.run --clones 64 --task pick_and_place --algo ppo
```

### 🧩 Minimal API

```python
from clones_env import CloneFleet

fleet = CloneFleet(n_clones=128, task="pick_and_place", seed=42)
obs = fleet.reset()

for _ in range(1_000):
    actions = fleet.act(obs)          # one action per clone
    obs, rew, done, info = fleet.step(actions)

fleet.evolve(top_k=0.25, mutation=0.1)   # fork the best, retire the rest
```

---

## 🧪 Experiments

| ID | Question | Variable | Metric | Status |
|----|----------|----------|--------|--------|
| E1 | Fleet-size scaling | N ∈ {1, 8, 64, 512} | Steps to 90% success | 🔲 planned |
| E2 | Physics diversity | Randomization range | Sim-to-sim transfer gap | 🔲 planned |
| E3 | LLM planner | With / without planner | Reward-design effort, success | 🔲 planned |
| E4 | Lineage tracking | Fork vs. no-fork | Ablation clarity, final reward | 🔲 planned |

> 📌 Results tables are placeholders: fill them with your own measured numbers and seeds. Please report mean ± std over ≥5 seeds.

---

# Experiments & Human Loop Training

<img width="480" height="360" alt="WhatsApp Image 2026-11-26 at 3 14 47 PM" src="https://github.com/user-attachments/assets/f0a3aec4-d941-4e9f-8211-5a08d585c095" />


## 🗺️ Roadmap

- [x] 🦾 Single clone arm model (from Clone Robotics)
- [ ] 🧬 Fleet spawner and vectorized environments
- [ ] 🗄️ Relational experience store and lineage tracking
- [ ] 🧠 LLM planner integration
- [ ] 🌍 Domain randomization suite
- [ ] 📊 Live fleet dashboard
- [ ] 🤖 Sim-to-real transfer to physical arm

---

## 🤝 Contributing

1. 🍴 Fork the repo
2. 🌿 Create a branch: `git checkout -b feat/my-feature`
3. ✅ Add tests and run `pytest`
4. 📬 Open a Pull Request

---

## 🙌 Acknowledgements

Built on the **Clone Robotics** hackathon project (Clone.Ai Robotics Event) and its contributors: **ScallicanIlly**, **Yeezyuss**, **BrockmanD**.

## 📄 License

Released under the **MIT License**. See `LICENSE`.

## 📝 Citation

```bibtex
@software{clones_env_2026,
  title  = {Clones.Env: Essential Clone Environment for Training Large Clone Fleets},
  author = {Shyamasree and contributors},
  year   = {2026},
  url    = {https://github.com/<your-username>/Clones.Env}
}
```

<div align="center">

```
   [o_o]  [o_o]  [o_o]  [o_o]
    /|\    /|\    /|\    /|\      "One clone learns. The fleet remembers."
    / \    / \    / \    / \
```

⭐ **Star the repo if you like building robot armies!** ⭐

</div>

# Optimization & Formations of Proto Clone

<img width="1280" height="720" alt="westworld_0000_Layer-3 jpg" src="https://github.com/user-attachments/assets/aa6b794e-0e45-4df2-b12d-45a4d0f20d0b" />


<img width="1280" height="716" alt="Making_a_host_The_Original" src="https://github.com/user-attachments/assets/0e0889a7-4828-4d6d-878a-4efcf4b96aa3" />



Our pre-print paper is currently available at [IEEE TRO](https://ieeexplore.ieee.org/document/10582478)

Citation:
```
@ARTICLE{10582478,
  author={Xu, Hao and Liu, Peize and Chen, Xinyi and Shen, Shaojie},
  journal={IEEE Transactions on Robotics}, 
  title={$D^{2}$SLAM: Decentralized and Distributed Collaborative Visual-Inertial SLAM System for Aerial Swarm}, 
  year={2024},
  volume={40},
  number={},
  pages={3445-3464},
  keywords={Simultaneous localization and mapping;Robots;Location awareness;State estimation;Accuracy;Optimization;Task analysis;Aerial systems: perception and autonomy;multirobot systems;simultaneous localization and mapping (SLAM);swarms},
  doi={10.1109/TRO.2024.3422003}}
```

## Build
To run $D^2$ SLAM, CUDA support is currently necessary for front-end acceleration. 
$D^2$ SLAM has numerous dependencies, and we recommend compiling $D^2$ SLAM using our Docker image. We provide two Docker images, one for PC and one for the embedded platform, Nvidia Jetson. We have evaluated $D^2$ SLAM on Nvidia Xavier NX.

For details on Docker image compilation, please refer to the [documentation](./docker/README.md).

After building the Docker image, you will also need to [download the CNN models](https://www.dropbox.com/s/gcd0768vcclc9vj/models.zip?dl=0) and put them in the D2SLAM folder.

## Usage
$D^2$ SLAM supports running as a collaborative or mono-robot SLAM system. To start it, simply run:
```
$ roslaunch d2vins quadcam.launch enable_pgo:=true enable_loop:=true # Start with quad-camera omni-directional system, with loop closure detection and $D^2$ PGO enabled
$ roslaunch d2vins tum.launch # Evaluate on TUM datasets
$ roslaunch d2vins realsense.launch # Use RealSense stereo camera
```
## Config
Major configuration files are located in a YAML file. When starting the roslaunch file, you can specify the path by:
```
roslaunch d2vins quadcam.launch config:=your-path-to-config/realsense_d435/d435_single.yaml
```

$D^2$ SLAM is highly configurable, which means there are tens of parameters that can be modified. An example is provided below:
```
%YAML:1.0

#inputs
imu: 1   # 1 or 0. If 1, the IMU data will be used to estimate the odometry
imu_topic: "/dji_sdk_1/dji_sdk/imu" # The ROS topic for IMU.
image0_topic: "/arducam/image" # The ROS topic for image0. In quad-camera mode, four images are concatenated as a single image.

is_compressed_images: 1 # I1 or 0. If 1, D2SLAM will attempt to read topics like /arducam/image/compressed. This parameter should not be enabled in real-world experiments.

imu_freq: 400 # The frequency of the IMU.
image_freq: 16 # The frequency of the input images.
frame_step: 2 #  D2SLAM will skip frame_step-1 number of frames to estimate the odometry.

#Camera configuration
camera_configuration: 3  #STEREO_PINHOLE = 0, STEREO_FISHEYE = 1 (Currently unsupported), PINHOLE_DEPTH = 2 (Only available for VIO), FOURCORNER_FISHEYE = 3
calib_file_path: "quad_cam_calib-camchain-imucam-7-inch-n3.yaml" #  The path to the camera calibration file.
image_width: 1280 # The width of the input images.
image_height: 800 # The height of the input images.
enable_undistort_image: 1 # 1 or 0. If 1, the image will be reprojected. This parameter only works for quad-cam mode.
undistort_fov: 200 # The field of view (FoV) for the reprojected image.
width_undistort: 800 # The width of the reprojected image
height_undistort: 400 # The height of the reprojected image.
photometric_calib: "mask.png" # The path to the photometric calibration file. This parameter only works for quad-cam mode.
avg_photometric: 0.7 # The average photometric when applying the photometric calibration file.

#estimation
estimate_extrinsic: 0   # 1 or 0. If 1, the camera extrinsic will be estimated. This parameter is only available for mono-robot mode and should not be enabled when operating using multiple robots.
estimate_td: 0                      #  1 or 0. If 1, the time offset between the camera and IMU will be estimated. This parameter is only available for mono-robot mode.
td: -0.186                           # The time offset initialization value.
estimation_mode: 2                  # The estimation mode. 
# Available options are 0 (D2VINS works as mono-robot VIO), 1 (each D2VINS instance estimates all robots in the swarm with all information it found), 
# 2 (distributed estimation mode, should be used in real-world experiments), and SERVER_MODE (D2VINS works as a server to collect information from the network and estimate the states, but not read data locally).
double_counting_common_feature: 0 # 1 or 0. If 1, common features will be double counted. This parameter is for debugging only.

#optimization parameters
max_solver_time: 0.08 # The maximum time allowed for each iteration of the solver (in ms).
max_num_iterations: 8   # The maximum number of iterations allowed for the solver.
consensus_max_steps: 1 # The number of sub-steps in ADMM; 1 is ok, set to bigger will bring overhead
timout_wait_sync: 50 # This parameter specifies the wait time in milliseconds for D2VINS to synchronize with other components in sync mode.
rho_landmark: 1.0 # $\rho$ value used for landmark estimation in D2SLAM.
rho_frame_T: 100  # $\rho$ value used for translation estimation in D2SLAM.
rho_frame_theta: 100 # $\rho$ value used for rotation estimation in D2SLAM.
relaxation_alpha: 0. # This parameter is used in the relaxation ADMM algorithm for debugging purposes.
consensus_sync_for_averaging: 0 # This parameter specifies the synchronization method used for averaging in D2SLAM.
consensus_sync_to_start: 0 # This parameter specifies whether to synchronize at the start of solving in D2SLAM.
#depth fusing
depth_far_thres: 3.0 # This parameter specifies the maximum depth in the frontend when using a depth camera in D2SLAM.
depth_near_thres: 0.3  # This parameter specifies the minimum depth when using a depth camera in D2SLAM.
fuse_dep: 0 # This parameter specifies whether to fuse depth measurements when using a depth camera in D2SLAM.
max_depth_to_fuse: 5.0 # This parameter specifies the maximum depth for depth measurement fusion in the backend of D2SLAM.
min_depth_to_fuse: 0.3 # This parameter specifies the minimum depth for depth measurement fusion in the backend of D2SLAM.

# Optimization & Formations of ProtoClone

<img width="1280" height="720" alt="westworld_0000_Layer-3 jpg" src="https://github.com/user-attachments/assets/d631b487-cce6-4146-920b-98a2283966d2" />

<img width="1280" height="716" alt="Making_a_host_The_Original" src="https://github.com/user-attachments/assets/f6b94f63-099d-4fcc-a5ae-1174f1c6f5e3" />


#Multi-drone
track_remote_netvlad_thres: 0.8 # This parameter specifies the NetVLAD threshold for invoking remote feature tracking in multi-drone environments.

#Initialization
init_method: 0 #This parameter specifies whether to use IMU or PnP to initialize new frames in D2SLAM. IMU is faster. 0 IMU, 1 PnP
depth_estimate_baseline: 0.03 # This parameter specifies the baseline threshold for allowing the estimation of landmarks in D2SLAM.

#sliding window
max_sld_win_size: 11 # This parameter specifies the maximum length of the sliding window in D2SLAM.
landmark_estimate_tracks: 4 # This parameter specifies the threshold for the number of measurements of a landmark to be used for estimation in D2SLAM.
min_solve_frames: 6 # This parameter specifies the number of keyframes in the sliding window to start the estimation process in D2SLAM.


#outlier rejection
thres_outlier : 10.0 # This parameter specifies the threshold to enable outlier detection in D2SLAM.
perform_outlier_rejection_num: 100 # The minimum number of landmarks to allow performing outlier rejection.
tri_max_err: 0.2 # The threshold for a good triangluation in initialization of landmarks.

#Marginalization
enable_marginalization: 1 # If enable marginalization.
margin_sparse_solver: 0 # If using sparse solvers (e.g. LLT) in marginalization
always_fixed_first_pose: 0 # By enable this, we fixed the first pose in sliding window and disable marginalization. Debug only.
remove_base_when_margin_remote: 2
#  When set to 2, will use the all relevant measurements of the removing frames to compute the prior,
# and the baseFrame (where!=removeID) will not be removed. This may lead to double counting of this baseFrame measurement: but it's stable.
#  When set to 1, will remove the baseframe's measurements of those measurements which is not base on current frame.
#  set to 0 those measurements (which on a landmark's baseFrame is not been removed) will be ignore.

#feature tracker parameters
max_cnt: 150            # max feature number in feature tracking per camera view
max_superpoint_cnt: 99 # max feature extraction by superpoint
max_solve_cnt: 200 # How many landmarks been solve $\tau_l$ in the paper.
max_solve_measurements: 1000 # How may measurements allow, $\tau_m$ in the paper.
check_essential: 1 # Outlier rejection by check the essential matrix in remote feature matching.
enable_lk_optical_flow: 1 #1 to enable lk opticalflow featuretrack to enhance ego-motion estimation.
remote_min_match_num: 20 # Threshold for good remote feature tracking
enable_superglue_local: 0 # 1 to enable SuperGlue for local feature matching, EXTREME SLOW but more robust.
enable_superglue_remote: 0 # 1 to enable SuperGlue for remote feature matching, EXTREME SLOW but more robust.
ransacReprojThreshold: 10.0 # Ransac threshold
enable_search_local_aera: 1 # When perform local feature matching, enable searching features in a small aera. Good for robustness.
search_local_max_dist: 0.03 # How big the aera is
feature_min_dist: 30 # Minimum distance to detect new featuresc between each others
parallex_thres: 0.012 # Minimum parallex threshold to create new keyframe 
knn_match_ratio: 0.8 #kNN match ratio test threshold, This apply to superpoint feature track & loop clouse detection.

#CNN
cnn_use_onnx: 1 # If use ONNX backend for CNN. Always 1
enable_pca_superpoint: 1 # Enable PCA for SuperPoint descriptor.
superpoint_pca_dims: 64 # Dims of SuperPoint descriptor after PCA.
enable_pca_netvlad: 1 # Enable PCA for NetVLAD descriptor.
netvlad_pca_dims: 1024 # Dims of NetVLAD descriptor after PCA.
cnn_enable_tensorrt: 1 # Enable TensorRT acceleration for ONNX.
cnn_enable_tensorrt_int8: 1 # Enable int8 mode for TensorRT.
netvlad_int8_calib_table_name: "mobilenetvlad_calibration.flatbuffers" # Calibration table for TensorRT, only for int8 mode
superpoint_int8_calib_table_name: "superpoint_calibration.flatbuffers" # Calibration table for TensorRT, only for int8 mode

acc_n: 0.1          # accelerometer measurement noise standard deviation. #0.2   0.04
gyr_n: 0.05         # gyroscope measurement noise standard deviation.     #0.05  0.004
acc_w: 0.002         # accelerometer bias random work noise standard deviation.  #0.002
gyr_w: 0.0004       # gyroscope bias random work noise standard deviation.     #4.0e-5
g_norm: 9.805         # gravity magnitude

# CyberNet & Training of Clones

<img width="800" height="400" alt="david-desplat-westworld-fanart2020low jpg" src="https://github.com/user-attachments/assets/61178876-bbea-499f-b4df-52c6892f7037" />


<img width="970" height="647" alt="45e554cb57fef5b0ad857d5d61f1ca78b8b69ac178ee1543eb77a29ec7abdd072f91c3e1f82830ee13016586071318cc jpg" src="https://github.com/user-attachments/assets/d71ac0a6-07ac-4f43-acef-af4a110845a9" />


#Loop Closure Detection
loop_detection_netvlad_thres: 0.8 # NetVlad threshold for invoking loop clousre detection
enable_homography_test: 0 # Enable homography in loop closure detection
accept_loop_max_yaw: 10 # Max delta yaw of detected loop.
accept_loop_max_pos: 1.0 # Max delta position of detected loop.
loop_inlier_feature_num: 50 # Threshold of inlier matched features for loop clousre detection
lazy_broadcast_keyframe: 0 # Set to 0, D2SLAM operating in Greedy mode; 1, D2SLAM operating in Compact mode.
gravity_check_thres: 0.03 # Threshold for gravity consistent checking

#PGO
pgo_solver_time: 0.5 # Max time to solve PGO each update in D2PGO 
pgo_mode: 1 # PGO MODE=0, D2PGO collects all information and solve it in non-distributed; 1: D2PGO works in distributed mode.
pgo_rho_frame_T: 0.84 # rho for translation
pgo_rho_frame_theta: 0.25 # rho for rotation
pgo_eta_k: 0.1 # eta_k for PGO
write_g2o: 1 # If output g2o file, debug only
g2o_output_path: "output.g2o" # PGO file path
write_pgo_to_file: 1 # If write pgo data as csv.


#outputs
output_path: "/root/output/" # Paths to output informations
debug_print_sldwin: 0 
debug_print_states: 0
enable_perf_output: 0
print_network_status: 0
debug_write_margin_matrix: 0
show_track_id: 0
```


# CyberNet & Training Of Clones

<img width="800" height="400" alt="david-desplat-westworld-fanart2020low jpg" src="https://github.com/user-attachments/assets/26b66181-7bc6-430b-92b4-1d8661558dcc" />


<img width="970" height="647" alt="45e554cb57fef5b0ad857d5d61f1ca78b8b69ac178ee1543eb77a29ec7abdd072f91c3e1f82830ee13016586071318cc jpg" src="https://github.com/user-attachments/assets/5df2b387-0540-4f66-b433-f4da9c2061aa" />



## Evalution on single PC for multi-robot datasets
To evaluate multir-robot datasets on single PC, using our open-source tool at [sync_bag_player](https://github.com/HKUST-Swarm/sync_bag_player). 
It helps you to launch multiple docker container with same program. It could play multiple synced datasets to emulate multi-robot scenarios.
This tool is automatically install in our docker.

Please install it to your own ros workspace under **host** machine by cloning
```
cd your~workspace~/src/
git clone https://github.com/HKUST-Swarm/sync_bag_player
```

Launching the emulation is simple, just run with command:
```
$rosrun sync_bag_player environment_setup.sh
$rosrun sync_bag_player docker_swarm_test.py path~to~/d2vins.yaml
```
where yaml is defined as 
```yaml
dataset: # Specific datasets use for evaluation.
  swarm1: #drone 1
    id: 1
    config_path: "Configs/SwarmConfig1/" # This folder will be plug to /root/SwarmConfig
    bag: "drone1.bag"

  swarm2: #drone 2
    id: 2
    config_path: "Configs/SwarmConfig2/"
    bag: "drone2.bag"

  swarm3: #drone 3
    id: 3
    config_path: "Configs/SwarmConfig2/"
    bag: "drone3.bag"

output_path: "outputs/fuse_all/" # Output path of logs
workspace: "" # The workspace to load, leave it to empty if you do NOT compile code on host.
image_name: "xuhao1/d2slam:pc" # Docker image
exclude_topics: ["/uwb_node/incoming_broadcast_data"] # Exclude some topic while playing.
rate: 0.5 # Speed to play. 
t_start: 60 # Time of bag to start
duration: 1000 # Length of bag to run
start_latency: 15 # Wait seconds to launch

# Following is the script in docker, you may change it to test the D2SLAM
entry_point_script: |
  #!/bin/bash
  source /root/swarm_ws/devel/setup.bash # If you compile D2SLAM on host PC, make sure it's equal to __workspace__/devel/setup.bash, else this default value.
  rm -rf /root/output/loop/*
  mkdir -p /root/output/loop
  roslaunch d2vins realsense.launch self_id:=$DRONE_ID \
    config:=/root/SwarmConfig/realsense_d435/d435_single.yaml \ 
    enable_loop:=true enable_pgo:=true \
    rviz:=true
 ```

Good examples with various setups of YAMLs are locate in our datasets. We do not suggest you to run the evaluation very fast even on powerful PC. The dick IO will be the bottleneck.

## Datasets
Please download Quad-camera omnidirectional datasets at:
[link](https://www.dropbox.com/scl/fo/jtiwfx98ms7cty946nmug/h?dl=0&rlkey=n03gf3jqmthzy655ku0ycbny0)
or 

[aligned TUM Corr for multi-robot evaluation](https://www.dropbox.com/s/ic0yuxr2xym1m0c/tum_corr.7z?dl=0)

https://pan.baidu.com/s/1qyRUHUeVCvORXM4CrIZCxg?pwd=D2SL
提取码: D2SL

More datastes will be release very soon.

## License
LGPL-3
