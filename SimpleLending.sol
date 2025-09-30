// SimpleLending.sol
// A simple Solidity contract to deposit and withdraw Ether
pragma solidity ^0.8.0;

contract SimpleLending {
    mapping(address => uint256) public balances;

    // Deposit Ether into the contract
    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    // Withdraw Ether from the contract
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }
}
