*** Settings ***
Library    SeleniumLibrary
Library    String
*** Variables ***
${MainURL}    https://btech.com/en
${browser}                gc
${search bar}            (//input[@data-testid="search-input"])[1]
${xpath_text}            (//h2[contains(text(), 'iPhone 16')])[1]
${path}                  //h2[contains(text(), 'iPhone 16')]
${Assert image Xpath}    (//img[@class="object-contain size-3xlarge laptop:max-h-none laptop:aspect-square laptop:h-[90%] laptop:w-[90%] rounded-small"])[1]
${Scroll Xpath}           //h3[normalize-space(text())='Follow us']
${Add_to_cart_btn}        (//button[@data-slot="button"])[3]
${Cart_btn}               //a[@class="flex flex-col gap-3xsmall items-center text-xxsmall text-center"]

*** Keywords ***
open_the_browser
    Open Browser        ${MainURL}        ${browser}
    Maximize Browser Window

Click on Search and type "iphone16"
    [Arguments]    ${search input}
    Wait Until Element Is Visible         ${search bar}
    Input Text          ${search bar}     ${search input}
    Press Keys       ${search bar}         ENTER
    Wait Until Element Is Enabled    //a[@class="after:absolute after:inset-0 z-10"]        20
    Wait Until Page Contains    iPhone 16


Get the exact search
    [Arguments]    ${search input}
    ${xpath_item}      Set Variable    //a[@class="after:absolute after:inset-0 z-10"]
    ${list}    Get Webelements     ${xpath_item}
    FOR    ${el}    IN    @{list}
    ${txt}=    Get Text    ${el}
    Log    Item: ${txt}
    ${new_txt}=    Fetch From Left    ${txt}    ,
    ${parts}=    Split String    ${new_txt}    Apple
    ${model}=    Strip String    ${parts}[1]
    IF    "${model}" == "${search input}"
        Click Element    ${el}
        Exit For Loop
    END

    END
    Wait Until Element Is Visible        ${Assert image Xpath}       20s

Assert that the result has an image
    Wait Until Element Is Visible        ${Assert image Xpath}
    Page Should Contain Element          ${Assert image Xpath}


Add To Cart
    Scroll Element Into View       ${Scroll Xpath}
    Wait Until Element Is Visible    ${Add_to_cart_btn} 
    Click Element    ${Add_to_cart_btn}


Navigate to the Cart
    Click Element    ${Cart_btn}
    Wait Until Page Contains    Subtotal