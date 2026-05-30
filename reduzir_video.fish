function reduzir_video --description 'Reduz o tamanho de um vídeo usando ffmpeg'
    argparse 'h/help' 'o/output=' 'q/quality=' -- $argv
    or return 1

    if set -q _flag_help
        echo 'uso: reduzir_video <arquivo> [--output arquivo_saida] [--quality 28]'
        echo 'reduz o tamanho de um vídeo usando ffmpeg.'
        echo '  --output   define o arquivo de saída'
        echo '  --quality  define o CRF usado pelo libx264 (menor = melhor qualidade)'
        echo 'no primeiro uso, se ffmpeg não estiver instalado, a função tenta instalar via brew.'
        return 0
    end

    if test (count $argv) -eq 0
        echo 'uso: reduzir_video <arquivo> [--output arquivo_saida] [--quality 28]'
        echo 'reduz o tamanho de um vídeo usando ffmpeg.'
        return 1
    end

    if not command -sq ffmpeg
        echo 'dependência ausente: ffmpeg'
        read -l -P 'instalar com brew agora? [y/N] ' reply
        switch (string lower -- $reply)
            case y yes
                if not command -sq brew
                    echo 'brew não encontrado'
                    return 1
                end

                brew install ffmpeg
                or return 1
            case '*'
                echo 'não dá para usar sem a dependência ffmpeg'
                return 1
        end
    end

    set -l input $argv[1]
    set -l output
    set -l quality 28

    if set -q _flag_output
        set output $_flag_output
    end

    if set -q _flag_quality
        set quality $_flag_quality
    end

    if test -z "$output"
        set -l base (path change-extension '' -- $input)
        set output "$base-reduced.mp4"
    end

    ffmpeg -i "$input" -vcodec libx264 -crf "$quality" -preset medium -acodec aac "$output"
end
