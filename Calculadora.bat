@echo off

title Calculadora

:Calculadora
    cls
    echo ==============================
    echo           calculadora                
    echo ==============================
    echo.
    echo ______________________________
    echo Escolha a operacao matematica:
    echo.
    echo [1] Adicao (+)
    echo [2] Subtracao (-)
    echo [3] Multiplicacao (*)
    echo [4] Divisao (/)
    echo [5] Sair
    echo ______________________________
    echo.

    set /p conta=Escolhe dentre as opcoes:
    echo.

            if %conta% GEQ 1 if %conta% LEQ 5 (
                goto Numeros
            ) else (
                echo Voce digitou algo errado, digite novamente.
                pause
                goto Calculadora
            )
                echo.

:Numeros
            if "%conta%" == "5" exit
            
    set /p n1=Informe n1: 
    set /p n2=Informe n2: 
        echo.

    set /a soma=%n1% + %n2%
    set /a sub=%n1% - %n2%
    set /a mult=%n1% * %n2%
    set /a div=%n1% / %n2%

            if "%conta%" == "1" (
                echo ---------------------------------------------
                echo O resultado de sua soma: %n1% + %n2% = %soma%
                echo ---------------------------------------------
            )
            if "%conta%" == "2" (
                echo -------------------------------------------------
                echo O resultado de sua subtracao: %n1% - %n2% = %sub%
                echo -------------------------------------------------
            )
            if "%conta%" == "3" (
                echo ------------------------------------------------------
                echo O resultado de sua multiplicacao: %n1% * %n2% = %mult%
                echo ------------------------------------------------------
            )
            if "%conta%" == "4" (
                echo -----------------------------------------------
                echo O resultado de sua divisao: %n1% / %n2% = %div%
                echo -----------------------------------------------
            )
::echo a soma é %n1% + %n2% = %soma%
::echo a multiplicacao é %n1% x %n2% = %mult%
::echo a divisao é %n1% / %n2% = %div%
    echo.
    echo.
    
pause
goto Calculadora