# Java Backend Engineering: From Zero to Advanced

A hands-on learning repository intended to grow from the absolute fundamentals into a complete, production-minded backend engineering curriculum. The goal is to build the understanding and the software step by step—not just collect snippets or copy commands.

No prior backend knowledge is assumed. For every important concept, tool, configuration, and architectural choice, the learning material should explain **what it is, what problem it solves, why it is needed, how it works, when to use it, and what trade-offs it introduces**.

> **Current state:** The repository is still being built from scratch. It currently contains Java console examples and separate Maven, Gradle, and Bazel experiments. The topics below describe the intended destination, not features that are already implemented. As the project grows, this README and its progress notes should be updated to match the code.

## What this repository is for

- Start with the tools and concepts needed to write, build, and run Java—even if backend development is new.
- Learn Maven, Gradle, and Bazel from first principles, and compare the problems each build system solves.
- Build understanding alongside a real backend, from a first HTTP endpoint through persistence, testing, security, operations, and advanced architecture.
- Make the reason for each dependency, file, layer, and design decision visible instead of treating it as magic.

## Learning path

The intended path is progressive: each stage builds on the previous one, and each concept should be introduced when the application has a real need for it.

1. **Computer, terminal, and Git basics** — files, directories, shell commands, version control, branches, and commits; the everyday tools used to work safely on a codebase.
2. **Java from the ground up** — syntax, types, control flow, methods, classes, packages, collections, exceptions, interfaces, generics, records, and object-oriented design.
3. **How Java runs** — source code, bytecode, the JDK, JVM, classpath, compilation, memory basics, and how to diagnose common compile-time and runtime failures.
4. **Build systems and dependency management** — Maven lifecycles and `pom.xml`, Gradle tasks and Groovy/Kotlin DSLs, and Bazel modules and targets. Learn repositories, dependency scopes, plugins, wrappers, lockfiles, caching, and reproducible builds.
5. **Software design fundamentals** — separation of concerns, cohesion, coupling, SOLID as practical guidance, clean boundaries, and refactoring without changing behavior.
6. **Web and networking foundations** — clients and servers, DNS at a high level, TCP/IP and TLS concepts, HTTP requests and responses, headers, methods, status codes, JSON, and REST API contracts.
7. **Spring and Spring Boot** — dependency injection, beans, configuration, auto-configuration, application startup, profiles, and how Spring's conveniences relate to the underlying Java application.
8. **Building a complete API** — controllers, services, repositories, request/response DTOs, CRUD operations, pagination, sorting, filtering, validation, consistent errors, and API documentation.
9. **Databases and persistence** — relational data modeling, SQL, PostgreSQL, keys and indexes, transactions, isolation, JPA/Hibernate, Spring Data, and schema migrations. Understand what the ORM does and where plain SQL is appropriate.
10. **Testing and quality** — unit, slice, integration, and API tests; test doubles; test data; coverage limitations; static analysis; formatting; and how to make tests useful rather than merely numerous.
11. **Security** — threat-aware design, secure configuration, authentication, authorization, password handling, sessions or tokens, OAuth 2.0/OIDC concepts, common web risks, and security testing. Introduce controls alongside the features they protect.
12. **Reliable application behavior** — logging, metrics, tracing, health checks, timeouts, retries, idempotency, caching, rate limiting, and graceful failure.
13. **Asynchronous and distributed work** — messaging concepts and a broker such as Kafka or RabbitMQ, event-driven workflows, eventual consistency, duplicate delivery, ordering, and failure recovery.
14. **Delivery and deployment** — environment-based configuration, Docker, local service orchestration, CI pipelines, artifact handling, deployment basics, rollback, and cloud fundamentals.
15. **Advanced backend engineering** — performance measurement, profiling, concurrency, scaling, resilience, modular monoliths, microservices trade-offs, distributed systems fundamentals, and operational decision-making.

This is a broad destination, not a promise that every named technology will be added at once. The project should introduce a technology only when it serves a clear learning objective, explain alternatives and trade-offs, and show working examples with validation. Advanced topics should build on a functioning, tested backend rather than appear as disconnected checklists.

At each stage, ask: **What problem does this solve? Why do we need it now? What are the alternatives? What breaks without it? How can I prove it works?**

## Why learn three build systems?

All three can compile Java, resolve dependencies, run tests, and package outputs. They are different ways to describe and execute that work—not three separate backend frameworks.

| Tool | How it approaches builds | Why learn it |
| --- | --- | --- |
| **Maven** | Convention-based lifecycle configured mainly in `pom.xml`. | A common, structured way to understand project coordinates, dependency declarations, and standard build phases. |
| **Gradle** | A task-based build configured with Groovy or Kotlin DSL. | Shows how build tasks can be composed and customized while retaining useful conventions. |
| **Bazel** | Explicit targets and dependency graphs, configured with `BUILD` files and modules. | Teaches precise build boundaries, caching, and reproducibility for larger or multi-language repositories. |

Start by understanding the same ideas in each tool: **source files → compile → test → package**. Avoid learning syntax by memorization; connect each setting to the build problem it solves.

