#!/bin/bash

cd "$(brew --repo)" || return
# echo "[0] git brew" #  git prune, called by git gc
# git pull origin master --depth 1
export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles"
export HOMEBREW_API_DOMAIN="${HOMEBREW_BOTTLE_DOMAIN}/api"

printf "[1] HOMEBREW_NO_ASK=1 brew upgrade --greedy && brew cleanup\n"
HOMEBREW_NO_ASK=1 brew upgrade --greedy && HOMEBREW_NO_AUTOREMOVE=1 brew cleanup
ret=$?
if [ ${ret} -ne 0 ]; then
    exit ${ret}
fi

printf "[2] update zinit plugins\n"
printf "  Run \"zinit self-update && zinit update --parallel 10 && zinit delete --clean\" manually\n"
printf "[3] tmux\n"
printf "  tmux update: prefix+U\n"
printf "[4] yazi.flavors\n"
printf "  cd ~/.config/yazi/flavors && git pull\n"

# cd /path/to/playground/XX-Net && git pull --rebase --stat origin master
# echo "\n[3] tnpm update"
# tnpm update
# echo "\n[3] tnpm -g outdated"
# tnpm -g outdated
# npm -g install webpack
# npm update -g npm
#
printf 'Against the unstable network disrupt by GFW:
while [ $? -ne 0 ]; do
    sleep 30
    echo "going to pull from GitHub"
    git pull -p
done
'
