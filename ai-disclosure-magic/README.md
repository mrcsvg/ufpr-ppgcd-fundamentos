# ai-disclosure-magic

Magics para Jupyter/IPython que sinalizam o uso de IA em um notebook:

- `%%ai_generated`: sinaliza, na saída da célula, que o código foi gerado com
  auxílio de IA e registra o prompt usado. O código é executado normalmente
  em seguida.
- `%ai_disclosure_summary`: lê as marcações do notebook e exibe um resumo do
  uso de IA em texto e código.

## Instalação

```bash
pip install ai-disclosure-magic
```

## Código: `%%ai_generated`

Carregue a extensão uma vez no notebook:

```python
%load_ext ai_disclosure_magic
```

Prompt curto, na própria linha da magic (`ferramenta | prompt`):

```python
%%ai_generated Claude Code | gere um histograma da coluna idade
df["idade"].hist()
```

Prompt longo, em um bloco de comentários no início da célula:

```python
%%ai_generated Claude Code
# prompt: gere um histograma da coluna idade
# com 20 bins e título em português
df["idade"].hist(bins=20)
```

A saída da célula passa a exibir:

> 🤖 **Gerado por IA** Claude Code
>
> **Prompt:**
>
> > gere um histograma da coluna idade
> > com 20 bins e título em português

Se nenhum prompt for informado, a célula exibe o aviso
"⚠️ *Prompt não informado.*".

## Texto: tags de célula

Células Markdown não passam pelo kernel, então são marcadas com tags de
célula:

| Tag | Significado |
|---|---|
| `ai-generated` | redigido pela IA e revisado pelo autor |
| `ai-assisted` | redigido pelo autor e revisado com auxílio de IA |
| `ai-tool:<ferramenta>` | opcional, registra a ferramenta (ex.: `ai-tool:Claude Opus 5.5`) |

Tags não aparecem no notebook renderizado. Para torná-las visíveis, salve o
notebook e execute em uma célula de código:

```python
%ai_disclosure_summary
```

A saída lista as células de texto marcadas (marcação, ferramenta e trecho
inicial), conta as células `%%ai_generated` e avisa sobre tags `ai-*` não
reconhecidas. O notebook em execução é localizado automaticamente no VS Code
e no Jupyter; em outros ambientes, informe o caminho:

```python
%ai_disclosure_summary caminho/do/notebook.ipynb
```

O resumo é lido do arquivo salvo: tags adicionadas depois do último
salvamento não entram.

## Licença

MIT
