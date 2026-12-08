#import "template/resume.typ": *

// Personal Information
#let name = "Jinay Patel"
#let email = "jinayunity22@gmail.com"
#let github = "github.com/Github11200"
#let personal-site = "jinay-patel.vercel.app"

#show: doc => {
  resume(
    author: name,
    pronouns: [*Robotics World Champion*],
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
  dates: dates-helper(start-date: "September 2026", end-date: "April 2031 (Expected)"),
)

== Experience

#work(
  title: "Perception Lead/Member",
  company: "WATonomous (Full-Scale Level 4 Self-Driving Car)",
  location: "Waterloo, ON",
  dates: dates-helper(start-date: "September 2026", end-date: "Present"),
)
- Built *SemVecNet* HD vector mapping (C++/CUDA/TensorRT): HRNet labels 6–8 cameras, LiDAR inherits the labels to form a Bird's-Eye View (BEV) semantic map, decoded into lane-divider, boundary, and centerline polylines
- Integrated it as a ROS 2 lanelets node: approximate-time camera/LiDAR sync, calibration + tf2 poses, pairing centerlines with nearest left/right boundaries into Lanelet2 maps, markers, and a semantic preview
- Cut SemVecNet inference *80%* (*500 → 100 ms*, Nsight-profiled) with 2 fused CUDA kernels (camera resize/normalize/HWC→NCHW; LiDAR projection): preprocessing down *94%* (*51 → 3.2 ms/frame*)
- Added ResNet-50 support to BEVFusion, an alternative BEV model: *25%* faster (*43 → 32 ms*), camera processing *2.47× faster*

#work(
  title: "Embedded Controls Software Engineer",
  company: "9181C C-Channel (VEX Robotics Competition Team)",
  location: "Delta, BC",
  dates: dates-helper(start-date: "October 2021", end-date: "June 2026"),
)
- Achieved a *100% autonomous win rate* across 15+ matches with C++ PID control, odometry, and automatic corrections
- Increased movement accuracy by *200%* with errors under 1 inch by using a cubic-spline lookup table to tune PID constants
- Earned *3 Robotics Programming Awards* for innovative motion control algorithms and technical documentation
- Won the world championship Excellence Award and provincial championship Excellence award, recognizing overall robot design, programming, and competitive performance among *20,000+ teams* worldwide

#work(
  title: "Lead Software Engineer",
  company: "Seaquam Robotics",
  location: "Delta, BC",
  dates: dates-helper(start-date: "October 2023", end-date: "June 2026"),
)
- Architected a shared Deno backend powering the awards, events, and history pages, leading 4 developers on the integration
- Cut manual data entry by *50%* with a Deno and TypeScript backend aggregating team, event, and award data from 3 sources
- Reduced website updates from weeks to 60 minutes with a React and Tauri desktop content management system (CMS) (#link("https://github.com/Github11200/Seaquam-Robotics-Backend")[GitHub])
- Cut third-party API response time from roughly *500 ms to 100–200 ms* by caching responses in the Deno backend


#include "projects.typ"

== Skills
*Languages*: C/C++ (5 years), JavaScript/TypeScript (6 years), Python (5 years), Rust (3 years) \
*Technologies*: PyTorch, LangChain, Mastra, CMake, CUDA, React, Svelte, Next.JS, Tailwind CSS, Git, Docker, Linux, ROS2
