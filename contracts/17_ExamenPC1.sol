// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

import "remix_tests.sol";

contract Sistemas_AlvaroLopez {
    
    struct Registro {
        uint256 id;
        string nombre;
        uint256 edad;
        bool estado; 
    }
    
    // 6.a) Variable de estado para incremento manual
    uint256 public cantidad;
    
    // 6.b) Reemplazo de array por mapping (ID => Registro)
    mapping(uint256 => Registro) public registros;
    
    // Estructuras auxiliares internas para control y listado en Remix-Light
    uint256[] private listaDeIds;
    mapping(uint256 => bool) private idExiste;

    address public dirContrato = 0x5171e2d76830114671232851534537455104a333;

    modifier registrarLog() {
        _;
    }

    constructor() registrarLog {}
    
    function agregarElemento(uint256 _id, string memory _nombre, uint256 _edad) public registrarLog {
        // 4.b) Validar que no se repita el ID usando el mapping de control
        require(!idExiste[_id], "ID ya existe");
        require(bytes(_nombre).length > 0, "El nombre no puede estar vacio");
        
        // Guardar en el mapping principal
        registros[_id] = Registro(_id, _nombre, _edad, true);
        
        // Actualizar controles internos
        idExiste[_id] = true;
        listaDeIds.push(_id);
        
        // 6.a) Incremento manual obligatorio
        cantidad++;
    }
    
    function contarElementos() public view registrarLog returns (uint256) {
        return cantidad;
    }

    // 6.d) Modificado para trabajar directamente por ID, no por posición
    function inactivarElemento(uint256 _id) public registrarLog {
        require(idExiste[_id], "El ID no existe");
        registros[_id].estado = false;
    }

    // 5.b) Mantener función de pintar activos adaptada al mapping mediante la lista interna
    function pintarElementosActivos() public view registrarLog {
        for (uint256 i = 0; i < listaDeIds.length; i++) {
            uint256 idActual = listaDeIds[i];
            if (registros[idActual].estado == true) {
                Assert.ok(registros[idActual].estado, registros[idActual].nombre);
            }
        }
    }
}