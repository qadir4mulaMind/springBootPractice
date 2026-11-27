package com.algocamp.project;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public class AppTest {
    @Test
    public void greetingShouldBeBazel9() {
        App app = new App();

        assertEquals("Hello from Bazel 9!", app.getGreeting());
    }

    @Test
    public void addShouldReturnTheSum() {
        App app = new App();

        assertEquals(30, app.add(10, 20));
    }
}
