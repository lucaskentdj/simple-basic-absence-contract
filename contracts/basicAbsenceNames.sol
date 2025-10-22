// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BasicAbsenceNames {
    struct Names {
        address sender;
        string name;
        string text;
        uint256 timestamp;
    }
    
    Names[] public names;
    
    event NamesRegistered(address indexed sender, string name, string text, uint256 timestamp);
    
    function postNames(string memory _name, string memory _text) public {
        require(bytes(_name).length > 0, "Names cannot be empty");
        require(bytes(_name).length <= 30, "Name is too long (max 30 chars)");
        require(bytes(_text).length > 0, "Text cannot be empty");
        require(bytes(_text).length <= 280, "Message too long (max 280 chars)");
        
        names.push(Names({
            sender: msg.sender,
            name: _name,
            text: _text,
            timestamp: block.timestamp
        }));
        
        emit NamesRegistered(msg.sender, _name, _text, block.timestamp);
    }
    
    function getNamesCount() public view returns (uint256) {
        return names.length;
    }
    
    function getNameOnIndex(uint256 _index) public view returns (
        address sender,
        string memory name,
        string memory text,
        uint256 timestamp
    ) {
        require(_index < names.length, "The name does not exist");
        Names memory nameOnIndex = names[_index];
        return (nameOnIndex.sender, nameOnIndex.name, nameOnIndex.text, nameOnIndex.timestamp);
    }
    
    function getAllNames() public view returns (Names[] memory) {
        return names;
    }
}