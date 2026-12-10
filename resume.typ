#import "template/resume.typ": *

// Personal Information
#let name = "Jinay Patel"
#let email = "jinayunity22@gmail.com"
#let github = "github.com/Github11200"
#let personal-site = "jinay-patel.vercel.app"

#show: doc => {
  resume(
    author: name,
    pronouns: [*Computer Engineering Co-op*],
    email: email,
    github: github,
    personal-site: personal-site,
    accent-color: "#26428b",
    font: "New Computer Modern",
    font-size: 9.25pt,
    paper: "us-letter",
    author-position: left,
    personal-info-position: left,
    doc,
  )
}

== Education

#edu(
  institution: "University of Waterloo",
  degree: "BASc, Honours Computer Engineering (Co-op)",
  dates: dates-helper(start-date: "September 2026", end-date: "April 2031"),
)

== Experience

#work(
  title: "Perception Lead/Member",
  company: "WATonomous (Full-Scale Level 4 Self-Driving Car)",
  location: "Waterloo, ON",
  dates: dates-helper(start-date: "September 2026", end-date: "Present"),
)
- Implemented C++/CUDA/TensorRT perception inference for *SemVecNet*, a published physical-AI model that draws lane maps from 6–8 cameras and LiDAR so the car can localize and plan routes around lane dividers, boundaries, and centerlines in a bird's-eye view
- Integrated the lane map into the car's ROS 2 system as Lanelet2 maps with sensor fusion and state estimation matching 6–8 camera feeds and LiDAR readings in time using calibration data while pairing centerlines with nearest boundaries and publishing markers and a preview
- Cut inference by *80%* from *500 to 100 ms* with Nsight profiling by fusing camera resizing and normalization with LiDAR projection into 2 GPU kernels and keeping sensor data on the GPU so it runs live on the car's RTX 4090 instead of Python
- Added ResNet-50 support to BEVFusion, evaluated it against the baseline, and cut inference *25%* from *43 to 32 ms* with camera processing *2.47× faster*

#work(
  title: "Embedded Controls Software Engineer",
  company: "9181C C-Channel (VEX Robotics Competition Team)",
  location: "Delta, BC",
  dates: dates-helper(start-date: "October 2021", end-date: "June 2026"),
)
- Achieved a *100% autonomous win rate* across 15+ matches with C++ PID control, odometry-based state estimation, and automatic corrections
- Reduced movement error to *under 1 inch* by automatically scheduling PID gains from a cubic-spline lookup table each drive
- Earned *3 Robotics Programming Awards* for innovative robot motion control algorithms and technical documentation
- Won the World Championship and Provincial Championship *Excellence Awards* recognizing overall robot design, programming, and competitive performance out of *20,000+ teams* worldwide in the VEX Robotics Competition with team 9181C

#work(
  title: "Lead Software Engineer",
  company: "Seaquam Robotics",
  location: "Delta, BC",
  dates: dates-helper(start-date: "October 2023", end-date: "June 2026"),
)
- Architected a shared Deno and TypeScript backend serving the awards, events, and history pages online and led *4 developers* integrating team, event, and award data from *3 sources* with cached API responses inside the backend for the team
- Cut manual data entry by *50%* with a Deno and TypeScript backend aggregating team, event, and award data from 3 sources
- Reduced manual website updates from weeks to *60 minutes* by building a React and Tauri desktop content management system end to end with API endpoints and UI components
- Cut third-party API response time from roughly *500 ms to 100–200 ms* by caching API responses inside the Deno backend


#include "projects.typ"

== Skills
*Languages*: C/C++ (5 years), Python (5 years), JavaScript/TypeScript (6 years) \
*Technologies*: ROS 2, CUDA, TensorRT, PyTorch, Lanelet2, BEVFusion, ONNX, MediaPipe, CMake, Nsight, Git, Linux, Deno \
*Methods*: PID, odometry, RAMSETE, sensor fusion, computer vision, state estimation, motion planning, pose tracking, training and evaluation
