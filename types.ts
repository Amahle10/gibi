export interface Transaction {
  id: string;
  type: 'incoming' | 'outgoing' | 'deposit' | 'withdrawal';
  amount: number;
  counterparty: string; // address or name
  timestamp: number;
  description: string;
  status: 'pending' | 'completed' | 'failed';
}

export interface UserState {
  address: string | null;
  balance: number;
  isConnected: boolean;
  isMock: boolean;
}

export enum NavigationTab {
  HOME = 'HOME',
  PAY = 'PAY',
  WALLET = 'WALLET',
  ASSISTANT = 'ASSISTANT'
}

export interface ChatMessage {
  id: string;
  role: 'user' | 'model';
  text: string;
  timestamp: number;
}