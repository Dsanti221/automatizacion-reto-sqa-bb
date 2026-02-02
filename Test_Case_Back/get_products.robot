*** Settings ***
Documentation    Pruebas de API con Robot Framework - Reto - David Santiago Vallejo Gaitan
Library    RequestsLibrary
Library    Collections
Resource    ../Resources/variables.robot
Resource    ../Resources/keywords.robot

*** Test Cases ***
Get All Products Successfully
    [Documentation]    CP4 Obtener todos los productos correctamente
    Given Create Session To FakeStore
    #When get products
    ${response}=    GET On Session    fakestore    /products
    Then Should Be Equal As Integers    ${response.status_code}    200
    And Log    ${response.json()}

Get Product With Nonexistent Numeric Id
    [Documentation]    CP5 Obtener producto con ID numérico inexistente
    Validate Invalid Product Id    ${ID_INEXISTENTE}

Get Product With Non Numeric Id
    [Documentation]    CP6 Obtener producto con ID con caracteres no numéricos
    Validate Invalid Product Id    ${ID_NO_NUMERICO}