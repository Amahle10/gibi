// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract GibiWallet {
    // Contract owner
    address public owner;
    
    // Token details
    string public constant name = "Gibi Coin";
    string public constant symbol = "GBC";
    uint8 public constant decimals = 18;
    uint256 public totalSupply;
    
    // Balances mapping
    mapping(address => uint256) public balances;
    
    // Transaction history
    struct Transaction {
        address from;
        address to;
        uint256 amount;
        string description;
        uint256 timestamp;
    }
    
    Transaction[] public transactions;
    
    // Vendor ratings system
    struct VendorRating {
        uint256 totalRatings;
        uint256 sumRatings;
        uint256 ratingCount;
    }
    
    mapping(address => VendorRating) public vendorRatings;
    mapping(address => bool) public trustedVendors;
    
    // Events
    event Transfer(address indexed from, address indexed to, uint256 amount, string description);
    event RatingAdded(address indexed vendor, uint256 rating, uint256 newAverage);
    event TrustedVendorStatusUpdated(address indexed vendor, bool status);
    
    // Modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    constructor() {
        owner = msg.sender;
        totalSupply = 1000000 * 10**uint256(decimals); // 1 million GBC
        balances[owner] = totalSupply;
    }
    
    // Transfer tokens with description for transaction tracking
    function transfer(address to, uint256 amount, string memory description) public returns (bool) {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        require(to != address(0), "Cannot transfer to zero address");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // Record transaction
        transactions.push(Transaction({
            from: msg.sender,
            to: to,
            amount: amount,
            description: description,
            timestamp: block.timestamp
        }));
        
        emit Transfer(msg.sender, to, amount, description);
        return true;
    }
    
    // QR Code payment - simplified transfer
    function qrCodePayment(address to, uint256 amount) public returns (bool) {
        return transfer(to, amount, "QR Code Payment");
    }
    
    // Get user balance
    function getBalance(address user) public view returns (uint256) {
        return balances[user];
    }
    
    // Get transaction count
    function getTransactionCount() public view returns (uint256) {
        return transactions.length;
    }
    
    // Get transaction by index
    function getTransaction(uint256 index) public view returns (
        address from,
        address to,
        uint256 amount,
        string memory description,
        uint256 timestamp
    ) {
        require(index < transactions.length, "Invalid transaction index");
        Transaction memory txn = transactions[index];
        return (txn.from, txn.to, txn.amount, txn.description, txn.timestamp);
    }
    
    // Rate a vendor (1-5 stars)
    function rateVendor(address vendor, uint256 rating) public {
        require(rating >= 1 && rating <= 5, "Rating must be between 1 and 5");
        require(vendor != msg.sender, "Cannot rate yourself");
        
        VendorRating storage vendorRating = vendorRatings[vendor];
        vendorRating.sumRatings += rating;
        vendorRating.ratingCount++;
        vendorRating.totalRatings = vendorRating.sumRatings / vendorRating.ratingCount;
        
        // Auto-trust vendors with high ratings
        if (vendorRating.totalRatings >= 4 && vendorRating.ratingCount >= 5) {
            trustedVendors[vendor] = true;
            emit TrustedVendorStatusUpdated(vendor, true);
        }
        
        emit RatingAdded(vendor, rating, vendorRating.totalRatings);
    }
    
    // Get vendor rating
    function getVendorRating(address vendor) public view returns (uint256 averageRating, uint256 totalRatings) {
        VendorRating memory rating = vendorRatings[vendor];
        return (rating.totalRatings, rating.ratingCount);
    }
    
    // Check if vendor is trusted
    function isTrustedVendor(address vendor) public view returns (bool) {
        return trustedVendors[vendor];
    }
    
    // Owner functions for managing the system
    function mintTokens(address to, uint256 amount) public onlyOwner {
        balances[to] += amount;
        totalSupply += amount;
    }
    
    function setTrustedVendor(address vendor, bool status) public onlyOwner {
        trustedVendors[vendor] = status;
        emit TrustedVendorStatusUpdated(vendor, status);
    }
    
    // Get user transaction history (simplified - returns last 10 transactions)
    function getUserTransactions(address user) public view returns (
        address[] memory,
        uint256[] memory,
        string[] memory,
        uint256[] memory
    ) {
        uint256 userTxCount = 0;
        
        // First, count user's transactions
        for (uint256 i = 0; i < transactions.length; i++) {
            if (transactions[i].from == user || transactions[i].to == user) {
                userTxCount++;
            }
        }
        
        // Initialize arrays
        address[] memory fromAddresses = new address[](userTxCount);
        uint256[] memory amounts = new uint256[](userTxCount);
        string[] memory descriptions = new string[](userTxCount);
        uint256[] memory timestamps = new uint256[](userTxCount);
        
        // Populate arrays
        uint256 currentIndex = 0;
        for (uint256 i = 0; i < transactions.length; i++) {
            if (transactions[i].from == user || transactions[i].to == user) {
                fromAddresses[currentIndex] = transactions[i].from;
                amounts[currentIndex] = transactions[i].amount;
                descriptions[currentIndex] = transactions[i].description;
                timestamps[currentIndex] = transactions[i].timestamp;
                currentIndex++;
            }
        }
        
        return (fromAddresses, amounts, descriptions, timestamps);
    }
}