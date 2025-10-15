package com.mycompany;

import com.intuit.karate.junit5.Karate;

class RunnerTest {

    @Karate.Test
    Karate testAll() {
        return Karate.run(
            "classpath:examples/sample.feature",
            "classpath:examples/practice.feature",
            "classpath:examples/data-driven.feature"
        );
    }
}




