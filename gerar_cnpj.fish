function gerar_cnpj --description 'Gera um CNPJ válido'
    argparse 'h/help' 'r/raw' -- $argv
    or return 1

    if set -q _flag_help
        echo 'uso: gerar_cnpj [--raw]'
        echo 'gera um CNPJ válido.'
        echo '  --raw  imprime só os 14 dígitos, sem máscara'
        return 0
    end

    set -l raw 0

    if set -q _flag_raw
        set raw 1
    end

    set -l base_digits
    for i in (seq 12)
        set -a base_digits (random 0 9)
    end

    set -l weights1 5 4 3 2 9 8 7 6 5 4 3 2
    set -l weights2 6 5 4 3 2 9 8 7 6 5 4 3 2

    set -l sum1 0
    for i in (seq 12)
        set -l digit $base_digits[$i]
        set -l weight $weights1[$i]
        set sum1 (math "$sum1 + $digit * $weight")
    end
    set -l digit1 (math "11 - ($sum1 % 11)")
    if test $digit1 -ge 10
        set digit1 0
    end

    set -l sum2 0
    for i in (seq 12)
        set -l digit $base_digits[$i]
        set -l weight $weights2[$i]
        set sum2 (math "$sum2 + $digit * $weight")
    end
    set sum2 (math "$sum2 + $digit1 * 2")
    set -l digit2 (math "11 - ($sum2 % 11)")
    if test $digit2 -ge 10
        set digit2 0
    end

    set -l cnpj_digits $base_digits $digit1 $digit2
    set -l cnpj (string join '' $cnpj_digits)
    if test $raw -eq 1
        echo $cnpj
        return 0
    end

    echo (string sub -s 1 -l 2 $cnpj).(string sub -s 3 -l 3 $cnpj).(string sub -s 6 -l 3 $cnpj)/(string sub -s 9 -l 4 $cnpj)-(string sub -s 13 -l 2 $cnpj)
end
