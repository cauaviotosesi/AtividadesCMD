@echo off
title Sistemas
color 03

:listaCompras
cls
echo ====================================================
echo                  LISTA DE COMPRAS
echo ====================================================
echo ----------------------------------------------------
echo Deseja inserir um novo item a sua lista de compras?
echo [S] = Sim
echo [N] = Nao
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
        goto listaCompras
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
    goto listaCompras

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
    goto Inicio   