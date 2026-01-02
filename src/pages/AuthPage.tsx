import { useState } from 'react';
import { LoginForm } from '../components/auth/LoginForm';
import { RegisterForm } from '../components/auth/RegisterForm';

export function AuthPage() {
  const [mode, setMode] = useState<'login' | 'register'>('login');

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 via-white to-blue-50 flex items-center justify-center p-4">
      {mode === 'login' ? (
        <LoginForm onToggleMode={() => setMode('register')} />
      ) : (
        <RegisterForm onToggleMode={() => setMode('login')} />
      )}
    </div>
  );
}
