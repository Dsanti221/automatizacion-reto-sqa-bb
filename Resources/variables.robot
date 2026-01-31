*** Settings ***
Documentation    Pruebas de API con Robot Framework - Reto - David Santiago Vallejo Gaitan

*** Variables ***
${BROWSER}           chrome
${WAIT}              0.5
${BASE_URL}     https://fakestoreapi.com
${ID_INEXISTENTE}       99999999999999999
${ID_NO_NUMERICO}       XYZ#*
${ID}       1