*** Settings ***
Documentation    Pruebas de API con Robot Framework - Reto - David Santiago Vallejo Gaitan
Library    RequestsLibrary
Library    Collections
Resource    ../Resources/variables.robot
Resource    ../Resources/keywords.robot

*** Test Cases ***
Create Product Successfully
    [Documentation]    CP7 Crear un producto correctamente
    Create Session To FakeStore
    ${body}=    Read JSON File    data/product_valid.json
    ${response}=    POST On Session    fakestore    /products    json=${body}
    Should Be Equal As Integers    ${response.status_code}    201
    Log    ${response.json()}

Create Product With Extra Field
    [Documentation]    CP8 Crear producto con campo adicional no esperado
    Validate Invalid Product Creation    data/product_extra_field.json

Create Product With Wrong Data Type
    [Documentation]    CP9 Crear producto con tipo de dato incorrecto
    Validate Invalid Product Creation    data/product_wrong_type.json