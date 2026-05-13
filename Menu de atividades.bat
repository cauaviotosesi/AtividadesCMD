@echo off
title ATIVIDADES

:i
color 05
cls
echo ====================================================
echo                  MENU DE ATIVIDADES
echo ====================================================
echo ----------------------------------------------------
echo [1]  Saudacao
echo [2]  Calculadora
echo [3]  Lista de compras
echo [x]  Sair
echo ----------------------------------------------------
echo.
set /p o=Deseja entrar em qual sistema? [1, 2, 3 ou x]: 

    if "%o%" == "1" (
        call :Saudacao
        goto i
    ) else if "%o%" == "2" (
        call :Calculadora
        goto i
    ) else if "%o%" == "3" (
        call :Lista
        goto i
    ) else if "%o%" == "x" (
        goto sair
    ) else if "%o%" == "X" (
        goto sair
        exit
    ) else (
        echo [ERRO] Alternativa invalida! Tente novamente.
        pause >nul
        goto i
    )

:sair
echo Voce escolheu sair.
echo O CMD fechara em 3 segundos.
timeout /t 1 /nobreak >nul
echo O CMD fechara em 2 segundos.
timeout /t 1 /nobreak >nul
echo O CMD fechara em 1 segundos.
timeout /t 1 /nobreak >nul
exit

:Saudacao
set /p nome=Digite seu nome: 
echo.
echo -----------------------------------------------------------------------------
echo Seja bem-vindo ao nosso sistema %nome%! Espero conseguir te ajudar com algo.
echo -----------------------------------------------------------------------------
exho.
echo Pressione qualquer tecla para retornar ao menu principal...
pause >nul
exit /b

:Calculadora
cls
echo ==============================
echo           Calculadora                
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
    if "%conta%" == "5" exit /b        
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

echo.
echo.
pause >nul
goto Calculadora

:Lista
cls
echo ====================================================
echo                  LISTA DE COMPRAS
echo ====================================================
echo ----------------------------------------------------
echo Deseja inserir um novo item a sua lista de compras?
echo [S] = Sim
echo [N] = Nao (voltar ao menu inicial)
echo ----------------------------------------------------
echo.
set /p o=[S/N]:  
echo.

:: Iniciando if & else, tratamento de resposta do usúario.
    if "%o%" == "S" (
        goto sim
    ) else if "%o%" == "s" (
        goto sim
    ) else if "%o%" == "sim" (
        goto sim
    ) else if "%o%" == "Sim" (
        goto sim
    ) else if "%o%" == "N" (
        goto nao
    ) else if "%o%" == "n" (
        goto nao
    ) else if "%o%" == "não" (
        goto nao
    ) else if "%o%" == "Não" (
        goto nao
    ) else (
        echo.
        echo [ERRO] Voce digitou algo diferente do esperado! Tente novamente.
        echo.
        pause >nul
        goto Lista
    ) 

        :: Adcionando novos itens para a lista de compras!
:sim
echo ----------------- ADICIONAR ITEM -------------------
set /p item=Digite o que deseja: 
echo %item% >> Lista-Compras.txt
echo.
echo O item %item% foi adicionado com SUCESSO!
echo.
echo pressione qualquer tecla para voltar ao inicio.
echo ----------------------------------------------------
echo.
pause >nul
goto Lista

        :: Finalizando o sistema!
:nao
echo ---------------- FINALIZANDO LISTA -----------------
echo Voce nao deseja mais adicionar itens!
echo Um arquivo TXT foi adcionado a sua area de trabalho!
echo.
echo Obrigado por usar nosso sistema!
echo ----------------------------------------------------
echo.
pause >nul
exit /b