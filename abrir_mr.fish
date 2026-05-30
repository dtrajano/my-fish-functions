function abrir_mr --description 'Abre a página para criar um MR no GitLab ou PR no GitHub'
    argparse 'h/help' -- $argv
    or return 1

    if set -q _flag_help
        echo 'uso: abrir_mr'
        echo 'abre a página para criar um merge request no GitLab ou pull request no GitHub.'
        echo 'funciona com repositórios GitHub e GitLab.'
        return 0
    end

    if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
        echo 'não está dentro de um repositório git'
        return 1
    end

    set -l remote (git remote get-url origin 2>/dev/null)
    if test -z "$remote"
        echo 'não foi possível identificar o remote origin'
        return 1
    end

    set -l branch (git branch --show-current)
    if test -z "$branch"
        echo 'não foi possível identificar a branch atual'
        return 1
    end

    set -l target_branch
    set -l origin_head (git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null)
    if test -n "$origin_head"
        set target_branch (string replace -r '^origin/' '' -- $origin_head)
    end

    set -l url
    set -l host
    set -l repo

    if string match -rq 'github' -- $remote
        set host (string replace -r '^git@|:.*$|https?://' '' -- $remote)
        set host (string split -m 1 '/' -- $host)[1]
        set repo (string replace -r '^git@[^:]+:|^https?://[^/]+/' '' -- $remote)
        set repo (string replace -r '\.git$' '' -- $repo)
        set url "https://$host/$repo/compare/$branch?expand=1"
    else if string match -rq 'gitlab' -- $remote
        set host (string replace -r '^git@|:.*$|https?://' '' -- $remote)
        set host (string split -m 1 '/' -- $host)[1]
        set repo (string replace -r '^git@[^:]+:|^https?://[^/]+/' '' -- $remote)
        set repo (string replace -r '\.git$' '' -- $repo)
        if test -n "$target_branch"
            set url "https://$host/$repo/-/merge_requests/new?merge_request[source_branch]=$branch&merge_request[target_branch]=$target_branch"
        else
            set url "https://$host/$repo/-/merge_requests/new?merge_request[source_branch]=$branch"
        end
    else
        echo 'remote não suportado'
        echo $remote
        return 1
    end

    if command -sq open
        open "$url"
    else if command -sq xdg-open
        xdg-open "$url"
    else
        echo $url
    end
end
