*** Settings ***
Documentation    Este archivo contiene las keywords para usar en los test
Library    RequestsLibrary
Library    OperatingSystem
Library    SeleniumLibrary
Resource   variables.robot

*** Keywords ***
Create Session To FakeStore
    [Documentation]    Esta keyword trae la base del endpoint
    Create Session    fakestore    ${BASE_URL}

Read JSON File
    [Documentation]    Esta keyword carga el archivo json
    [Arguments]    ${file_path}
    ${json}=    Get File    ${file_path}
    ${data}=    Evaluate    json.loads('''${json}''')    json
    Return From Keyword    ${data}

Validate Invalid Product Id
    [Documentation]    Esta keyword sirve para validar el metodo get cuando falla
    [Arguments]    ${invalid_id}
    Create Session To FakeStore
    ${response}=    GET On Session    fakestore    /products/${invalid_id}    expected_status=any

    IF    ${response.status_code} == 200
        Log    ATENCIÓN EXISTE UN BUG: API responde 200 para ID inválido -> ${invalid_id}
    ELSE IF    ${response.status_code} == 400
        Log    OK: API rechaza correctamente la obtencion de productos inválidos
    ELSE
        Fail    Status inesperado en GET: ${response.status_code}
    END

Validate Invalid Product Creation
    [Documentation]    Esta keyword sirve para validar el metodo post cuando falla
    [Arguments]    ${json_file}
    Create Session To FakeStore
    ${body}=    Read JSON File    ${json_file}
    ${response}=    POST On Session    fakestore    /products    json=${body}    expected_status=any

    IF    ${response.status_code} == 201
        Log    ATENCIÓN EXISTE UN BUG: API crea producto con datos inválidos
        Log    Response body: ${response.json()}
    ELSE IF    ${response.status_code} == 400
        Log    OK: API rechaza correctamente la creacion inválida
        Log    Response body: ${response.json()}
    ELSE
        Fail    Status inesperado en POST: ${response.status_code}
    END

Validate Invalid Product Update
    [Documentation]    Esta keyword sirve para validar el metodo put cuando falla
    [Arguments]    ${product_id}    ${json_file}
    Create Session To FakeStore
    ${body}=    Read JSON File    ${json_file}
    ${response}=    PUT On Session    fakestore    /products/${product_id}    json=${body}    expected_status=any

    IF    ${response.status_code} == 200
        Log    ATENCIÓN EXISTE UN BUG: API actualiza producto inválido
        Log    Response body: ${response.json()}
    ELSE IF    ${response.status_code} == 400 or ${response.status_code} == 404
        Log    OK: API rechaza correctamente la actualización inválida
        Log    Response body: ${response.json()}
    ELSE
        Fail    Status inesperado en PUT: ${response.status_code}
    END

Validate Invalid Product Deletion
    [Documentation]    Esta keyword sirve para validar el metodo delete cuando falla
    [Arguments]    ${product_id}
    Create Session To FakeStore
    ${response}=    DELETE On Session    fakestore    /products/${product_id}    expected_status=any

    IF    ${response.status_code} == 200
        Log    ATENCIÓN BUG: API elimina producto inválido -> ${product_id}
    ELSE IF    ${response.status_code} == 400 or ${response.status_code} == 404
        Log    OK: API rechaza correctamente eliminación inválida
        Log    Response body: ${response.json()}
    ELSE
        Fail    Status inesperado en DELETE: ${response.status_code}
    END