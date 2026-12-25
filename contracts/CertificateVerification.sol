// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CertificateVerification {
    struct Certificate {
        string certId;
        string docHash;
        string studentRef;
        bool exists;
    }

    mapping(string => Certificate) public certificates;
}
