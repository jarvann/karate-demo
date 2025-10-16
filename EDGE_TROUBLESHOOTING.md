# MS Edge Browser Configuration - Troubleshooting Guide

## Summary
This document details the troubleshooting process and solution for running Karate UI tests with Microsoft Edge browser.

## Environment
- **OS**: Windows 11
- **Java**: OpenJDK 21.0.8
- **Maven**: 3.9.11
- **Karate**: 1.4.1
- **Edge Location**: `C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`

## Issue Encountered

### Error Message
```
driver config / start failed: io.netty.handler.codec.http.websocketx.WebSocketClientHandshakeException:
Invalid handshake response getStatus: 403 Forbidden
```

### Root Cause
Microsoft Edge has stricter CORS/security policies for DevTools Protocol WebSocket connections compared to Chrome. When Karate attempts to establish a WebSocket connection to Edge's DevTools Protocol, Edge returns a 403 Forbidden response if the proper arguments are not passed in the correct format.

## Solution

### What DIDN'T Work
1. **Using `args` parameter with `--remote-allow-origins=*`**
   ```javascript
   * def edgeConfig =
   """
   {
     "type": "msedge",
     "args": ["--remote-allow-origins=*", "--inprivate"]
   }
   """
   ```
   Result: Still received 403 Forbidden error

2. **Using simple configuration**
   ```javascript
   * configure driver = { type: 'msedge' }
   ```
   Result: Still received 403 Forbidden error

### What DID Work
**Using `addOptions` parameter instead of `args`**

```javascript
* configure driver = { type: 'msedge', addOptions: ['--remote-allow-origins=*', '--inprivate'] }
```

## Working Configuration

### Minimal Configuration (Recommended)
File: [src/test/resources/ui/saucedemo-edge.feature](src/test/resources/ui/saucedemo-edge.feature:5)

```javascript
Feature: SauceDemo UI Automation (Single Browser - Edge)

Scenario: Complete purchase flow with logout
    # --- Browser configuration (Edge) ---
    * configure driver = { type: 'msedge', addOptions: ['--remote-allow-origins=*', '--inprivate'] }
    * driver 'https://www.saucedemo.com/'
    * karate.log("🚀 Running on single browser: Edge")

    # ... rest of test steps ...
```

### Key Differences: `args` vs `addOptions`

- **`args`**: Replaces the default browser arguments entirely
- **`addOptions`**: Adds additional arguments to Karate's default set of arguments

For Edge, using `addOptions` ensures that Karate's default arguments (including those needed for WebDriver protocol) are preserved while adding the necessary CORS header.

## Critical Arguments for Edge

1. **`--remote-allow-origins=*`** (REQUIRED)
   - Allows WebSocket connections from the DevTools Protocol
   - Without this, Edge returns 403 Forbidden

2. **`--inprivate`** (Optional but recommended)
   - Edge equivalent of Chrome's `--incognito`
   - Ensures clean test environment without cached data or login sessions

## Test Execution

### Running Edge Tests
```bash
cd x:\_work\karate-demo
mvn test -Dtest=EdgeRunner
```

### Expected Output
```
Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
BUILD SUCCESS
```

## Test Runner
File: [src/test/java/com/mycompany/EdgeRunner.java](src/test/java/com/mycompany/EdgeRunner.java)

```java
package com.mycompany;

import com.intuit.karate.junit5.Karate;

class EdgeRunner {

    @Karate.Test
    Karate testEdge() {
        return Karate.run("classpath:ui/saucedemo-edge.feature");
    }
}
```

## Troubleshooting Steps Taken

1. **Environment Verification**
   - Verified Java 21 installation
   - Verified Maven 3.9.11 installation
   - Built project successfully with `mvn clean install -DskipTests`

2. **Chrome Baseline Test**
   - Ran Chrome tests to confirm working environment
   - Chrome tests passed successfully

3. **Edge Browser Location**
   - Located Edge at: `C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`
   - Note: Could also be in `C:\Program Files\Microsoft\Edge\Application\msedge.exe`

4. **Configuration Iterations**
   - Attempted various configurations with `args` parameter
   - Discovered that `addOptions` parameter is required for Edge
   - Added `--remote-allow-origins=*` flag to resolve 403 error

5. **Validation**
   - Test completed successfully in ~29 seconds
   - All test steps executed properly
   - Browser launched and automated correctly

## Additional Notes

### Karate Version Compatibility
This solution works with Karate 1.4.1. The `addOptions` parameter may behave differently in other versions.

### Browser Versions
Tested and confirmed working with Microsoft Edge (Chromium-based). Legacy Edge (EdgeHTML) is not supported.

### WebDriver Session Mode
Alternative approach using `webDriverSession: true` with explicit EdgeDriver was considered but not necessary with the `addOptions` solution.

## Comparison: Chrome vs Edge Configuration

### Chrome (Working Configuration)
```javascript
* def chromeConfig =
"""
{
  "type": "chrome",
  "args": ["--incognito", "--remote-allow-origins=*"]
}
"""
* configure driver = eval(chromeConfig)
```

### Edge (Working Configuration)
```javascript
* configure driver = { type: 'msedge', addOptions: ['--remote-allow-origins=*', '--inprivate'] }
```

**Key Difference**: Edge requires `addOptions` instead of `args` to properly handle the DevTools Protocol WebSocket connection.

## Conclusion

Microsoft Edge automation with Karate requires the `addOptions` parameter with the `--remote-allow-origins=*` flag to successfully establish DevTools Protocol WebSocket connections. Using the `args` parameter alone (which works for Chrome) will result in 403 Forbidden errors with Edge.

---
**Date**: October 15, 2025
**Status**: ✅ RESOLVED
**Test Result**: PASSING
