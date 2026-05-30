# Fish Functions

Coleção de functions para o shell `fish`.

## Functions

### `gerar_cpf`

Gera um CPF válido.

Uso:

```fish
gerar_cpf
gerar_cpf --raw
```

Opções:

- `--raw`: imprime só os 11 dígitos, sem máscara

Exemplo de resultado:

```text
123.456.789-09
```

### `gerar_cnpj`

Gera um CNPJ válido.

Uso:

```fish
gerar_cnpj
gerar_cnpj --raw
```

Opções:

- `--raw`: imprime só os 14 dígitos, sem máscara

Exemplo de resultado:

```text
12.345.678/0001-95
```

### `gerar_qrcode`

Gera um QR Code no terminal a partir de um texto.

Uso:

```fish
gerar_qrcode "texto aqui"
```

Exemplo de resultado:

```text
https://github.com/dtrajano/my-fish-functions
```

Dependências:

- `qrencode`
- `brew` para instalação automática, se necessário

No primeiro uso, se a dependência externa não estiver instalada, a function tenta instalar o pacote automaticamente com `brew`. Para isso, `brew` precisa estar disponível no sistema.

Comportamento:

- se `qrencode` não estiver instalado, a function pergunta se você quer instalar
- se você recusar, ela informa que não dá para usar sem essa dependência

### `reduzir_video`

Reduz o tamanho de um vídeo usando `ffmpeg`.

Uso:

```fish
reduzir_video video.mp4
reduzir_video video.mp4 --output video-menor.mp4
reduzir_video video.mp4 --quality 23
```

Opções:

- `--output`: define o arquivo de saída
- `--quality`: define o CRF usado pelo `libx264` - menor valor significa melhor qualidade

Exemplo de resultado:

```text
video-reduced.mp4
```

Dependências:

- `ffmpeg`
- `brew` para instalação automática, se necessário

No primeiro uso, se a dependência externa não estiver instalada, a function tenta instalar o pacote automaticamente com `brew`. Para isso, `brew` precisa estar disponível no sistema.

Comportamento:

- se `ffmpeg` não estiver instalado, a function pergunta se você quer instalar
- se você recusar, ela informa que não dá para usar sem essa dependência

### `buscar_cep`

Busca endereço a partir de um CEP.

Uso:

```fish
buscar_cep 01310930
buscar_cep 01310-930
```

Exemplo de resultado:

```text
Avenida Paulista - Bela Vista - São Paulo/SP
complemento: 2100
```

Dependências:

- `curl`
- `python3`

Comportamento:

- aceita CEP com ou sem máscara
- consulta a API pública do ViaCEP
- retorna logradouro, bairro, cidade, UF e complemento quando disponível

### `abrir_mr`

Abre a página para criar um merge request no GitLab ou pull request no GitHub.

Uso:

```fish
abrir_mr
```

Exemplo de resultado:

- abre a página de criação de PR no GitHub ou MR no GitLab no navegador padrão

Comportamento:

- detecta o remote `origin`
- identifica a branch atual
- abre a tela de criação no navegador
- usa `open` no macOS ou `xdg-open` em outros sistemas quando disponível

## Ajuda rápida

Cada function aceita `--help`.

Exemplos:

```fish
gerar_cpf --help
gerar_cnpj --help
gerar_qrcode --help
reduzir_video --help
buscar_cep --help
abrir_mr --help
```
