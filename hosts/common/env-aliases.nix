{ ... }:

{
  environment.shellAliases = {
    ls = "eza --classify=auto";
    exa = "eza --classify=auto";
    grep = "grep --colour=auto";
    egrep = "egrep --colour=auto";
    fgrep = "fgrep --colour=auto";
    cp = "cp -i";
    less = "less -x4 -R";
    more = "less -x4 -R";
    ll = "eza --long --git --header --links --group --classify=auto";
    exal = "eza --long --git --header --links --group --classify=auto";
    la = "eza --all --classify=auto";
    exaa = "eza --all --classify=auto";
    exala = "eza --all --long --git --header --links --group --classify=auto";
    kitten = "kitty +kitten";
    diff = "colordiff -u";
    colordiff = "colordiff -u";
  };
}
