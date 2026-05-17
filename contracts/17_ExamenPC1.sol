// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

import "hardhat/console.sol";

contract Sistemas_AlvaroLopez {
    
    struct Registro {
        uint256 id;
        string nombre;
        uint256 edad;
        bool estado; // 4.a) Atributo booleano estado
    }
    
    Registro[] public registros;
    address public dirContrato = 0x5171e2d76830114671232851534537455104a333;

    // 4.d) Modifier para no repetir el console.log
    modifier registrarLog() {
        console.log("Ejecutado por: 102030 - Alvaro Emanuel Lopez Ortega");
        _;
    }

    constructor() registrarLog {
        // El console.log se ejecuta automáticamente por el modifier
    }
    
    function agregarElemento(uint256 _id, string memory _nombre, uint256 _edad) public registrarLog {
        // 4.b) Validar ID repetido
        for(uint256 i = 0; i < registros.length; i++) {
            require(registros[i].id != _id, "ID ya existe");
        }
        
        // 4.c) Validación adicional (ej. Nombre no vacío)
        require(bytes(_nombre).length > 0, "El nombre no puede estar vacio");
        
        registros.push(Registro(_id, _nombre, _edad, true));
    }
    
    function contarElementos() public view registrarLog returns (uint256) {
        return registros.length;
    }
}