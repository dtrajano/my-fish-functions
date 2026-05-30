function buscar_cep --description 'Busca endereço a partir de um CEP'
    argparse 'h/help' -- $argv
    or return 1

    if set -q _flag_help
        echo 'uso: buscar_cep <cep>'
        echo 'busca endereço a partir de um CEP.'
        echo 'aceita CEP com ou sem máscara.'
        return 0
    end

    if test (count $argv) -ne 1
        echo 'uso: buscar_cep <cep>'
        echo 'busca endereço a partir de um CEP.'
        return 1
    end

    if not command -sq curl
        echo 'dependência ausente: curl'
        echo 'não dá para usar sem a dependência curl'
        return 1
    end

    if not command -sq python3
        echo 'dependência ausente: python3'
        echo 'não dá para usar sem a dependência python3'
        return 1
    end

    set -l cep (string replace -ra '[^0-9]' '' -- $argv[1])
    if test (string length -- $cep) -ne 8
        echo 'cep inválido'
        echo 'uso: buscar_cep <cep>'
        return 1
    end

    set -l json (curl -fsSL "https://viacep.com.br/ws/$cep/json/")
    or begin
        echo 'falha ao consultar o CEP'
        return 1
    end

    python3 -c '
import json
import sys

data = json.loads(sys.argv[1])
if data.get("erro"):
    print("cep não encontrado")
    raise SystemExit(1)

logradouro = data.get("logradouro", "")
bairro = data.get("bairro", "")
localidade = data.get("localidade", "")
uf = data.get("uf", "")
complemento = data.get("complemento", "")

linha = f"{logradouro} - {bairro} - {localidade}/{uf}".strip(" -/")
print(linha)
if complemento:
    print(f"complemento: {complemento}")
' "$json"
end
