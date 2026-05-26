Feature: Checkout Process
  As a customer
  I want to complete the checkout process

  Background:
    Given User is on home page
    And User has items in cart and proceeds to checkout
    And User enters billing details "Vaishnavi", "Perumalla", "123 Main Street", "Hyderabad", "500001", "India", "Telangana"

  @TC19 @all
  Scenario: Proceed to checkout
    Then Shipping method page is displayed

  @TC20 @all
  Scenario: Enter billing details
    Then Shipping method page is displayed

  @TC21 @all
  Scenario: Select payment method
    When User selects shipping method and payment method
    Then Payment information page is displayed

  @TC22 @all
  Scenario: Confirm order successfully
    When User selects shipping method and payment method
    And User enters payment details "Visa", "Vaishnavi Perumalla", "4111111111111111", "12", "2028", "123"
    And User confirms the order
    Then Order should be successful with confirmation message