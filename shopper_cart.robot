*** Settings ***
Library           RequestsLibrary
Library           Collections
Resource       ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Get all the products from cart
    [Documentation]    Test case to fetch all the products from cart
    Create Session    cart_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${response}=    GET On Session    cart_session    /shoppers/${SHOPPER_ID}/carts    headers=${header}
    Should Be Equal As Integers    ${response.status_code}    200

    Log To Console    ${response.json()}

Add a product to the cart
    [Documentation]    Test case to add a product to the cart
    Create Session    cart_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${payload}=    Create Dictionary
    ...  productId=152
    ...  quantity=2

    ${response}=    POST On Session    cart_session    /shoppers/${SHOPPER_ID}/carts    headers=${header}    json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    Log To Console    ${response.json()}
    ${body}=    Set Variable    ${response.json()}
    ${PRODUCT_ID}=    Get From Dictionary    ${body}[data]    productId
    Set Suite Variable    ${product_id}    ${PRODUCT_ID}
    Log To Console    ${body}

Update a product in the cart
    [Documentation]    Test case to update a product in the cart
    Create Session    cart_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${payload}=    Create Dictionary
    ...  quantity=3

    ${response}=    PUT On Session    cart_session    /shoppers/${SHOPPER_ID}/carts/505169    headers=${header}    json=${payload}
    Should Be Equal As Integers    ${response.status_code}    200
    Log To Console    ${response.json()}

Delete a product from the cart
    [Documentation]    Test case to delete a product from the cart
    Create Session    cart_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${response}=    DELETE On Session    cart_session    /shoppers/${SHOPPER_ID}/carts/${product_id}   headers=${header}
    Should Be Equal As Integers    ${response.status_code}    200