// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title MockLedger
/// @notice Minimal ledger: owner-only writes, public reads, emits an event.
contract MockLedger {
    struct Entry {
        address author;
        uint256 amount;
        string memo;
        uint256 timestamp;
    }

    address public immutable owner;
    mapping(uint256 => Entry) private _entries;
    mapping(uint256 => bool) private _exists;

    event Recorded(uint256 indexed id, address indexed author, uint256 amount, string memo);

    error NotOwner(address caller);
    error EntryExists(uint256 id);
    error EntryNotFound(uint256 id);

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner(msg.sender);
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function record(uint256 id, uint256 amount, string calldata memo) external onlyOwner {
        if (_exists[id]) revert EntryExists(id);
        _entries[id] = Entry({
            author: msg.sender,
            amount: amount,
            memo: memo,
            timestamp: block.timestamp
        });
        _exists[id] = true;
        emit Recorded(id, msg.sender, amount, memo);
    }

    function get(uint256 id) external view returns (Entry memory) {
        if (!_exists[id]) revert EntryNotFound(id);
        return _entries[id];
    }

    function exists(uint256 id) external view returns (bool) {
        return _exists[id];
    }
}
