// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EspeCoin {
    address public docente;
    mapping(address => uint) public balances;

    event MonedasEntregadas(address estudiante, uint cantidad);
    event TransferenciaRealizada(address origen, address destino, uint cantidad);

    constructor() {
        docente = msg.sender;
        balances[msg.sender] = 1000;
    }

    modifier soloDocente() {
        require(msg.sender == docente, "Solo el docente puede realizar esta accion");
        _;
    }

    function entregarMonedas(address estudiante, uint cantidad) public soloDocente {
        require(estudiante != address(0), "Direccion invalida");
        require(cantidad > 0, "La cantidad debe ser mayor a cero");

        balances[estudiante] += cantidad;
        emit MonedasEntregadas(estudiante, cantidad);
    }

    function transferir(address destino, uint cantidad) public {
        require(destino != address(0), "Direccion invalida");
        require(cantidad > 0, "La cantidad debe ser mayor a cero");
        require(balances[msg.sender] >= cantidad, "Saldo insuficiente");

        balances[msg.sender] -= cantidad;
        balances[destino] += cantidad;

        emit TransferenciaRealizada(msg.sender, destino, cantidad);
    }
}