//
//  Created by Netology.
//

import XCTest

class NetologyUITests: XCTestCase {

    func testLogin() throws {
        let app = XCUIApplication()
        app.launch()

        let username = "username"

        let loginTextField = app.textFields["login"]
        loginTextField.tap()
        loginTextField.typeText(username)

        let passwordTextField = app.textFields["password"]
        passwordTextField.tap()
        passwordTextField.typeText("123456")

        let loginButton = app.buttons["login"]
        XCTAssertTrue(loginButton.isEnabled)
        loginButton.tap()

        let predicate = NSPredicate(format: "label CONTAINS[c] %@", username)
        let text = app.staticTexts.containing(predicate)
        XCTAssertNotNil(text)

        let fullScreenshot = XCUIScreen.main.screenshot()
        let screenshot = XCTAttachment(screenshot: fullScreenshot)
        screenshot.lifetime = .keepAlways
        add(screenshot)
    }
    
    func testLogin_withEmptyFields_loginButtonDisabled() {
        let app = XCUIApplication()
        app.launch()

        let loginTextField = app.textFields["login"]
        let passwordTextField = app.textFields["password"]
        let loginButton = app.buttons["login"]

        XCTAssertTrue(loginTextField.waitForExistence(timeout: 3), "Login text field should exist")
        XCTAssertTrue(passwordTextField.waitForExistence(timeout: 3), "Password text field should exist")
        XCTAssertTrue(loginButton.waitForExistence(timeout: 3), "Login button should exist")

        XCTAssertFalse(loginButton.isEnabled, "Login button must be disabled when fields are empty")
    }

    func testLogin_withWrongPassword_doesNotShowUsername() {
        let app = XCUIApplication()
        app.launch()

        let username = "username"

        let loginTextField = app.textFields["login"]
        loginTextField.tap()
        loginTextField.typeText(username)

        let passwordTextField = app.textFields["password"]
        passwordTextField.tap()
        passwordTextField.typeText("wrong_password")

        let loginButton = app.buttons["login"]
        loginButton.tap()

        let usernamePredicate = NSPredicate(format: "label CONTAINS[c] %@", username)
        let usernameQuery = app.staticTexts.containing(usernamePredicate)
        XCTAssertEqual(usernameQuery.count, 0, "Username label must not appear for wrong password")
    }
}
