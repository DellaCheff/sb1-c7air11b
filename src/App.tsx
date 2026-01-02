import { useState } from 'react';
import { AuthProvider, useAuth } from './contexts/AuthContext';
import { AuthPage } from './pages/AuthPage';
import { DashboardLayout } from './components/layout/DashboardLayout';
import { DashboardPage } from './pages/DashboardPage';
import { EquipmentPage } from './pages/EquipmentPage';
import { ClientsPage } from './pages/ClientsPage';
import { CalendarPage } from './pages/CalendarPage';
import { QuotesPage } from './pages/QuotesPage';
import { ChecklistsPage } from './pages/ChecklistsPage';
import { FinancialPage } from './pages/FinancialPage';

function AppContent() {
  const { user, loading } = useAuth();
  const [currentPage, setCurrentPage] = useState('dashboard');

  if (loading) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
      </div>
    );
  }

  if (!user) {
    return <AuthPage />;
  }

  const renderPage = () => {
    switch (currentPage) {
      case 'dashboard':
        return <DashboardPage />;
      case 'equipment':
        return <EquipmentPage />;
      case 'clients':
        return <ClientsPage />;
      case 'calendar':
        return <CalendarPage />;
      case 'quotes':
        return <QuotesPage />;
      case 'checklists':
        return <ChecklistsPage />;
      case 'financial':
        return <FinancialPage />;
      default:
        return <DashboardPage />;
    }
  };

  return (
    <DashboardLayout currentPage={currentPage} onNavigate={setCurrentPage}>
      {renderPage()}
    </DashboardLayout>
  );
}

function App() {
  return (
    <AuthProvider>
      <AppContent />
    </AuthProvider>
  );
}

export default App;
