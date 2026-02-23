*** Settings ***
Library    SeleniumLibrary
Resource    ../resources/login_keywords.resource
Test Setup    Open Browser    browser=chrome

*** Variables ***
${URL}         https://www.saucedemo.com/ 
${USERNAME}    standard_user
${PASSWORD}    secret_sauce   

*** Test Cases ***
Successful Login
    I navigate to the login page    ${URL}
    I input correct credentials    ${USERNAME}    ${PASSWORD}
    I click on te login button
    I am able view the home page
Unsuccessful Login - No credentials
    I navigate to the login page    ${URL}
    I click on te login button
    I am able to see the expected error message            Epic sadface: Username is required

Unsuccessful Login - No password
    I navigate to the login page    ${URL}        
    I input only the username       ${USERNAME}
    I click on te login button
    I am able to see the expected error message            Epic sadface: Password is required

Unsuccessful Login - No username
    I navigate to the login page    ${URL}        
    I input only the password       ${PASSWORD}
    I click on te login button
    I am able to see the expected error message    Epic sadface: Username is required

Unsuccessful Login - Wrong credentials
    I navigate to the login page    ${URL}  
    I input wrong credentials    testecaio    passwordfail
    I click on te login button    
    I am able to see the expected error message    Epic sadface: Username and password do not match any user in this service
