// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

contract TimedLock {
    address public beneficiary;
    uint256 public releaseTime;

    event Locked(address indexed from, uint256 amount, uint256 releaseTime);
    event Released(address indexed to, uint256 amount);

    constructor(address _beneficiary, uint256 _releaseTime) payable {
        require(_beneficiary != address(0), "TimedLock: zero beneficiary");
        require(_releaseTime > block.timestamp, "TimedLock: releaseTime in past");
        beneficiary = _beneficiary;
        releaseTime = _releaseTime;
        if (msg.value > 0) {
            emit Locked(msg.sender, msg.value, releaseTime);
        }
    }

    // Allow deposits
    receive() external payable {
        emit Locked(msg.sender, msg.value, releaseTime);
    }

    function release() external {
        require(block.timestamp >= releaseTime, "TimedLock: not yet");
        uint256 bal = address(this).balance;
        require(bal > 0, "TimedLock: empty");
        payable(beneficiary).transfer(bal);
        emit Released(beneficiary, bal);
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
