// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

import "hardhat/console.sol";

contract Sistemas_AlvaroLopez {
    
    // 2.a) Estructura con 3 atributos (id obligatorio)
    struct Registro {
        uint256 id;
        string nombre;
        uint256 edad;
    }
    
    // 2.b) Arreglo público del tipo de la estructura
    Registro[] public registros;
    
    // 2.c) Constructor con console.log exacto
    constructor() {
        console.log("Ejecutado por: 102030 - Alvaro Emanuel Lopez Ortega");
    }
}