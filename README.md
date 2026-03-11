# BAX Claude Plugin

Plugin de [Claude Code](https://claude.ai/claude-code) para el workflow estándar de desarrollo BAX.

## Qué hace

El comando `/bax` gestiona el ciclo completo de desarrollo:

```
/bax [BAX-123]
      │
      ▼
[FASE 1] Asociar issue ──► Assignee ──► In Progress ──► Setup de rama
      │
      │   (dev codea)
      │
      ▼
[FASE 2] Commits ──► PR ──► Linear (Ready for QA) ──► Resumen ✅
```

## Requisitos

- [Claude Code](https://claude.ai/claude-code) instalado
- MCP de Linear configurado (`mcp__claude_ai_Linear__*`)
- `gh` CLI autenticado en `bax-exchange`
- `git` configurado en el repo correspondiente

## Instalación

```bash
# 1. Clonar este repo
git clone https://github.com/bax-exchange/bax-claude-plugin.git ~/bax-claude-plugin

# 2. Registrar el marketplace local
claude plugin marketplace add bax-local ~/bax-claude-plugin

# 3. Instalar el plugin
claude plugin install bax@bax-local
```

## Uso

```bash
/bax            # Flujo interactivo — pregunta por el issue al inicio
/bax BAX-123   # Inicia directamente con el issue BAX-123
```

## Flujo detallado

### FASE 1 — Antes de codear

1. **Asociar issue de Linear** — Busca y muestra el issue, valida formato `BAX-XXX`
2. **Assignee** — Verifica quién está asignado y ofrece autoasignarse
3. **In Progress** — Pregunta si mover el issue a In Progress
4. **Setup de rama** — Diagnostica el estado del repo y crea la rama desde `development`

### FASE 2 — Después de codear

3. **Commits** — Guía con Conventional Commits según el label del issue
4. **Pull Request** — Crea el PR contra `development` con el formato correcto
5. **Actualizar Linear** — Appendea solución + test cases al issue y lo mueve a Ready for QA
6. **Resumen final** — Muestra rama, URL del PR y link al issue

## Convenciones

**Nombre de rama:**
```
username/bax-267-descripcion-corta
```

**Commit:**
```
fix(BAX-267): descripción breve en minúscula
feat(BAX-301): descripción breve en minúscula
```

**Labels → tipo de commit:**

| Label Linear | Tipo |
|---|---|
| Bug | `fix` |
| Feature | `feat` |
| Improvement | `refactor` o `feat` |

## Actualizaciones

Para recibir updates del skill:

```bash
cd ~/bax-claude-plugin
git pull
```
