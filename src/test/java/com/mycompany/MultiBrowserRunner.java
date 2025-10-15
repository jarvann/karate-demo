package com.mycompany;

import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;
import java.util.Arrays;
import java.util.List;

public class MultiBrowserRunner {

    @Test
    void runAllBrowsers() {
        List<String> browsers = Arrays.asList("chrome", "edge", "firefox");

        for (String browser : browsers) {
            System.out.println(">>> Running SauceDemo tests on: " + browser);

            // set system property for this run
            System.setProperty("browser", browser);

            Runner.path("classpath:ui/saucedemo.feature")
                  .outputCucumberJson(true)
                  .reportDir("target/karate-reports/" + browser)
                  .parallel(1);

            System.out.println(">>> Finished run on: " + browser);
        }
    }
}

