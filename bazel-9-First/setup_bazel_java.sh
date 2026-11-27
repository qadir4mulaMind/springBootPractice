#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:-my_java_project}"

echo "Creating Bazel 9 Java project in: $PROJECT_DIR"

# 1. Directory structure create karein
mkdir -p "$PROJECT_DIR/src/main/java/com/xyz/project"
mkdir -p "$PROJECT_DIR/src/test/java/com/xyz/project"

# 2. .bazelversion
cat << 'EOF' > "$PROJECT_DIR/.bazelversion"
9.3.3
EOF

# 3. .bazelrc
cat << 'EOF' > "$PROJECT_DIR/.bazelrc"
# Java 21 LTS language & runtime level set karein
build --java_language_version=21
build --java_runtime_version=remotejdk_21
build --tool_java_language_version=21
build --tool_java_runtime_version=remotejdk_21

# Test fail hone par seedha error details terminal par dikhayein
test --test_output=errors

# CI environment mein lockfile tampering rokein
common:ci --lockfile_mode=error
EOF

# 4. .gitignore
cat << 'EOF' > "$PROJECT_DIR/.gitignore"
/bazel-*
EOF

# 5. MODULE.bazel
cat << 'EOF' > "$PROJECT_DIR/MODULE.bazel"
module(
    name = "xyz_project",
    version = "1.0.0",
)

# Official Java rules (Bazel 9 mein mandatory)
bazel_dep(name = "rules_java", version = "8.11.0")

# External Maven dependencies (JUnit) ke liye
bazel_dep(name = "rules_jvm_external", version = "6.7")

maven = use_extension("@rules_jvm_external//:extensions.bzl", "maven")
maven.install(
    artifacts = [
        "junit:junit:4.13.2",
    ],
    lock_file = "//:maven_install.json",
)
use_repo(maven, "maven")
EOF

# 6. src/main/java/com/xyz/project/BUILD.bazel
cat << 'EOF' > "$PROJECT_DIR/src/main/java/com/xyz/project/BUILD.bazel"
load("@rules_java//java:defs.bzl", "java_binary", "java_library")

java_library(
    name = "app_lib",
    srcs = ["App.java"],
    visibility = ["//src/test/java/com/xyz/project:__pkg__"],
)

java_binary(
    name = "app",
    main_class = "com.xyz.project.App",
    runtime_deps = [":app_lib"],
)
EOF

# 7. src/main/java/com/xyz/project/App.java
cat << 'EOF' > "$PROJECT_DIR/src/main/java/com/xyz/project/App.java"
package com.xyz.project;

public class App {
    public String getGreeting() {
        return "Hello from Bazel 9!";
    }

    public int add(int a, int b) {
        return a + b;
    }

    public static void main(String[] args) {
        App app = new App();
        System.out.println(app.getGreeting());
        System.out.println("Sum: " + app.add(10, 20));
    }
}
EOF

# 8. src/test/java/com/xyz/project/BUILD.bazel
cat << 'EOF' > "$PROJECT_DIR/src/test/java/com/xyz/project/BUILD.bazel"
load("@rules_java//java:defs.bzl", "java_test")

java_test(
    name = "AppTest",
    srcs = ["AppTest.java"],
    test_class = "com.xyz.project.AppTest",
    deps = [
        "//src/main/java/com/xyz/project:app_lib",
        "@maven//:junit_junit",
    ],
)
EOF

# 9. src/test/java/com/xyz/project/AppTest.java
cat << 'EOF' > "$PROJECT_DIR/src/test/java/com/xyz/project/AppTest.java"
package com.xyz.project;

import static org.junit.Assert.assertEquals;
import org.junit.Test;

public class AppTest {
    @Test
    public void testAdd() {
        App app = new App();
        assertEquals(30, app.add(10, 20));
    }

    @Test
    public void testGreeting() {
        App app = new App();
        assertEquals("Hello from Bazel 9!", app.getGreeting());
    }
}
EOF

echo "Project structure successfully created at: $PROJECT_DIR"