import React, { useState, useEffect } from 'react';
import { BlockchainProvider, useBlockchain } from './context/BlockchainContext';
import { Navigation } from './components/Navigation';
import { Home } from './pages/Home';
import { Pay } from './pages/Pay';
import { Wallet } from './pages/Wallet';
import { Assistant } from './pages/Assistant';
import { NavigationTab } from './types';
import { Button } from './components/Button';

// Wrapper to handle login state
const AppContent: React.FC = () => {
  const { userState, connectWallet } = useBlockchain();
  const [currentTab, setCurrentTab] = useState<NavigationTab>(NavigationTab.HOME);
  const [loading, setLoading] = useState(false);

  const handleLogin = async () => {
    setLoading(true);
    await connectWallet();
    setLoading(false);
  };

  if (!userState.isConnected) {
    return (
      <div className="h-screen bg-gradient-to-br from-brand-800 to-brand-600 flex flex-col items-center justify-center p-8 text-white">
        <div className="w-24 h-24 bg-white rounded-3xl flex items-center justify-center mb-6 shadow-2xl shadow-brand-900">
           <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={2} stroke="currentColor" className="w-12 h-12 text-brand-600">
             <path strokeLinecap="round" strokeLinejoin="round" d="M12 6v12m-3-2.818l.879.659c1.171.879 3.07.879 4.242 0 1.172-.879 1.172-2.303 0-3.182C13.536 12.219 12.768 12 12 12c-.725 0-1.45-.22-2.003-.659-1.106-.879-1.106-2.303 0-3.182s2.9-.879 4.006 0l.415.33M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
           </svg>
        </div>
        <h1 className="text-4xl font-bold mb-2 text-center">Gibi</h1>
        <p className="text-brand-100 text-center mb-8 max-w-xs">Simple, secure payments for your business. No bank required.</p>
        
        <Button onClick={handleLogin} isLoading={loading} className="bg-white text-brand-700 hover:bg-gray-100 w-full max-w-xs font-bold text-lg shadow-xl">
          Get Started
        </Button>
        
        <p className="mt-6 text-xs text-brand-200 opacity-60">Powered by Blockchain & AI</p>
      </div>
    );
  }

  return (
    <div className="h-screen flex flex-col max-w-md mx-auto bg-white shadow-2xl overflow-hidden relative">
      <main className="flex-1 overflow-y-auto no-scrollbar">
        {currentTab === NavigationTab.HOME && <Home />}
        {currentTab === NavigationTab.PAY && <Pay />}
        {currentTab === NavigationTab.WALLET && <Wallet />}
        {currentTab === NavigationTab.ASSISTANT && <Assistant />}
      </main>
      <Navigation currentTab={currentTab} setTab={setCurrentTab} />
    </div>
  );
};

const App: React.FC = () => {
  return (
    <BlockchainProvider>
      <AppContent />
    </BlockchainProvider>
  );
};

export default App;