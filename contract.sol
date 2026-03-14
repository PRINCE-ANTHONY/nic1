// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CertificateVerification {

    mapping(string => bool) private certificates;

    function addCertificate(string memory _hash) public {
        certificates[_hash] = true;
    }

    function verifyCertificate(string memory _hash) public view returns (bool) {
        return certificates[_hash];
    }
}
