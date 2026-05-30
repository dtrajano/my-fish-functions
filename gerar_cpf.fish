function gerar_cpf --description 'Gera um CPF válido'
    argparse 'h/help' 'r/raw' -- $argv
    or return 1

    if set -q _flag_help
        echo 'uso: gerar_cpf [--raw]'
        echo 'gera um CPF válido.'
        echo '  --raw  imprime só os 11 dígitos, sem máscara'
        return 0
    end

    set -l raw 0

    if set -q _flag_raw
        set raw 1
    end

    set -l base_digits
    for i in (seq 9)
        set -a base_digits (random 0 9)
    end

    set -l sum1 0
    for i in (seq 9)
        set -l digit $base_digits[$i]
        set sum1 (math "$sum1 + $digit * (11 - $i)")
    end
    set -l digit1 (math "11 - ($sum1 % 11)")
    if test $digit1 -ge 10
        set digit1 0
    end

    set -l sum2 0
    for i in (seq 9)
        set -l digit $base_digits[$i]
        set sum2 (math "$sum2 + $digit * (12 - $i)")
    end
    set sum2 (math "$sum2 + $digit1 * 2")
    set -l digit2 (math "11 - ($sum2 % 11)")
    if test $digit2 -ge 10
        set digit2 0
    end

    set -l cpf_digits $base_digits $digit1 $digit2
    set -l cpf (string join '' $cpf_digits)
    if test $raw -eq 1
        echo $cpf
        return 0
    end

    echo (string sub -s 1 -l 3 $cpf).(string sub -s 4 -l 3 $cpf).(string sub -s 7 -l 3 $cpf)-(string sub -s 10 -l 2 $cpf)
end
