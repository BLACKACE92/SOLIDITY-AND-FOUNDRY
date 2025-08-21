//SPDX-LICENSE-IDENTIFIER: MIT
pragma solidity ^0.8.13;

contract SimpleStorage {
    uint256 number;
    string words;

    function thenumber(uint256 _number, string memory _words) public {
        number = _number;
        words = _words;
    }

    function retievenumber() public view returns (uint256, string memory) {
        return (number, words);
    }
}
