#import "template/resume.typ": project

== Projects

#project(
  name: "Motion Control Framework",
  type: "Embedded Controls Software Engineer",
  url: "https://github.com/Github11200/Motion-Control-Framework",
  linkName: "GitHub",
)
- Built drive-to-point PID and drive-to-pose lookahead controllers with odometry, drift compensation, and a 10 ms control loop
- Built an interpolated lookup table that uses cubic splines to compute PID gains before every movement
- Generated 2D cubic Bézier paths with 0.25-inch waypoints and acceleration limits; used RAMSETE with odometry based pose error to correct linear and angular velocity before feedforward wheel commands
- Built a custom self-registering C++ test harness with *89 tests* covering PID, geometry, Bézier curves, and interpolation

#project(
  name: "Verbosity: C++ Compiler",
  type: "Personal Project",
  url: "https://github.com/Github11200/Verbosity",
  linkName: "GitHub",
  url2: "https://jinay-patel.vercel.app/blog/creating-verbosity",
  link2Name: "Blog Post",
)
- Built a *1,300-line* C++ compiler with a *40-token* lexer, recursive-descent parser, and C++ code generation
- Designed *13 abstract syntax tree (AST) node types* for variables, functions, pointers, conditionals, loops, and *5 data types*

#project(
  name: "Lynx (Automated Note Organizer)",
  type: "Hackathon Project",
  url: "https://community.obsidian.md/plugins/impact-forge",
  linkName: "Obsidian Plugin Listing",
)
- Launched a TypeScript Obsidian plugin using local Ollama models to organize notes, reaching *300+ users*
- Built retrieval-augmented search with LangChain vectors and a Graphology knowledge graph to answer note-based questions
- Synchronized vector and graph indexes as notes changed so answers reflect the most up-to-date version of the vault

#project(
  name: "Posturai",
  type: "Hackathon Project - VSHacks 2nd Place",
  url: "https://github.com/Github11200/Posturai",
  linkName: "GitHub",
)
- Built a Next.js posture monitor with MediaPipe and browser-based ONNX inference, giving live webcam feedback and audio alerts without sending video off the device
- Trained a PyTorch classifier on 132 pose features and exported it to ONNX, so the model runs fully in the browser
- Raised test accuracy from *70% to 81%* by augmenting 200 images into 2,000 shoulder-centered pose samples, fixing bias toward the original framing
