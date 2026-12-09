@MobileAI 
Feature: Perfecto AI commands

Scenario: Login 
    When I perform AI User-Action with prompt: "Open https://www.demoblaze.com/index.html"
    When I perform AI User-Action with prompt: "Login with username <username> and password ${password}"

 Scenario: Launch Settings with AI Commands
	When I perform AI User-Action with prompt: "Open Settings application"
	And I perform AI Validation with prompt: "Verify Settings app opened"
	When I perform AI User-Action with prompt: "Go to Wifi in Settings"
	And I perform AI Validation with prompt: "Verify this device is connected to wifi"
	
	
@aiCommands
 Scenario: Launch Settings with AI Commands with reasoning
	When I perform AI User-Action with prompt: "Open Settings application" and reasoning
	And I perform AI Validation with prompt: "Verify Settings app opened"
	When I perform AI User-Action with prompt: "Go to Wifi in Settings" and reasoning
	And I perform AI Validation with prompt: "Verify this device is connected to wifi"
	
	@aiDemoDDT
 Scenario Outline: Demo Blaze Test With AI commands
	When I perform AI User-Action with prompt: "Open https://www.demoblaze.com/index.html"
	And I perform AI Validation with prompt: "Is home page loaded?"
	When I perform AI User-Action with prompt: "Login with username <username> and password ${password}"
	And I perform AI Validation with prompt: "Is login successful with Welcome ${username} text?"
	When I perform AI User-Action with prompt: "Get the price of first device from the list and put it in devicePrice" including return data
	And I perform AI Validation with prompt: "Is the first device price is ${devicePrice}?" using variables
	And I perform AI Validation with prompt: "Open cart and verify the price of first product in the cart is ${devicePrice}" using variables with reasoning and on fail: abort
	And I perform AI User-Action with prompt: "Open cart and verify the total price is ${devicePrice}" using variables
Examples:
|username|password|
|admin|admin|

@aiExpenseTest
Scenario Outline: Expense test
	Given I start application by id "io.perfecto.expense.tracker"
	Then I perform AI Validation with prompt: "Is the expense tracker login screen displayed?"
	When I perform AI User-Action with prompt: "login with ${username} and ${password}"
	Then I perform AI Validation with prompt: "Is expenses screen visible?"
	When I perform AI User-Action with prompt: "logout of the application from menu"
	Then I perform AI Validation with prompt: "Is the expense tracker login screen displayed?"
Examples:
|username|password|
|test@perfecto.com|test123|