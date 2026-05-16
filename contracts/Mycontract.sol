// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;
contract Counter  {
    int256 public count=550;
    string public him ="Hello World !";

    function get() public view returns (int256){
        return count+1;


    }
    int256 public minInt = type(int256).min;
    function inc() public {
        count=count+1;
    }
    string public text = "Hello";
    uint256 public num = 123;

    function doSomething() public view returns (uint256,address) {
        // Local variables are not saved to the blockchain.
      

        // Here are some global variables
        uint256 timestamp = block.timestamp; // Current block timestamp
        address sender = msg.sender; // address of the caller
        return (timestamp,sender);
    }
}