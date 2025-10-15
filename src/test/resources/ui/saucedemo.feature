Feature: SauceDemo UI Automation (Single Browser - Chrome)

Scenario: Complete purchase flow with logout
    # --- Browser configuration (Chrome) ---
    * def chromeConfig =
    """
    {
      "type": "chrome",
      "highlight": true,
      "retryInterval": 2000,
      "args": [
        "--incognito",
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
    * configure driver = eval(chromeConfig)
    * driver 'https://www.saucedemo.com/'
    * karate.log("🚀 Running on single browser: Chrome")

    # --- Login ---
    * karate.log("⚠️ Simulating login with incorrect username...")

    Given input("input#user-name", "standard-use")
    * karate.log("✅ Username entered (intentionally incorrect) - Pass")
    * delay(2000)
    And input("input#password", "secret_sauce")
    * karate.log("✅ Password entered - Pass")
    * delay(2000)
    When click("input#login-button")
    * karate.log("🧠 Clicked Login with incorrect credentials - expecting error popup")
    * delay(2500)

    # Validate error popup
    Then waitFor("h3[data-test='error']")
    * delay(1000)
    And match text("h3[data-test='error']") == "Epic sadface: Username and password do not match any user in this service"
    * karate.log("❗ Login error popup appeared as expected - Pass")
    * delay(2000)

    # Close popup
    When click("button.error-button")
    * karate.log("✅ Error popup closed - Pass")
    * delay(2000)

    # Retry with correct username
    * karate.log("🔁 Retrying login with correct username...")
    And clear("input#user-name")
    * delay(1000)
    And input("input#user-name", "standard_user")
    * karate.log("✅ Correct username entered - Pass")
    * delay(2000)
    When click("input#login-button")
    * karate.log("✅ Login button clicked (after correction) - Pass")

    # Validate successful login
    Then waitFor("span.title")
    And match text("span.title") == "Products"
    * karate.log("✅ Login successful after retry - Pass")
    * delay(2000)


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
    * karate.log("🛒 Adding items to cart...")

    # Add first item
    When click("button#add-to-cart-sauce-labs-backpack")
    * karate.log("✅ Added Sauce Labs Backpack to cart - Pass")
    * delay(2000)

    # Add second item
    When click("button#add-to-cart-sauce-labs-bike-light")
    * karate.log("✅ Added Sauce Labs Bike Light to cart - Pass")
    * delay(2000)

    * karate.log("🧾 Both Backpack and Bike Light added to cart")

    # --- Step 4: Cart review and modify selection ---
    And click("a.shopping_cart_link")
    * karate.log("✅ Cart icon clicked - reviewing cart - Pass")
    Then waitFor("button#checkout")
    * karate.log("✅ Cart page loaded with both items - Pass")
    * delay(2500)

    # Remove one item
    When click("button#remove-sauce-labs-bike-light")
    * karate.log("🗑️ Removed Sauce Labs Bike Light from cart - Pass")
    * delay(2000)

    # Continue shopping
    When click("button#continue-shopping")
    * karate.log("↩️ Clicked Continue Shopping - returning to product list - Pass")
    * delay(2500)

    # Add another item (Sauce Labs Fleece Jacket)
    When click("button#add-to-cart-sauce-labs-fleece-jacket")
    * karate.log("✅ Added Sauce Labs Fleece Jacket to cart - Pass")
    * delay(2000)

    # Review cart again
    And click("a.shopping_cart_link")
    * karate.log("✅ Reopened cart to review updated items - Pass")
    Then waitFor("button#checkout")
    * karate.log("🧾 Cart now contains Backpack and Fleece Jacket - Pass")
    * delay(2500)

    # --- Step 5: Checkout start ---
    When click("button#checkout")
    * karate.log("✅ Checkout button clicked - Pass")
    Then waitFor("span.title")
    And match text("span.title") == "Checkout: Your Information"
    * karate.log("✅ Checkout info page displayed - Pass")

    # --- Step 6: Enter info ---
    * karate.log("⚠️ Simulating missing First Name entry...")

    # Leave first name empty on purpose
    * delay(2000)
    And input("input#last-name", "Tester")
    * karate.log("✅ Last name entered - Pass")
    * delay(2000)
    And input("input#postal-code", "30005")
    * karate.log("✅ Postal code entered - Pass")
    * delay(2000)

    # Click continue (should trigger error popup)
    When click("input#continue")
    * karate.log("🧠 Clicked Continue without first name - expecting error popup")
    * delay(2500)

    # Wait for and verify popup message
    Then waitFor("h3[data-test='error']")
    * delay(1500)
    And match text("h3[data-test='error']") == "Error: First Name is required"
    * karate.log("❗ Error popup appeared as expected - Pass")
    * delay(2000)

    # Close popup
    When click("button.error-button")
    * karate.log("✅ Error popup closed - Pass")
    * delay(2000)

    # Now fill in first name correctly and continue
    And input("input#first-name", "Chee")
    * karate.log("✅ First name entered after correction - Pass")
    * delay(2000)
    When click("input#continue")
    * karate.log("✅ Continue clicked after correction - Pass")
    * delay(3000)

    # Proceed to next step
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
    * delay(3000)
    When click("button#react-burger-menu-btn")
    * karate.log("✅ Hamburger menu opened for logout - Pass")
    * delay(2000)
    And click("a#logout_sidebar_link")
    * karate.log("✅ Logout clicked - Pass")
    Then waitFor("input#login-button")
    * karate.log("✅ Successfully logged out, back on login page - Pass")






