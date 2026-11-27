package com.algocamp.project;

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