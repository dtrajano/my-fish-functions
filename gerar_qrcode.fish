function gerar_qrcode --description 'Gera um QR Code no terminal usando qrencode'
    argparse 'h/help' -- $argv
    or return 1

    if set -q _flag_help
        echo 'uso: gerar_qrcode "texto"'
        echo 'gera um QR Code no terminal usando qrencode.'
        echo 'no primeiro uso, se qrencode não estiver instalado, a função tenta instalar via brew.'
        return 0
    end

    if test (count $argv) -eq 0
        echo 'uso: gerar_qrcode "texto"'
        echo 'gera um QR Code no terminal usando qrencode.'
        return 1
    end

    if not command -sq qrencode
        echo 'dependência ausente: qrencode'
        read -l -P 'instalar com brew agora? [y/N] ' reply
        switch (string lower -- $reply)
            case y yes
                if not command -sq brew
                    echo 'brew não encontrado'
                    return 1
                end

                brew install qrencode
                or return 1
            case '*'
                echo 'não dá para usar sem a dependência qrencode'
                return 1
        end
    end

    set -l text (string join ' ' $argv)
    qrencode -t ANSIUTF8 -- "$text"
end
