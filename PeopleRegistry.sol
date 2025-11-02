// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract PeopleRegistry {
    // Define a struct to store person info
    struct Person {
        string name;
        uint256 age;
        string city;
    }

    // Array to store all people
    Person[] public people;

    // Event to log when a new person is added
    event PersonAdded(string name, uint256 age, string city);

    // Function to add a new person
    function addPerson(string memory _name, uint256 _age, string memory _city) public {
        people.push(Person(_name, _age, _city));
        emit PersonAdded(_name, _age, _city);
    }

    // Function to get the number of people stored
    function getPeopleCount() public view returns (uint256) {
        return people.length;
    }

    // Function to get a person by index
    function getPerson(uint256 _index) public view returns (string memory, uint256, string memory) {
        require(_index < people.length, "Index out of bounds");
        Person memory person = people[_index];
        return (person.name, person.age, person.city);
    }
    
}
