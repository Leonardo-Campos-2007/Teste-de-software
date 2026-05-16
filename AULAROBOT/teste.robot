*** Settings ***
Library    myrobot.py

*** Variables ***
${nome}=            Prof Magal
${matricula}=       UC24203099 

*** Test Cases ***

Teste de cadastro do nome
    cadastra usuario             ${nome}    ${matricula}
    o nome cadastrado deve ser   ${nome}

Teste de cadastro de senha
    cadastra usuario               ${nome}    ${matricula}
    a senha cadastrada deve ser    ${nome}    ${matricula}

Teste de usuario inválido
    cadastra usuario           ${nome}    ${matricula}
    usuario solicita acesso    Zoe Magal   ${matricula}
    o estado deve ser          offline

Teste de senha inválida
    cadastra usuario           ${nome}    ${matricula}
    usuario solicita acesso    ${nome}    12345
    o estado deve ser          offline

Teste de senha e login inválidos
    cadastra usuario          ${nome}    ${matricula}
    usuario solicita acesso   Zoe Magal    12345
    o estado deve ser         offline

Teste de login válido
    Dado que o usuario esta logado    ${nome}    ${matricula}
    o estado deve ser    online

Teste de logout
    Dado que o usuario esta logado    ${nome}    ${matricula}
    o usuaria encerra o acesso
    o estado deve ser          offline

*** Keywords ***
Dado que o usuario esta logado
    [Arguments]    ${nomeCadastrado}    ${senhaCadastrada}
    cadastra usuario           ${nomeCadastrado}    ${senhaCadastrada}
    usuario solicita acesso    ${nomeCadastrado}    ${senhaCadastrada}