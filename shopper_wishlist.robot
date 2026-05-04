*** Settings ***
Library           RequestsLibrary
Library           Collections
Resource       ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Get all the products from wishlist
    [Documentation]    Test case to fetch all the products from wishlist
    Create Session    wishlist_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${response}=    GET On Session    wishlist_session    /shoppers/${SHOPPER_ID}/wishlist    headers=${header}
    Should Be Equal As Integers    ${response.status_code}    200

    Log To Console    ${response.json()}

Add a product to wishlist
    [Documentation]    Test case to add a product to wishlist
    Create Session    wishlist_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${payload}=    Create Dictionary
    ...  productId=3819
    ...  quantity=2

    ${response}=    POST On Session    wishlist_session    /shoppers/${SHOPPER_ID}/wishlist    headers=${header}    json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    Log To Console    ${response.json()}

    ${body}=    Set Variable    ${response.json()}
    ${wishlist_item_id}=    Get From Dictionary    ${body}[data]    productId
    Set Global Variable    ${WISHLIST_ITEM_ID}    ${wishlist_item_id}
    Log To Console    ${body}

Delete a product from wishlist
    [Documentation]    Test case to delete a product from wishlist
    Create Session    wishlist_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${response}=    DELETE On Session    wishlist_session    /shoppers/${SHOPPER_ID}/wishlist/${WISHLIST_ITEM_ID}    headers=${header}
    Should Be Equal As Integers    ${response.status_code}    204

