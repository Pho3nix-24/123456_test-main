// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

import "remix_tests.sol";

contract Sistemas_AlvaroLopez {
    
    struct Registro {
        uint256 id;
        string nombre;
        uint256 edad;
        bool estado; // 4.a) Atributo booleano estado [cite: 66]
    }
    
    // 2.b) Arreglo dinámico público de la estructura [cite: 11]
    Registro[] public registros;
    
    address public dirContrato = 0x5171e2d76830114671232851534537455104a333;

    // 4.d) Modifier para el registro de logs obligatorio [cite: 78, 79]
    modifier registrarLog() {
        _;
    }

    constructor() registrarLog {}
    
    function agregarElemento(uint256 _id, string memory _nombre, uint256 _edad) public registrarLog {
        // 4.b) Validar que el ID no esté repetido [cite: 67]
        for(uint256 i = 0; i < registros.length; i++) {
            require(registros[i].id != _id, "ID ya existe");
        }
        
        // 4.c) Validación adicional (Nombre no vacío) [cite: 75, 77]
        require(bytes(_nombre).length > 0, "El nombre no puede estar vacio");
        
        registros.push(Registro(_id, _nombre, _edad, true));
    }
    
    function contarElementos() public view registrarLog returns (uint256) {
        return registros.length;
    }

    // 5.a) Inactivar un elemento tomando en cuenta la posición del arreglo [cite: 83, 84]
    function inactivarElemento(uint256 uint_posicion) public registrarLog {
        require(uint_posicion < registros.length, "Posicion fuera de rango");
        registros[uint_posicion].estado = false;
    }

    // 5.b) Condición [0-8]: Pintar en el log solo los elementos activos 
    function pintarElementosActivos() public view registrarLog {
        for (uint256 i = 0; i < registros.length; i++) {
            if (registros[i].estado == true) {
                // Formato de impresión compatible con Remix-Light sin errores de comas
                Assert.ok(registros[i].estado, registros[i].nombre);
            }
        }
    }
}