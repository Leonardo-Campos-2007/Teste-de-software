*** Settings ***
Library   SeleniumLibrary 

*** Variables ***
${Google}            https://www.google.com/
${checkbox-demo}     https://www.testmuai.com/selenium-playground/checkbox-demo/
${checkbox-single-demo}    xpath=//input[@type='checkbox'] 
${text-checked}    xpath=//div[@id='__next']/div/main/div/section/div/div/div/p

${bootstrap-dual-list-box-demo}    https://www.testmuai.com/selenium-playground/bootstrap-dual-list-box-demo/
${Mynamaki}    xpath=//div[@id='__next']/div/main/section[2]/div/div/div/div/div/div/div/ul/li[3]
${Danville}    xpath=//div[@id='__next']/div/main/section[2]/div/div/div/div/div/div/div/ul/li[2]
${Kedungjenar}    xpath=//div[@id='__next']/div/main/section[2]/div/div/div/div/div/div/div/ul/li
${textbox_pesquisa}    name=SearchDualList

*** Test Cases ***
Teste se pesquisa por Kedungjenar mantem Kedungjenar 
    Open Browser    ${bootstrap-dual-list-box-demo}     chrome
    Sleep     2s
    Input Text    ${textbox_pesquisa}    Kedungjenar
    Wait Until Element Is Visible        ${Kedungjenar}    10s
    Close Browser

Teste se pesquisa por Kedungjenar não mantem Mynamaki 
    Open Browser    ${bootstrap-dual-list-box-demo}     chrome
    Sleep     2s
    Input Text    ${textbox_pesquisa}    Kedungjenar
    Wait Until Element Is Not Visible    ${Mynamaki}    10s
    Close Browser

Teste se pesquisa por Kedungjenar não mantem Danville 
    Open Browser    ${bootstrap-dual-list-box-demo}     chrome
    Sleep     2s
    Input Text    ${textbox_pesquisa}    Kedungjenar
    Wait Until Element Is Not Visible    ${Danville}    10s
    Close Browser

Teste de mensagem de seleção: Checked!
    Skip 
    Open Browser    ${checkbox-demo}    chrome
    Sleep     2s
    Click Element    ${checkbox-single-demo}
    Element Text Should Be   ${text-checked}    Checked!
    Sleep    1s
    Close Browser


Teste de seleção de checkbox
    Skip
    Open Browser    ${checkbox-demo}    chrome
    Sleep     2s
    Click Element                  ${checkbox-single-demo}
    Checkbox Should Be Selected    ${checkbox-single-demo}
    Close Browser

Teste do google.com
    Skip
    Open Browser    ${Google}    chrome
    Sleep    2s
    ${title}=    Get Title
    Should Contain    ${title}    Google
    Close Browser                                                                                     