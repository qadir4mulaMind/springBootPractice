java_library(
  name = "hello_world_lib",
  srcs = glob(["*.java"]),
  visibility = ["//visibility:public"],
)

java_binary(
  name = "hello_world",
  srcs = ["HelloWorld.java"],
  main_class = "main.java.com.example.project.HelloWorld",
  runtime_deps = [":hello_world_lib"],
)