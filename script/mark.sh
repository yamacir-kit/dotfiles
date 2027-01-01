#!/bin/sh

mark()
(
  dir=$HOME/.marks

  case "$#:${1-}" in
    0:)
      for key in a b c d e f g h i j k l m n o p q r s t u v w x y z 0 1 2 3 4 5 6 7 8 9
      do
        test -f "$dir/$key" || continue
        IFS= read -r dest < "$dir/$key" || continue
        printf '%s\t%s\n' "$key" "$dest"
      done
      ;;

    1:[a-z0-9])
      umask 077
      mkdir -p "$dir" || exit 1
      printf '%s\n' "$PWD" > "$dir/$1" || exit 1
      printf "marked %s as '%s'\n" "$PWD" "$1"
      ;;

    *)
      printf 'usage: mark [a-z0-9]\n' >&2
      exit 2
      ;;
  esac
)

alias cda='cd "$(cat ~/.marks/a)"'
alias cdb='cd "$(cat ~/.marks/b)"'
alias cdc='cd "$(cat ~/.marks/c)"'
alias cdd='cd "$(cat ~/.marks/d)"'
alias cde='cd "$(cat ~/.marks/e)"'
alias cdf='cd "$(cat ~/.marks/f)"'
alias cdg='cd "$(cat ~/.marks/g)"'
alias cdh='cd "$(cat ~/.marks/h)"'
alias cdi='cd "$(cat ~/.marks/i)"'
alias cdj='cd "$(cat ~/.marks/j)"'
alias cdk='cd "$(cat ~/.marks/k)"'
alias cdl='cd "$(cat ~/.marks/l)"'
alias cdm='cd "$(cat ~/.marks/m)"'
alias cdn='cd "$(cat ~/.marks/n)"'
alias cdo='cd "$(cat ~/.marks/o)"'
alias cdp='cd "$(cat ~/.marks/p)"'
alias cdq='cd "$(cat ~/.marks/q)"'
alias cdr='cd "$(cat ~/.marks/r)"'
alias cds='cd "$(cat ~/.marks/s)"'
alias cdt='cd "$(cat ~/.marks/t)"'
alias cdu='cd "$(cat ~/.marks/u)"'
alias cdv='cd "$(cat ~/.marks/v)"'
alias cdw='cd "$(cat ~/.marks/w)"'
alias cdx='cd "$(cat ~/.marks/x)"'
alias cdy='cd "$(cat ~/.marks/y)"'
alias cdz='cd "$(cat ~/.marks/z)"'
alias cd0='cd "$(cat ~/.marks/0)"'
alias cd1='cd "$(cat ~/.marks/1)"'
alias cd2='cd "$(cat ~/.marks/2)"'
alias cd3='cd "$(cat ~/.marks/3)"'
alias cd4='cd "$(cat ~/.marks/4)"'
alias cd5='cd "$(cat ~/.marks/5)"'
alias cd6='cd "$(cat ~/.marks/6)"'
alias cd7='cd "$(cat ~/.marks/7)"'
alias cd8='cd "$(cat ~/.marks/8)"'
alias cd9='cd "$(cat ~/.marks/9)"'
