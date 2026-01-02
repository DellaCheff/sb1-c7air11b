import { ReactNode, useState } from 'react';
import { useAuth } from '../../contexts/AuthContext';
import {
  LayoutDashboard,
  Box,
  Calendar,
  FileText,
  CheckSquare,
  DollarSign,
  Users,
  Settings,
  LogOut,
  Menu,
  X,
  Music
} from 'lucide-react';

interface DashboardLayoutProps {
  children: ReactNode;
  currentPage: string;
  onNavigate: (page: string) => void;
}

interface NavItemProps {
  icon: React.ReactNode;
  label: string;
  page: string;
  currentPage: string;
  onClick: (page: string) => void;
}

function NavItem({ icon, label, page, currentPage, onClick }: NavItemProps) {
  const isActive = currentPage === page;

  return (
    <button
      onClick={() => onClick(page)}
      className={`w-full flex items-center space-x-3 px-4 py-3 rounded-lg transition-all ${
        isActive
          ? 'bg-blue-600 text-white'
          : 'text-gray-700 hover:bg-gray-100'
      }`}
    >
      {icon}
      <span className="font-medium">{label}</span>
    </button>
  );
}

export function DashboardLayout({ children, currentPage, onNavigate }: DashboardLayoutProps) {
  const { profile, signOut } = useAuth();
  const [sidebarOpen, setSidebarOpen] = useState(false);

  const navigation = [
    { icon: <LayoutDashboard className="w-5 h-5" />, label: 'Dashboard', page: 'dashboard' },
    { icon: <Box className="w-5 h-5" />, label: 'Equipamentos', page: 'equipment' },
    { icon: <Calendar className="w-5 h-5" />, label: 'Agenda', page: 'calendar' },
    { icon: <FileText className="w-5 h-5" />, label: 'Orçamentos', page: 'quotes' },
    { icon: <CheckSquare className="w-5 h-5" />, label: 'Checklists', page: 'checklists' },
    { icon: <DollarSign className="w-5 h-5" />, label: 'Financeiro', page: 'financial' },
    { icon: <Users className="w-5 h-5" />, label: 'Clientes', page: 'clients' },
  ];

  const handleSignOut = async () => {
    await signOut();
  };

  return (
    <div className="min-h-screen bg-gray-50">
      <aside className={`fixed inset-y-0 left-0 z-50 w-64 bg-white border-r border-gray-200 transform transition-transform duration-300 ease-in-out lg:translate-x-0 ${
        sidebarOpen ? 'translate-x-0' : '-translate-x-full'
      }`}>
        <div className="flex flex-col h-full">
          <div className="flex items-center justify-between p-6 border-b border-gray-200">
            <div className="flex items-center space-x-3">
              <div className="w-10 h-10 bg-blue-600 rounded-lg flex items-center justify-center">
                <Music className="w-6 h-6 text-white" />
              </div>
              <div>
                <h1 className="text-lg font-bold text-gray-900">EventSound</h1>
                <p className="text-xs text-gray-500">Pro</p>
              </div>
            </div>
            <button
              onClick={() => setSidebarOpen(false)}
              className="lg:hidden text-gray-500 hover:text-gray-700"
            >
              <X className="w-6 h-6" />
            </button>
          </div>

          <nav className="flex-1 p-4 space-y-1 overflow-y-auto">
            {navigation.map((item) => (
              <NavItem
                key={item.page}
                icon={item.icon}
                label={item.label}
                page={item.page}
                currentPage={currentPage}
                onClick={onNavigate}
              />
            ))}
          </nav>

          <div className="p-4 border-t border-gray-200">
            <div className="mb-4 p-3 bg-gray-50 rounded-lg">
              <p className="text-sm font-medium text-gray-900">{profile?.full_name}</p>
              <p className="text-xs text-gray-500">{profile?.email}</p>
              <p className="text-xs text-blue-600 mt-1 capitalize">{profile?.role}</p>
            </div>

            <button
              onClick={handleSignOut}
              className="w-full flex items-center space-x-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg transition-all"
            >
              <LogOut className="w-5 h-5" />
              <span className="font-medium">Sair</span>
            </button>
          </div>
        </div>
      </aside>

      <div className="lg:pl-64">
        <header className="sticky top-0 z-40 bg-white border-b border-gray-200">
          <div className="flex items-center justify-between px-6 py-4">
            <button
              onClick={() => setSidebarOpen(true)}
              className="lg:hidden text-gray-500 hover:text-gray-700"
            >
              <Menu className="w-6 h-6" />
            </button>

            <div className="flex-1 lg:flex-none">
              <h2 className="text-xl font-bold text-gray-900 capitalize">
                {navigation.find(item => item.page === currentPage)?.label || 'Dashboard'}
              </h2>
            </div>
          </div>
        </header>

        <main className="p-6">
          {children}
        </main>
      </div>

      {sidebarOpen && (
        <div
          className="fixed inset-0 bg-black bg-opacity-50 z-40 lg:hidden"
          onClick={() => setSidebarOpen(false)}
        />
      )}
    </div>
  );
}
