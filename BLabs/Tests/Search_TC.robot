*** Settings ***
Resource    ../Resources/Common.robot

*** Variables ***
${search_input}        iPhone 16

*** Test Cases ***
Add item to the cart
    open_the_browser
    Click On Search And Type "iphone16"    ${search_input}
    Get the exact search    ${search_input}
    Assert that the result has an image
    Add To Cart
    Navigate To The Cart
