Feature: SauceDemo UI Automation - Edge Selenium Mode

Scenario: Launch Edge and load SauceDemo
    * configure driver =
    """
    {
      type: 'msedge',
      executable: 'C:/WebDrivers/msedgedriver.exe',
      webDriverSession: true,
      start: true,
      showDriverLog: true,
      addOptions: [
        '--inprivate',
        '--disable-save-password-bubble',
        '--disable-infobars',
        '--disable-notifications',
        '--disable-popup-blocking'
      ]
    }
    """
    * driver 'https://www.saucedemo.com/'
    * delay(5000)
    * close()

