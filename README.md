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

### `gerar_cnpj`

Gera um CNPJ válido.

Uso:

```fish
gerar_cnpj
gerar_cnpj --raw
```

Opções:

- `--raw`: imprime só os 14 dígitos, sem máscara

### `gerar_qrcode`

Gera um QR Code no terminal a partir de um texto.

Uso:

```fish
gerar_qrcode "texto aqui"
```

Dependências:

- `qrencode`
- `brew` para instalação automática, se necessário

Requer `brew` instalado para conseguir instalar `qrencode` automaticamente caso ele não exista.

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

Dependências:

- `ffmpeg`
- `brew` para instalação automática, se necessário

Requer `brew` instalado para conseguir instalar `ffmpeg` automaticamente caso ele não exista.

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

Dependências:

- `curl`
- `python3`

Comportamento:

- aceita CEP com ou sem máscara
- consulta a API pública do ViaCEP
- retorna logradouro, bairro, cidade, UF e complemento quando disponível

## Ajuda rápida

Cada function aceita `--help`.

Exemplos:

```fish
gerar_cpf --help
gerar_cnpj --help
gerar_qrcode --help
reduzir_video --help
buscar_cep --help
```
