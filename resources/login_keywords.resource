*** Settings ***
Library    SeleniumLibrary


*** Keywords ***
I navigate to the login page
    [Arguments]    ${URL}
    Go To   ${URL}

I input correct credentials
    [Arguments]    ${USERNAME}    ${PASSWORD}
    Wait Until Element Is Visible    id=user-name
    Input Text      css=[data-test='username']       ${USERNAME}
    Input Text      css=[data-test='password']       ${PASSWORD}

I input wrong credentials
    [Arguments]    ${WRONG_USERNAME}    ${WRONG_PASSWORD}
    Wait Until Element Is Visible    id=user-name
    Input Text      css=[data-test='username']       ${WRONG_USERNAME}
    Input Text      css=[data-test='password']       ${WRONG_PASSWORD}


I click on te login button
    Click Button    css=[data-test='login-button']

I am able view the home page
    ${location}     Get Location    #Pega a url e armazena em location
    Should Be Equal    ${location}    https://www.saucedemo.com/inventory.html   
    ...    #verificar se a location é igual a esperada
    ...    

I am able to see the expected error message
    [Arguments]    ${ERROR_MESSAGE}    #ARMAZENA O ERRO QUE ESTÁ NO SELETOR css=[data-test="error"]
    Wait Until Element Contains      css=[data-test="error"]    ${ERROR_MESSAGE}    #PEGA A MENSAGEM DE ERRO E ARMAZENA ACIMA EM {ERROR_MESSAGE}

I input only the username
    [Arguments]    ${USERNAME}
    Input Text    css=[data-test='username']    ${USERNAME}

I input only the password
    [Arguments]    ${PASSWORD}
    Input Text                       css=[data-test='password']         ${PASSWORD}