# Bazel 9 Java sample

A small Java 21 application built with Bazel 9.3.3 and tested with JUnit 4.

## Requirements

- Bazel 9.3.3, or Bazelisk with the version pinned in `.bazelversion`

Bazel uses a Java 21 toolchain configured in `.bazelrc`.

## Build, run, and test

```sh
bazel build //...
bazel run //src/main/java/com/algocamp/project:app
bazel test //...
```

## Source layout

- `src/main/java`: application code
- `src/test/java`: unit tests
