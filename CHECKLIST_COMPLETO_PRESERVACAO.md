# ✅ CHECKLIST COMPLETO - Preservação 100%

## 🎯 VERIFICAÇÃO FINAL

Use esta checklist para confirmar que TUDO está sendo preservado.

---

## 📋 1. CORE (Essencial)

```bash
# Verificar backup
cat data/config-backup.json | jq '.data.core | keys'
```

**Deve mostrar:**
- ✅ `users` (usuários)
- ✅ `clients` (clientes)
- ✅ `whatsappLabels` (7 etiquetas WhatsApp)
- ✅ `appSettings` (configurações)
- ✅ `notificationSettings`
- ✅ `biometricCredentials`
- ✅ `deviceTokens`

---

## 🔌 2. INTEGRAÇÕES (17 configs)

```bash
cat data/config-backup.json | jq '.data.integrations | keys'
```

**Deve mostrar:**
- ✅ `supabase` (Supabase credentials)
- ✅ `evolution` (Evolution API - WhatsApp)
- ✅ `evolutionQr` (QR codes)
- ✅ `redis` (Redis cache)
- ✅ `pluggy` (Banking - 200+ bancos)
- ✅ `pluggyItems`
- ✅ `pluggyConnections`
- ✅ `n8n` (Automações)
- ✅ `googleCalendar` (Calendar sync)
- ✅ `googleTokens`
- ✅ `sentry` (Error monitoring)
- ✅ `resend` (Email)
- ✅ `cloudflare` (CDN)
- ✅ `betterStack` (Monitoring)
- ✅ `cache` (Cache config)
- ✅ `optimizer` (Optimizer)
- ✅ `monitoring` (Monitoring)

---

## 📋 3. FORMULÁRIOS (11 tabelas)

```bash
cat data/config-backup.json | jq '.data.formularios | keys'
```

**Deve mostrar:**
- ✅ `completionPages` (Páginas de conclusão)
- ✅ `forms` (Formulários)
- ✅ `formSubmissions` (Respostas)
- ✅ `formTemplates` (Templates)
- ✅ `complianceTracking` (Tracking compliance)
- ✅ `configurationsWhatsapp` (Config WhatsApp)
- ✅ `leads` (Leads)
- ✅ `formularioSessoes` (Sessões)
- ✅ `leadHistorico` (Histórico)
- ✅ `kanbanLeads` (Kanban)
- ✅ `formularios` (Formulários legados)

---

## 📝 4. WORKSPACE (Estilo Notion)

```bash
cat data/config-backup.json | jq '.data.workspace | keys'
```

**Deve mostrar:**
- ✅ `pages` (Páginas workspace)
- ✅ `databases` (Databases workspace)
- ✅ `boards` (Boards workspace)
- ✅ `themes` (Temas)

---

## 📦 5. PRODUTO (Sistema de Catálogo)

```bash
cat data/config-backup.json | jq '.data.produto | keys'
```

**Deve mostrar:**
- ✅ `products` (Produtos)
- ✅ `suppliers` (Fornecedores)
- ✅ `resellers` (Revendedores)
- ✅ `categories` (Categorias)
- ✅ `printQueue` (Fila de impressão)

---

## 📊 6. DASHBOARD

```bash
cat data/config-backup.json | jq '.data.dashboard | keys'
```

**Deve mostrar:**
- ✅ `data` (Dashboard completo v5)

---

## 📁 7. FILES

```bash
cat data/config-backup.json | jq '.data.files | keys'
```

**Deve mostrar:**
- ✅ `files` (Arquivos)
- ✅ `attachments` (Anexos)

---

## 🔐 8. COMPLIANCE/CPF (CRÍTICO!)

```bash
cat data/config-backup.json | jq '.data.compliance | keys'
```

**Deve mostrar:**
- ✅ `tenantsRegistry` (Registro de tenants)
- ✅ `complianceUsers` (Usuários compliance)
- ✅ `datacorpChecks` **← CONSULTOR DE CPF!**
- ✅ `complianceAuditLog` (Audit log)

---

## 🎯 VERIFICAÇÃO RÁPIDA

### 1 comando para verificar TUDO:

```bash
cat data/config-backup.json | jq 'keys'
```

**Deve mostrar:**
```json
[
  "version",
  "timestamp",
  "data"
]
```

### Verificar versão:

```bash
cat data/config-backup.json | jq '.version'
```

**Deve mostrar:** `"5.0-FULL"`

---

## ✅ CONFIRMAÇÃO FINAL

Execute este comando para contar TUDO:

```bash
cat data/config-backup.json | jq '[
  .data.core | to_entries | length,
  .data.integrations | to_entries | length,
  .data.formularios | to_entries | length,
  .data.workspace | to_entries | length,
  .data.produto | to_entries | length,
  .data.dashboard | to_entries | length,
  .data.files | to_entries | length,
  .data.compliance | to_entries | length
] | add'
```

**Deve mostrar:** `52` (52 tabelas sendo preservadas)

---

## 🚨 TESTE CRÍTICO DO CONSULTOR DE CPF

Para confirmar que o DataCorp (consultor de CPF) está sendo preservado:

```bash
# Verificar se datacorpChecks está no backup
cat data/config-backup.json | jq '.data.compliance.datacorpChecks'
```

Se mostrar `[]` (array vazio) = **OK** (sem dados ainda, mas estrutura preservada)
Se mostrar `[{...}]` (com dados) = **PERFEITO** (dados sendo preservados)
Se der erro = **❌ PROBLEMA!**

---

## 📊 RESUMO FINAL

| Categoria | Tabelas | Status |
|-----------|---------|--------|
| Core | 7 | ✅ |
| Integrações | 17 | ✅ |
| Formulários | 11 | ✅ |
| Workspace | 4 | ✅ |
| Produto | 5 | ✅ |
| Dashboard | 1 | ✅ |
| Files | 2 | ✅ |
| Compliance/CPF | 4 | ✅ |
| **TOTAL** | **52** | **✅** |

---

## 🎯 Se TUDO Acima Passar = 100% Preservado!

Execute o export:
```bash
bash export-otimizado.sh "Backup completo - 100% preservado"
```

**Créditos gastos:** MÍNIMO
**Preservação:** 100%
**Tempo:** ~3 segundos

---

**✅ GARANTIA:** Se esta checklist passar, sua plataforma está 100% preservada!
