import { FileText } from 'lucide-react';

export function QuotesPage() {
  return (
    <div className="flex flex-col items-center justify-center h-96">
      <FileText className="w-16 h-16 text-gray-300 mb-4" />
      <h2 className="text-2xl font-bold text-gray-900 mb-2">Orçamentos</h2>
      <p className="text-gray-600">Em breve: geração e gerenciamento de orçamentos</p>
    </div>
  );
}
