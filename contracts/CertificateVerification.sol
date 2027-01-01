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

    event CertificateRegistered(string certId, string docHash, string studentRef);

    function registerCertificate(
        string memory _certId,
        string memory _docHash,
        string memory _studentRef
    ) public {
        require(bytes(_certId).length > 0, "Certificate ID is required");
        require(bytes(_docHash).length > 0, "Document hash is required");
        require(bytes(_studentRef).length > 0, "Student reference is required");
        require(!certificates[_certId].exists, "Certificate already registered");

        certificates[_certId] = Certificate({
            certId: _certId,
            docHash: _docHash,
            studentRef: _studentRef,
            exists: true
        });

        emit CertificateRegistered(_certId, _docHash, _studentRef);
    }

    function verifyCertificate(string memory _certId, string memory _submittedHash) public view returns (bool) {
        require(certificates[_certId].exists, "Certificate not found");
        return keccak256(abi.encodePacked(certificates[_certId].docHash)) == keccak256(abi.encodePacked(_submittedHash));
    }
}
