Feature: SauceDemo UI Automation (Single Browser - Edge)

Scenario: Complete purchase flow with logout
    # --- Browser configuration (Edge) ---
    * def edgeConfig =
    """
    {
      "type": "msedge",
      "executable": "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe",
      "highlight": true,
      "retryInterval": 2000,
      "args": [
        "--inprivate",
        "--disable-save-password-bubble",
        "--disable-infobars",
        "--disable-notifications",
        "--disable-popup-blocking",
        "--disable-features=PasswordManager,AutofillEnableAccountWalletStorage,AutofillServerCommunication,EnablePasswordsAccountStorage,CredentialManagerAPI"
      ],
      "prefs": {
        "credentials_enable_service": false,
        "profile.password_manager_enabled": false
      }
    }
"""
* configure driver = edgeConfig
* driver 'https://www.saucedemo.com/'

    * karate.log("🚀 Running on single browser: Edge")

    # --- Login ---
    Given input("input#user-name", "standard_user")
    * karate.log("✅ Username entered - Pass")
    And input("input#password", "secret_sauce")
    * karate.log("✅ Password entered - Pass")
    When click("input#login-button")
    * karate.log("✅ Login button clicked - Pass")
    Then waitFor("span.title")
    And match text("span.title") == "Products"
    * karate.log("✅ Login successful - Pass")

    # --- Step 1: Hamburger menu ---
    When click("button#react-burger-menu-btn")
    * karate.log("✅ Hamburger menu opened - Pass")
    * delay(1500)
    And click("button#react-burger-cross-btn")
    * karate.log("✅ Hamburger menu closed - Pass")
    * delay(1500)

    # --- Step 2: Sort dropdown ---
    When click("select.product_sort_container")
    * karate.log("✅ Sort dropdown clicked - Pass")
    * delay(1500)
    And select("select.product_sort_container", "za")
    * karate.log("✅ Sort changed to Z → A - Pass")
    * delay(1500)
    And select("select.product_sort_container", "az")
    * karate.log("✅ Sort changed back to A → Z - Pass")
    * delay(1500)

    # --- Step 3: Add to cart ---
    When click("button#add-to-cart-sauce-labs-backpack")
    * karate.log("✅ Added Sauce Labs Backpack to cart - Pass")
    * delay(1500)

    # --- Step 4: Cart ---
    And click("a.shopping_cart_link")
    * karate.log("✅ Cart icon clicked - Pass")
    Then waitFor("button#checkout")
    * karate.log("✅ Cart page loaded - Pass")
    * delay(1500)

    # --- Step 5: Checkout start ---
    When click("button#checkout")
    * karate.log("✅ Checkout button clicked - Pass")
    Then waitFor("span.title")
    And match text("span.title") == "Checkout: Your Information"
    * karate.log("✅ Checkout info page displayed - Pass")

    # --- Step 6: Enter info ---
    Given input("input#first-name", "Chee")
    * karate.log("✅ First name entered - Pass")
    * delay(1500)
    And input("input#last-name", "Tester")
    * karate.log("✅ Last name entered - Pass")
    * delay(1500)
    And input("input#postal-code", "30005")
    * karate.log("✅ Postal code entered - Pass")
    * delay(1500)
    When click("input#continue")
    * karate.log("✅ Continue clicked - Pass")
    Then waitFor("span.title")
    And match text("span.title") == "Checkout: Overview"
    * karate.log("✅ Checkout overview page displayed - Pass")

    # --- Step 7: Finish order ---
    * delay(3000)
    When click("button#finish")
    * karate.log("✅ Finish button clicked - Pass")
    Then waitFor("h2.complete-header")
    And match text("h2.complete-header") == "Thank you for your order!"
    * karate.log("✅ Order completed successfully - Pass")

    # --- Step 8: Logout ---
    * delay(2000)
    When click("button#react-burger-menu-btn")
    * karate.log("✅ Hamburger menu opened for logout - Pass")
    * delay(1500)
    And click("a#logout_sidebar_link")
    * karate.log("✅ Logout clicked - Pass")
    Then waitFor("input#login-button")
    * karate.log("✅ Successfully logged out, back on login page - Pass")

    * delay(1500)
    * close()




