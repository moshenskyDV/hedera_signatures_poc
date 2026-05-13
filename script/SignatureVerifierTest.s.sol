// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {IHederaAccountService} from "hiero-contracts/account-service/IHederaAccountService.sol";
import {SignatureVerifier} from "../src/SignatureVerifier.sol";

// To test existing instance of verifier
contract SignatureVerifierTestScript is Script {
    // Replace by your address on testnet
    SignatureVerifier public signatureVerifier = SignatureVerifier(0x341Cae43B1e77a9F39a9de1a29DEFE3633367e9B);

    function setUp() public {}

    function run() public {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        address deployerAddress = vm.addr(deployerKey);

        vm.startBroadcast(deployerKey);

        console.log("Signature verifier: ", address(signatureVerifier));

        bytes memory messageToSign = hex"d22dcfa2b87317e1b8f9b43598f0d219a6097b4d0000000000000000000000000000000000068cda0000000200000045";

        bytes32 messageHash = keccak256(messageToSign);
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(deployerKey, messageHash);
        bytes memory signature = abi.encodePacked(r, s, v);

        console.log("Message to sign:");
        console.logBytes(messageToSign);
        console.log("Message hash:");
        console.logBytes32(messageHash);
        console.log("Signature:");
        console.logBytes(signature);

        (int64 responseCode, bool authorized) = signatureVerifier._isAuthorizedRaw(
            deployerAddress,
            abi.encodePacked(messageHash),
            signature
        );

        console.log("Response code: ", uint64(responseCode));
        console.log("Authorized: ", authorized);


        vm.stopBroadcast();
    }
}
