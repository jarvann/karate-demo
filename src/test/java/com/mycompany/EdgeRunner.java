package com.mycompany;

import com.intuit.karate.junit5.Karate;

class EdgeRunner {

    @Karate.Test
    Karate testEdge() {
        return Karate.run("classpath:ui/saucedemo-edge.feature");
    }
}
