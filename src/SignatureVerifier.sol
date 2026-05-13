// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {HederaAccountService} from "hiero-contracts/account-service/HederaAccountService.sol";

contract SignatureVerifier is HederaAccountService {
    address constant public HAS_PRECOMPILE = 0x000000000000000000000000000000000000016a;

    function _isAuthorized(
        address account,
        bytes memory message,
        bytes memory signature
    ) external returns (int64 responseCode, bool authorized) {
        return isAuthorized(account, message, signature);
    }

    function _isAuthorizedRaw(
        address account,
        bytes memory messageHash,
        bytes memory signature
    ) external returns (int64 responseCode, bool authorized) {
        return isAuthorizedRaw(account, messageHash, signature);
    }
}
