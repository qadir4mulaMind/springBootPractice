# Spring Boot Practice

A hands-on Java practice repository for learning backend development with **Spring Boot**, build automation, testing, and application tooling.

## Overview

This repository tracks incremental backend and build-system experiments. The current workspace includes a complete Java 21 sample built and tested with **Bazel 9**.

Topics explored in this repository include:

- Java 21 application development
- Bazel modules and build targets
- External dependencies with Maven/Bazel integration
- JUnit 4 unit testing
- Build and test automation
- Incremental Spring Boot practice and backend concepts

## Repository Structure

```text
.
├── setup_bazel_java.sh
└── my_java_project/
    ├── MODULE.bazel
    ├── MODULE.bazel.lock
    ├── .bazelrc
    ├── .bazelversion
    └── src/
        ├── main/java/com/xyz/project/
        │   ├── App.java
        │   └── BUILD.bazel
        └── test/java/com/xyz/project/
            ├── AppTest.java
            └── BUILD.bazel
```

## Bazel Java Sample

The `my_java_project` module demonstrates:

- A Java library and executable application
- Java 21 language and runtime configuration
- JUnit 4 test discovery
- Bazel module dependency management
- Reproducible builds through a pinned Bazel version and lockfile

## Prerequisites

- Java 21
- Bazelisk or Bazel 9.3.3
- Git

Verify Java installation:

```bash
java -version
```

## Setup

Clone the repository:

```bash
git clone https://github.com/qadir4mulaMind/springBootPractice.git
cd springBootPractice
```

The project can be generated again with the setup script:

```bash
chmod +x setup_bazel_java.sh
./setup_bazel_java.sh my_java_project
```

## Build, Run, and Test

Navigate to the Bazel project:

```bash
cd my_java_project
```

Build all targets:

```bash
bazel build //...
```

Run the application:

```bash
bazel run //src/main/java/com/xyz/project:app
```

Run all tests:

```bash
bazel test //...
```

Run a specific test target:

```bash
bazel test //src/test/java/com/xyz/project:AppTest
```

## Application Output

The sample application prints:

```text
Hello from Bazel 9!
Sum: 30
```

## Development Notes

- Bazel outputs are generated locally and should not be committed.
- `.bazelrc` configures Java 21 and CI lockfile validation.
- `.bazelversion` pins Bazel to version `9.3.3`.
- `MODULE.bazel.lock` records dependency resolution for reproducible builds.

## GitHub

Repository: [qadir4mulaMind/springBootPractice](https://github.com/qadir4mulaMind/springBootPractice)
