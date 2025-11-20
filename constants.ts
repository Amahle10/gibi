export const APP_NAME = "Gibi";
export const CURRENCY_SYMBOL = "ZAR"; // Contextual for township/South Africa context, or generic Tokens

// Mock ABI for the contract defined in GibiPay.sol
export const GIBI_ABI = [
  "function balanceOf(address owner) view returns (uint256)",
  "function transfer(address to, uint256 amount) returns (bool)",
  "function deposit() payable",
  "function withdraw(uint256 amount)",
  "event Transfer(address indexed from, address indexed to, uint256 value)"
];

// Placeholder - would be replaced by real deployment address
export const CONTRACT_ADDRESS = "0x5FbDB2315678afecb367f032d93F642f64180aa3";

export const MOCK_TRANSACTIONS = [
  { id: '1', type: 'incoming', amount: 150, counterparty: '0x123...456', timestamp: Date.now() - 86400000, description: 'Vegetable Sales', status: 'completed' },
  { id: '2', type: 'outgoing', amount: 50, counterparty: '0x789...012', timestamp: Date.now() - 172800000, description: 'Airtime Stock', status: 'completed' },
  { id: '3', type: 'deposit', amount: 500, counterparty: 'Agent: Mama Dlamini', timestamp: Date.now() - 259200000, description: 'Cash Deposit', status: 'completed' },
] as const;