# Antigravity Agent Rules & Custom Skills Template

Este repositório serve como um template portátil para injetar o **"Framework de Pensamento"**, diretrizes de design de alta performance e habilidades customizadas (como o `ui-ux-pro-max`) em qualquer projeto desenvolvido por agentes de IA (como o Antigravity, Claude ou Cursor).

---

## 📦 Estrutura do Repositório

*   **`AGENTS.md`**: Regras globais que o agente lê ao inicializar. Define o workflow de desenvolvimento e regras estéticas premium.
*   **`.agent/skills/ui-ux-pro-max/`**: Habilidade de design customizada contendo datasets de cores, fontes, melhores práticas de UX, e scripts de busca.
*   **`setup.ps1`**: Script PowerShell para instalar facilmente este template em qualquer projeto local.
*   **`.gitignore`**: Configurado para evitar o commit de caches desnecessários do Python e arquivos temporários de execução do agente.

---

## 🚀 Como Usar em Outros Projetos

### Opção 1: Usando o Script Automatizado (Recomendado)

1. Abra o terminal (PowerShell) na pasta deste repositório template.
2. Execute o comando passando o caminho do seu projeto de destino:
   ```powershell
   ./setup.ps1 -TargetDir "C:\Caminho\Para\Seu\Outro\Projeto"
   ```

### Opção 2: Cópia Manual

1. Copie o arquivo `AGENTS.md` para a raiz do seu projeto de destino.
2. Copie a pasta `.agent` inteira para a raiz do seu projeto de destino.

---

## 🌐 Como Subir para o GitHub

Para publicar este repositório no seu GitHub pessoal para uso futuro ou compartilhamento, siga os passos abaixo:

1. Abra o terminal (Git Bash ou PowerShell) na pasta deste repositório (`C:\Users\Pichau\OneDrive\Documentos\Antigravity\antigravity-agent-template`).
2. Inicialize o repositório git local:
   ```bash
   git init
   ```
3. Adicione todos os arquivos do repositório:
   ```bash
   git add .
   ```
4. Faça o commit inicial:
   ```bash
   git commit -m "feat: commit inicial do template de regras e custom skills do agente"
   ```
5. Crie um repositório vazio no seu GitHub (ex: `antigravity-agent-template`).
6. Vincule o repositório remoto (substitua pelo link do seu repositório criado):
   ```bash
   git remote add origin https://github.com/SEU_USUARIO/antigravity-agent-template.git
   ```
7. Defina a branch principal como `main` e faça o push:
   ```bash
   git branch -M main
   git push -u origin main
   ```

---

## 🎨 Como Usar a Skill `ui-ux-pro-max` no Novo Projeto

Quando o agente iniciar o desenvolvimento no novo projeto, ele lerá a pasta `.agent` e terá acesso a todos os comandos do `ui-ux-pro-max`. Você ou o agente podem rodar o script no terminal do projeto para criar o design system:

```bash
python3 .agent/skills/ui-ux-pro-max/scripts/search.py "fintech dashboard clean darkmode" --design-system --persist -p "NomeDoProjeto"
```

Isso criará uma pasta `design-system/` com arquivos de referência estruturados que guiarão o agente em toda a interface do seu novo projeto!
