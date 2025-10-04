// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

contract DeployFundMe is Script {
    function run() external returns (FundMe) {
        // anything i do before the vm.startBroadcast() is not a real transaction
        // so it's not visible on the blockchain
        HelperConfig helperConfig = new HelperConfig();
        // since activeNetworkConfig is a struct, we need to access the priceFeed field
        // using the bracket notation eg   (address ethUsdPriceFeed,) = helperConfig.activeNetworkConfig()
        // but solidity will understand what below because we have just one variable in the struct
        address ethUsdPriceFeed = helperConfig.activeNetworkConfig();

        vm.startBroadcast();
        FundMe fundMe = new FundMe(ethUsdPriceFeed);
        vm.stopBroadcast();
        return fundMe;
    }
}
