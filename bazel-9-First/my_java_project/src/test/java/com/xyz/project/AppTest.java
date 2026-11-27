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
