*** Settings ***
Library    SeleniumLibrary
Resource    ../resources/login_keywords.resource
Suite Setup    Open Browser    browser=edge


*** Test Cases ***
Successful Login
    I navigate to the login page
    I input correct credentials    
    I click on te login button
    I am able view the home page
Unsuccessful Login - No credentials
    I navigate to the login page
    I click on te login button
    I am able to see the expected error message for no credentials

Unsuccessful Login - No password
    I navigate to the login page      
    I input only the username       
    I click on te login button
    I am able to see the expected error message for no password

Unsuccessful Login - No username
    I navigate to the login page       
    I input only the password       
    I click on te login button
    I am able to see the expected error message for no username

Unsuccessful Login - Wrong credentials
    I navigate to the login page
    I input wrong credentials
    I click on te login button    
    I am able to see the expected error message for wrong credentials
