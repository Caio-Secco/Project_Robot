*** Settings ***
Library    SeleniumLibrary
Variables    ../variables/variables.py


*** Keywords ***
I navigate to the login page
    [Arguments]    ${URL}
    Go To   ${URL}

I input correct credentials
    Wait Until Element Is Visible    id=user-name
    Input Text      css=[data-test='username']    ${LOGIN_DATA["correctData"]["username"]}
    Input Text      css=[data-test='password']    ${LOGIN_DATA["correctData"]["password"]}

I input wrong credentials
    Wait Until Element Is Visible    id=user-name
    Input Text      css=[data-test='username']       ${LOGIN_DATA["wrongData"]["username"]}
    Input Text      css=[data-test='password']       ${LOGIN_DATA["wrongData"]["password"]}


I click on te login button
    Click Button    css=[data-test='login-button']

I am able view the home page
    ${location}     Get Location    #Pega a url e armazena em location
    Should Be Equal    ${location}    https://www.saucedemo.com/inventory.html   
    ...    #verificar se a location é igual a esperada
    ...    

I am able to see the expected error message for no credentials
    Wait Until Element Contains      css=[data-test="error"]    ${ERROR_MESSAGES["noCredentials"]}

I am able to see the expected error message for no username
    Wait Until Element Contains      css=[data-test="error"]    ${ERROR_MESSAGES["noUsername"]}

I am able to see the expected error message for no password
    Wait Until Element Contains      css=[data-test="error"]    ${ERROR_MESSAGES["noPassword"]}

I am able to see the expected error message for wrong credentials
    Wait Until Element Contains      css=[data-test="error"]    ${ERROR_MESSAGES["wrongCredentials"]}

I input only the username
    Input Text    css=[data-test='username']    ${LOGIN_DATA["correctData"]["username"]}

I input only the password
    Input Text                       css=[data-test='password']         ${LOGIN_DATA["correctData"]["password"]}