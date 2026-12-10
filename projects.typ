#import "template/resume.typ": project

== Projects

#project(
  name: "Motion Control Framework",
  type: "Embedded Controls Software Engineer",
  url: "https://github.com/Github11200/Motion-Control-Framework",
  linkName: "GitHub",
)
- Built PID controllers for driving to precise points and poses with odometry and drift compensation in a *10 ms* control loop
- Generated motion-planning paths with 2D cubic Bézier curves at *0.25-inch* waypoint spacing and acceleration limits and used RAMSETE with odometry pose error to correct linear and angular velocity before sending feedforward wheel commands to precise points and poses
- Built a custom self-registering C++ test harness with *89 tests* for PID drive tests, geometry, Bézier curves, and interpolation

#project(
  name: "Verbosity: C++ Compiler",
  type: "Personal Project",
  url: "https://github.com/Github11200/Verbosity",
  linkName: "GitHub",
  url2: "https://jinay-patel.vercel.app/blog/creating-verbosity",
  link2Name: "Blog Post",
)
- Built a small *1,300-line* C++ compiler from scratch with a *40-token* lexer, recursive-descent parser, *13* syntax tree node types, *5* data types covering variables, functions, pointers, conditionals, and loops, and C++ code generation with a blog post

#project(
  name: "Lynx (Automated Note Organizer)",
  type: "Hackathon Project",
  url: "https://community.obsidian.md/plugins/impact-forge",
  linkName: "Obsidian Plugin Listing",
)
- Launched a TypeScript Obsidian plugin using local Ollama models to organize notes on the device, reaching *300+ users*
- Built retrieval-augmented search using local Ollama models with LangChain vectors and a Graphology knowledge graph synced as notes change so *300+ users* get current answers from their own notes while notes stay on the device in Obsidian

#project(
  name: "Posturai",
  type: "Hackathon Project - VSHacks 2nd Place",
  url: "https://github.com/Github11200/Posturai",
  linkName: "GitHub",
)
- Built a Next.js posture monitor with MediaPipe computer vision pose tracking on *132* webcam pose features that runs in the browser and gives live webcam feedback and sounds audio alerts when posture slips without sending video off the device
- Trained and evaluated a PyTorch classifier on *132* webcam pose features and exported it to ONNX to run fully in the browser on the device
- Raised test accuracy from *70% to 81%* by building a training data pipeline growing 200 webcam images into 2,000 shoulder-centered pose samples for training

