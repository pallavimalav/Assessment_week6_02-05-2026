*** Settings ***
Library           RequestsLibrary
Library           Collections
Resource       ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Get all addresses
    [Documentation]    Test case to fetch all the addresses
    Create Session    address_session    ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${response}=    GET On Session    address_session    /shoppers/${SHOPPER_ID}/address    headers=${header}
    Should Be Equal As Integers    ${response.status_code}    200

Add a new address
    [Documentation]    Test case to add a new address
    Create Session    address_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${body}=    Create Dictionary
    ...  addressId=88
    ...  buildingInfo=atlantic way
    ...  city=pune
    ...  country=India
    ...  landmark=nbc store
    ...  name=Capy
    ...  phone=9876543210
    ...  pincode=432102
    ...  state=Maharashtra
    ...  streetInfo=third street
    ...  type=office

    ${response}=    POST On Session    address_session    /shoppers/${SHOPPER_ID}/address    headers=${header}    json=${body}
    Should Be Equal As Integers    ${response.status_code}    201

    ${response_body}=    Set Variable    ${response.json()}
    ${address_id}=    Get From Dictionary    ${response_body}[data]    addressId
    Log To Console    ${response_body}
    Set Global Variable    ${ADDRESS_ID}    ${address_id}

Get a particular address by addresssId
    [Documentation]    Test case to fetch a particular address by addressId
    Create Session    address_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${response}=    GET On Session    address_session    /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}    headers=${header}
    Should Be Equal As Integers    ${response.status_code}    200

    Log To Console    ${response.json()}

Update the address details
    [Documentation]    Test case to update the address details
    Create Session    address_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${body}=    Create Dictionary
    ...  addressId=88
    ...  buildingInfo=atlantic way
    ...  city=pune
    ...  country=India
    ...  landmark=nbc store
    ...  name=Capybara
    ...  phone=9876543210
    ...  pincode=432102
    ...  state=Maharashtra
    ...  streetInfo=third street
    ...  type=office

    ${response}=    PUT On Session    address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}   headers=${header}   json=${body}
    Should Be Equal As Integers    ${response.status_code}    200

    Log To Console    ${response.json()}

Delete the address
    [Documentation]    Test case to delete the address
    Create Session    address_session   ${BASE_URL}  verify=False

    ${header}=    Create Dictionary
    ...  Authorization=Bearer ${token}

    ${response}=    DELETE On Session    address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}   headers=${header}
    Should Be Equal As Integers    ${response.status_code}    204





    
    







