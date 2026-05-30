function gpsup --description 'git push --set-upstream origin <branch>'
    if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
        echo 'não está dentro de um repositório git'
        return 1
    end

    set -l branch (git branch --show-current)
    if test -z "$branch"
        echo 'não foi possível identificar a branch atual'
        return 1
    end

    git push --set-upstream origin $branch $argv
end
