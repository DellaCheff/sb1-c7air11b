import { useEffect, useState } from 'react';
import { supabase } from '../lib/supabase';
import { Box, Calendar, FileText, DollarSign, TrendingUp, AlertCircle } from 'lucide-react';

interface Stats {
  totalEquipment: number;
  availableEquipment: number;
  upcomingEvents: number;
  pendingQuotes: number;
  monthlyRevenue: number;
}

export function DashboardPage() {
  const [stats, setStats] = useState<Stats>({
    totalEquipment: 0,
    availableEquipment: 0,
    upcomingEvents: 0,
    pendingQuotes: 0,
    monthlyRevenue: 0,
  });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    loadStats();
  }, []);

  async function loadStats() {
    try {
      const [equipmentData, eventsData, quotesData, transactionsData] = await Promise.all([
        supabase.from('equipment').select('status', { count: 'exact' }),
        supabase
          .from('events')
          .select('*', { count: 'exact' })
          .gte('event_date', new Date().toISOString().split('T')[0])
          .in('status', ['confirmed', 'in_progress']),
        supabase
          .from('quotes')
          .select('*', { count: 'exact' })
          .eq('status', 'sent'),
        supabase
          .from('financial_transactions')
          .select('amount')
          .gte('payment_date', new Date(new Date().getFullYear(), new Date().getMonth(), 1).toISOString().split('T')[0]),
      ]);

      const availableCount = equipmentData.data?.filter(e => e.status === 'available').length || 0;

      const revenue = transactionsData.data?.reduce((sum, t) => sum + Number(t.amount), 0) || 0;

      setStats({
        totalEquipment: equipmentData.count || 0,
        availableEquipment: availableCount,
        upcomingEvents: eventsData.count || 0,
        pendingQuotes: quotesData.count || 0,
        monthlyRevenue: revenue,
      });
    } catch (error) {
      console.error('Error loading stats:', error);
    } finally {
      setLoading(false);
    }
  }

  const statCards = [
    {
      title: 'Equipamentos',
      value: stats.totalEquipment,
      subtitle: `${stats.availableEquipment} disponíveis`,
      icon: <Box className="w-6 h-6" />,
      color: 'bg-blue-500',
    },
    {
      title: 'Eventos Próximos',
      value: stats.upcomingEvents,
      subtitle: 'Confirmados',
      icon: <Calendar className="w-6 h-6" />,
      color: 'bg-green-500',
    },
    {
      title: 'Orçamentos Pendentes',
      value: stats.pendingQuotes,
      subtitle: 'Aguardando aprovação',
      icon: <FileText className="w-6 h-6" />,
      color: 'bg-yellow-500',
    },
    {
      title: 'Receita do Mês',
      value: new Intl.NumberFormat('pt-BR', {
        style: 'currency',
        currency: 'BRL',
      }).format(stats.monthlyRevenue),
      subtitle: 'Total recebido',
      icon: <DollarSign className="w-6 h-6" />,
      color: 'bg-emerald-500',
    },
  ];

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <div>
        <h2 className="text-2xl font-bold text-gray-900">Bem-vindo de volta!</h2>
        <p className="text-gray-600 mt-1">Aqui está um resumo do seu negócio</p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        {statCards.map((card, index) => (
          <div
            key={index}
            className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-md transition-shadow"
          >
            <div className="flex items-center justify-between mb-4">
              <div className={`${card.color} text-white p-3 rounded-lg`}>
                {card.icon}
              </div>
            </div>
            <h3 className="text-gray-600 text-sm font-medium mb-1">{card.title}</h3>
            <p className="text-2xl font-bold text-gray-900 mb-1">{card.value}</p>
            <p className="text-sm text-gray-500">{card.subtitle}</p>
          </div>
        ))}
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <h3 className="text-lg font-bold text-gray-900 mb-4">Atividade Recente</h3>
          <div className="space-y-3">
            <div className="flex items-center space-x-3 p-3 bg-gray-50 rounded-lg">
              <AlertCircle className="w-5 h-5 text-blue-600" />
              <div>
                <p className="text-sm font-medium text-gray-900">Sistema pronto para uso</p>
                <p className="text-xs text-gray-500">Comece adicionando equipamentos e clientes</p>
              </div>
            </div>
          </div>
        </div>

        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <h3 className="text-lg font-bold text-gray-900 mb-4">Próximos Passos</h3>
          <div className="space-y-3">
            <div className="flex items-center space-x-3 p-3 bg-blue-50 rounded-lg">
              <Box className="w-5 h-5 text-blue-600" />
              <div>
                <p className="text-sm font-medium text-gray-900">Cadastre seus equipamentos</p>
                <p className="text-xs text-gray-500">Adicione seu inventário de som e iluminação</p>
              </div>
            </div>
            <div className="flex items-center space-x-3 p-3 bg-green-50 rounded-lg">
              <Calendar className="w-5 h-5 text-green-600" />
              <div>
                <p className="text-sm font-medium text-gray-900">Crie seu primeiro evento</p>
                <p className="text-xs text-gray-500">Gerencie reservas e agende montagens</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
