// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

import "remix_tests.sol";

contract Veterinaria_AlvaroLopez {
    
    struct Registro {
        uint256 id;
        string nombre;
        uint256 edad;
    }
    
    Registro[] public registros;
    
    // 3.c) Atributo con la dirección por defecto del contrato (Reemplaza con tu hash de despliegue)
    address public dirContrato = 0x5171e2d76830114671232851534537455104a333; 

    constructor() {
        console.log("Ejecutado por: 102030 - Alvaro Emanuel Lopez Ortega");
    }
    
    // 3.a) Método agregarElemento
    function agregarElemento(uint256 _id, string memory _nombre, uint256 _edad) public {
        registros.push(Registro(_id, _nombre, _edad));
    }
    
    // 3.b) Método contarElementos
    function contarElementos() public view returns (uint256) {
        return registros.length;
    }
}