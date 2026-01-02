import { Calendar as CalendarIcon } from 'lucide-react';

export function CalendarPage() {
  return (
    <div className="flex flex-col items-center justify-center h-96">
      <CalendarIcon className="w-16 h-16 text-gray-300 mb-4" />
      <h2 className="text-2xl font-bold text-gray-900 mb-2">Agenda de Eventos</h2>
      <p className="text-gray-600">Em breve: calendário visual com reservas e conflitos</p>
    </div>
  );
}
