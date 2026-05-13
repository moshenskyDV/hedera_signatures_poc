// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {SignatureVerifier} from "../src/SignatureVerifier.sol";

// To deploy new instance of verifier
contract SignatureVerifierScript is Script {
    SignatureVerifier public signatureVerifier;

    function setUp() public {}

    function run() public {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerKey);

        signatureVerifier = new SignatureVerifier();

        vm.stopBroadcast();

        console.log("Deployed at: ", address(signatureVerifier));
    }
}