## Repository map

| Path | What to explore |
| --- | --- |
| `introductionToBuildSystem/` | A minimal Java example that helps illustrate source files and compilation before using a full build tool. |
| `First-Maven-Project/` | A small Maven project with its project coordinates and Java compiler settings in `pom.xml`. |
| `First-Gradle-Project/` | A Gradle project using the Groovy DSL, a Gradle Wrapper, and a JAR main-class manifest. |
| `introToBulidSystem2/` | A Gradle project using the Kotlin DSL and a small example with a helper class. |
| `bazel-9/` | A Bazel Java sample using Bzlmod, Java 21 settings, build targets, and a JUnit 4 test. |
| `bazel-9-First/my_java_project/` | Another standalone Bazel Java sample with its own module and targets. |
| `bazel-practice/`, `bazel-project/`, `first-java-project-with-bazel/` | Earlier Bazel experiments; compare their layouts and configuration with the newer module-based examples. |

These are independent practice projects, not modules of one application. Run each build command from the directory containing that project's build file.

## Prerequisites

- JDK 21 for the Java examples.
- Git.
- Maven for `First-Maven-Project/`.
- Use the included Gradle Wrapper (`./gradlew`) for Gradle projects; it selects the Gradle version configured by that project.
- Bazelisk or the Bazel version pinned in a sample's `.bazelversion` file. The `bazel-9/` sample pins Bazel `9.3.3`.

Check the JDK:

```sh
java -version
javac -version
```

## Try the examples

### Maven

```sh
cd First-Maven-Project
mvn validate
mvn compile
mvn test
mvn package
```

Maven's standard lifecycle gives these phases consistent meanings. For example, `package` runs the earlier required phases before producing the project artifact. This sample currently has no test source tree, so `mvn test` demonstrates the lifecycle but does not demonstrate a project test yet.

### Gradle

```sh
cd First-Gradle-Project
./gradlew tasks
./gradlew build
./gradlew test
./gradlew jar
```

`tasks` helps you discover the build's available work. The Wrapper runs the project's configured Gradle version without requiring a separately installed Gradle. `build` combines the standard verification and packaging work configured by the Java plugin.

To compare the Kotlin DSL project, run the same tasks from its directory:

```sh
cd ../introToBulidSystem2
./gradlew tasks
./gradlew build
```

### Bazel

The `bazel-9/` sample pins Bazel 9.3.3 and configures Java 21:

```sh
cd bazel-9
bazel build //...
bazel run //src/main/java/com/algocamp/project:app
bazel test //...
```

In Bazel, `//...` selects targets recursively, while `//path/to/package:target` identifies a particular target. Read the nearby `BUILD.bazel` file to see how Java source files become library, executable, and test targets.

The second Bzlmod example can also be explored independently:

```sh
cd ../bazel-9-First/my_java_project
bazel build //...
bazel test //...
```

## What the important build files answer

- **`pom.xml`** — What is this Maven project called, which Java level does it target, and which dependencies and lifecycle customizations does it need?
- **`build.gradle` / `build.gradle.kts`** — Which plugins, repositories, dependencies, and tasks define this Gradle build? The two files use Groovy and Kotlin syntax respectively.
- **`settings.gradle` / `settings.gradle.kts`** — What is the Gradle build or project named, and which projects belong to it?
- **`gradlew` and `gradle/wrapper/`** — Which Gradle distribution should contributors use, so they do not depend on a machine-wide Gradle installation?
- **`MODULE.bazel`** — Which Bazel modules and external rules does this Bazel project depend on?
- **`BUILD` / `BUILD.bazel`** — Which targets are built from the source files in a Bazel package, and what are their dependencies?
- **`MODULE.bazel.lock`** — Which resolved module versions were recorded for repeatable dependency resolution?
- **`.bazelversion` / `.bazelrc`** — Which Bazel version is expected, and which common build or test options apply?

## Intended backend destination

The long-term destination is a complete backend that grows alongside the learning path—not just a small REST API or a collection of disconnected framework features. Start with one understandable domain, such as tasks or books, and expand it as each new concept is learned:

- first establish a working request-to-response flow;
- add domain rules, persistence, migrations, validation, and error handling;
- verify behavior with focused unit, integration, and API tests;
- introduce security, observability, messaging, and deployment when the application has a reason to need them;
- document how to run, test, configure, and understand every major part.

The finished learning experience should make it possible to trace a request through the system, explain each layer and dependency, understand important alternatives, run the application and its tests, and diagnose common failures. Keep milestones small enough that the reason behind each new file and design decision remains clear.

## Learning notes

- Build outputs such as `build/`, `target/`, and Bazel output directories are generated; they are not application source.
- Prefer the project's Wrapper when one is present, and run tools from the relevant project directory.
- Keep each experiment isolated until its build and test workflow is understood.
- This README is intended to evolve with the repository. Update the repository map and mark roadmap items as implemented only when the corresponding code and tests exist.

## Repository

[qadir4mulaMind/springBootPractice](https://github.com/qadir4mulaMind/springBootPractice)
