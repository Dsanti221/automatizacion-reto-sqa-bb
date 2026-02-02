*** Settings ***
Documentation    Pruebas de API con Robot Framework - Reto - David Santiago Vallejo Gaitan
Library    RequestsLibrary
Library    Collections
Resource    ../Resources/variables.robot
Resource    ../Resources/keywords.robot

*** Test Cases ***
Update Existing Product
    [Documentation]    CP10 Actualizar un producto correctamente
    Given Create Session To FakeStore
    ${body}=    Read JSON File    data/productput_valid.json
    #When update a product
    ${response}=    PUT On Session    fakestore    /products/1    json=${body}
    Then Should Be Equal As Integers    ${response.status_code}    200
    And Log    ${response.json()}

Update Product With Nonexistent Id
    [Documentation]    CP11 Actualizar producto con ID inexistente
    Validate Invalid Product Update    ${ID_INEXISTENTE}    data/productput_valid.json

Update Product With Wrong Data Type
    [Documentation]    CP12 Actualizar producto con tipo de dato incorrecto
    Validate Invalid Product Update    ${ID}    data/productput_wrong_type.json