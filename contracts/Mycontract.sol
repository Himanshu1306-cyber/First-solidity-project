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
    address public constant MY_ADDRESS =
        0x777788889999AaAAbBbbCcccddDdeeeEfFFfCcCc;
    uint256 public constant MY_UINT = 123;
    address public immutable myAddr;
    uint256 public immutable myUint;

    string public companyName= "ola";
    uint256 public Charge =40;
    constructor(uint256 deliveryCharge, string memory _name) {
        companyName = _name;
        Charge = deliveryCharge;
        
    }
    uint256 data;
    function set(uint256 _data) public {
        data=_data;
    }
    function getdata()public view returns(uint256){
        return data;

    }
    uint256 public oneWei = 1 wei;
    // 1 wei is equal to 1
    bool public isOneWei = (oneWei == 1);

    uint256 public oneGwei = 1 gwei;
    // 1 gwei is equal to 10^9 wei
    bool public isOneGwei = (oneGwei == 1e9);

    uint256 public oneEther = 1 ether;
    // 1 ether is equal to 10^18 wei
    bool public isOneEther = (oneEther == 1e18);
    uint256 public i = 0;

    // Using up all of the gas that you send causes your transaction to fail.
    // State changes are undone.
    // Gas spent is not refunded.
    function forever() public {
        // Here we run a loop until all of the gas are spent
        // and the transaction fails
        while (true) {
            i += 1;
        }
    }
   function foo(uint256 x) public pure returns (uint256) {
        if (x < 10) {
            return 0;
        } else if (x < 20) {
            return 1;
        } else {
            return 2;
        }
    }

    function ternary(uint256 _x) public pure returns (uint256) {
        // if (_x < 10) {
        //     return 1;
        // }
        // return 2;

        // shorthand way to write if / else statement
        // the "?" operator is called the ternary operator
        return _x < 10 ? 1 : 2;
    }
}
