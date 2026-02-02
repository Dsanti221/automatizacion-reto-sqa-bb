*** Settings ***
Documentation    Pruebas de API con Robot Framework - Reto - David Santiago Vallejo Gaitan
Library    RequestsLibrary
Library    Collections
Resource    ../Resources/variables.robot
Resource    ../Resources/keywords.robot

*** Test Cases ***
Delete Existing Product
    [Documentation]    CP1 Eliminar un producto correctamente
    Given Create Session To FakeStore
    #When deleting product with id 1
    ${response}=    DELETE On Session    fakestore    /products/1
    Then Should Be Equal As Integers    ${response.status_code}    200
    And Log     ${response.json()}

Delete Product With Nonexistent Id
    [Documentation]    CP2 Eliminar producto con ID inexistente
    Validate Invalid Product Deletion    ${ID_INEXISTENTE}

Delete Product With Invalid Id Format
    [Documentation]    CP3 Eliminar producto con ID con formato inválido
    Validate Invalid Product Deletion    ${ID_NO_NUMERICO}