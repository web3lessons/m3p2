// SPDX-License-Identifier: MIT
pragma solidity 0.8.36;

contract PersonalVault {
  address payable public immutable owner;

  error Unauthorized();
  error TransferFailed();
  error InsufficientBalance();

  constructor() {
    owner = payable(msg.sender);
  }

  receive() external payable {}

  modifier onlyOwner() {
    if (msg.sender != owner) {
      revert Unauthorized();
    }

    _;
  }

  function withdraw() external onlyOwner {
    _withdraw(address(this).balance);
  }

  function withdraw(uint256 amount) external onlyOwner {
    if (amount > address(this).balance) {
      revert InsufficientBalance();
    }

    _withdraw(amount);
  }

  function _withdraw(uint256 amount) private {
    (bool success,) = owner.call{value: amount}("");

    if (!success) {
      revert TransferFailed();
    }
  }
}
