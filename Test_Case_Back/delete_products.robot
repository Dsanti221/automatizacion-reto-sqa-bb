*** Settings ***
Documentation    Pruebas de API con Robot Framework - Reto - David Santiago Vallejo Gaitan
Library    RequestsLibrary
Library    Collections
Resource    ../Resources/variables.robot
Resource    ../Resources/keywords.robot

*** Test Cases ***
Delete Existing Product
    [Documentation]    CP1 Eliminar un producto correctamente
    Create Session To FakeStore
    ${response}=    DELETE On Session    fakestore    /products/1
    Should Be Equal As Integers    ${response.status_code}    200
    Log    ${response.json()}

Delete Product With Nonexistent Id
    [Documentation]    CP2 Eliminar producto con ID inexistente
    Validate Invalid Product Deletion    ${ID_INEXISTENTE}

Delete Product With Invalid Id Format
    [Documentation]    CP3 Eliminar producto con ID con formato inválido
    Validate Invalid Product Deletion    ${ID_NO_NUMERICO}