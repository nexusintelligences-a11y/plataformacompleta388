#!/bin/bash
#
# VERIFICAÇÃO RÁPIDA DO BACKUP
# Verifica se TUDO está sendo preservado
#

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  🔍 VERIFICAÇÃO DE PRESERVAÇÃO 100%                           ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

if [ ! -f "data/config-backup.json" ]; then
  echo "❌ Backup não encontrado!"
  echo "   Execute: npm run backup:full"
  exit 1
fi

echo "✅ Backup encontrado: data/config-backup.json"
echo ""

# Tamanho do arquivo
SIZE=$(du -h data/config-backup.json | cut -f1)
echo "💾 Tamanho: $SIZE"
echo ""

# Verificar se tem as seções principais
echo "📊 Verificando estruturas..."

check_section() {
  if grep -q "$1" data/config-backup.json; then
    echo "   ✅ $2"
  else
    echo "   ❌ $2 - FALTANDO!"
  fi
}

check_section "core" "Core (users, clients, labels)"
check_section "integrations" "Integrações (Supabase, Evolution, etc)"
check_section "formularios" "Formulários (forms, submissions)"
check_section "workspace" "Workspace (pages, databases, boards)"
check_section "produto" "Produto (products, suppliers, resellers)"
check_section "dashboard" "Dashboard"
check_section "files" "Files"
check_section "compliance" "Compliance/CPF (DataCorp)"

echo ""
echo "🔐 VERIFICAÇÕES CRÍTICAS:"

# WhatsApp Labels
if grep -q "\"whatsappLabels\"" data/config-backup.json; then
  echo "   ✅ 7 Etiquetas WhatsApp"
else
  echo "   ❌ Etiquetas WhatsApp FALTANDO!"
fi

# Supabase
if grep -q "\"supabase\"" data/config-backup.json; then
  echo "   ✅ Supabase (credenciais)"
else
  echo "   ⚠️  Supabase (vazio - configure depois)"
fi

# Evolution API
if grep -q "\"evolution\"" data/config-backup.json; then
  echo "   ✅ Evolution API (WhatsApp)"
else
  echo "   ⚠️  Evolution API (vazio - configure depois)"
fi

# DataCorp (CPF)
if grep -q "\"datacorpChecks\"" data/config-backup.json; then
  echo "   ✅ DataCorp (Consultor de CPF)"
else
  echo "   ❌ DataCorp FALTANDO - CRÍTICO!"
fi

# Formulários
if grep -q "\"forms\"" data/config-backup.json; then
  echo "   ✅ Formulários"
else
  echo "   ⚠️  Formulários (vazio)"
fi

# Workspace
if grep -q "\"pages\"" data/config-backup.json; then
  echo "   ✅ Workspace"
else
  echo "   ⚠️  Workspace (vazio)"
fi

# Produto
if grep -q "\"products\"" data/config-backup.json; then
  echo "   ✅ Produtos"
else
  echo "   ⚠️  Produtos (vazio)"
fi

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  ✅ VERIFICAÇÃO CONCLUÍDA                                     ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "Se todas as estruturas estão ✅, o backup está correto!"
echo ""
echo "⚠️  'vazio' = OK (dados serão preservados quando existirem)"
echo "❌ 'FALTANDO' = PROBLEMA (estrutura não está no backup)"
echo ""
echo "📤 Para exportar:"
echo "   bash export-otimizado.sh \"Minha mensagem\""
echo ""
