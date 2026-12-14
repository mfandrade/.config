# ==============================================================================
# NAVEGAÇÃO & DIRETÓRIOS
# ==============================================================================
abbr -a -- - 'cd -'
abbr -a .. 'cd ..'
abbr -a ... 'cd ../..'
abbr -a .... 'cd ../../..'
abbr -a ..... 'cd ../../../..'
abbr -a ...... 'cd ../../../../..'
abbr -a 1.. 'cd ..'
abbr -a 2.. 'cd ../..'
abbr -a 3.. 'cd ../../..'
abbr -a 4.. 'cd ../../../..'
abbr -a 5.. 'cd ../../../../..'
abbr -a 6.. 'cd ../../../../../..'

abbr -a md 'mkdir -pv'
abbr -a rd 'rmdir'

# Zoxide (mantém 'cd' nativo intacto para evitar surpresas)
abbr -a c 'z'
abbr -a vf 'z' # similar position than cd
abbr -a ci 'zi'

# ==============================================================================
# UTILITÁRIOS DO DIA A DIA (Modern Unix)
# ==============================================================================
abbr -a v 'nvim'
abbr -a lg 'lazygit'
abbr -a ffp 'firefoxpwa'
abbr -a ged 'gnome-text-editor'

# Listagem (eza) — padrão community fish-eza
abbr -a ls 'eza --group-directories-first'
abbr -a l 'eza -lh --group-directories-first --git'
abbr -a ll 'eza -lh --group-directories-first --git'
abbr -a la 'eza -lah --group-directories-first --git'
abbr -a l1 'eza -1 --group-directories-first'

# Árvore (eza) — índices alinhados com o parâmetro -L
abbr -a tree 'eza --tree --level=2 --git-ignore'
abbr -a t 'eza -T --git-ignore'
abbr -a t1 'eza -T -L 1 --git-ignore'
abbr -a t2 'eza -T -L 2 --git-ignore'
abbr -a t3 'eza -T -L 3 --git-ignore'
abbr -a t4 'eza -T -L 4 --git-ignore'
abbr -a t5 'eza -T -L 5 --git-ignore'

# Leitura & Busca (bat, fd, rg)
abbr -a txt 'cat'
abbr -a plain 'cat -v'
abbr -a cat 'bat -p'
abbr -a catn 'bat -n'
abbr -a fd 'fd -HI'
abbr -a rg 'rg -.'

# ==============================================================================
# GIT (Padrão Oh My Zsh / plugin git para Fish)
# ==============================================================================
abbr -a g 'git'
abbr -a 'g?' 'git help'

# Status, Diff & Log
abbr -a gst 'git status -s'
abbr -a gsti 'git status --ignored=matching'
abbr -a gd 'git diff'
abbr -a gds 'git diff --staged'
abbr -a glg 'git log --graph ---oneline -decorate -20'
abbr -a glga 'git log --graph ---oneline -decorate --all -20'

# Add & Commit
abbr -a ga 'git add'
abbr -a gaa 'git add --all'
abbr -a gap 'git add --patch'
abbr -a gc 'git commit -v'
abbr -a gcm 'git commit -m'
abbr -a gcam 'git commit -am'
abbr -a gca! 'git commit -v --amend'
abbr -a gcane! 'git commit -v --amend --no-edit'
abbr -a gcara! 'git commit -v --amend --reset-author'

# Branch, Checkout & Switch
abbr -a gbr 'git branch'
abbr -a gbra 'git branch -a'
abbr -a gbrd 'git branch -d'
abbr -a gbrD 'git branch -D'
abbr -a gbrm 'git branch -m'
abbr -a gco 'git checkout'
abbr -a gcof 'git checkout -f'
abbr -a gcomain 'git switch main'
abbr -a gcodevel 'git switch devel'
abbr -a gcob 'git checkout -b'
abbr -a gsw 'git switch'
abbr -a gswc 'git switch -c'

# Fetch, Pull, Push & Remote
abbr -a gfe 'git fetch --all --prune'
abbr -a gp 'git pull --rebase'
abbr -a gP 'git push'
abbr -a gPf 'git push --force-with-lease'
abbr -a gPu 'git push --set-upstream origin (git branch --show-current)'
abbr -a gre 'git remote --verbose'
abbr -a grea 'git remote add'
abbr -a grer 'git remote rm'

# Rebase, Merge, Stash & Reset
abbr -a gme 'git merge'
abbr -a grb 'git rebase'
abbr -a grbi 'git rebase --interactive'
abbr -a grbc 'git rebase --continue'
abbr -a grba 'git rebase --abort'
abbr -a gxP 'git stash push'
abbr -a gxPu 'git stash push --untracked'
abbr -a gxp 'git stash pop'
abbr -a gxl 'git stash list'
abbr -a gxd 'git stash drop'
abbr -a gxc 'git stash clear'
abbr -a grh 'git reset HEAD'
abbr -a grhh 'git reset --hard HEAD'

# ==============================================================================
# DOCKER & DOCKER COMPOSE (Padrão iniciais por recurso)
# ==============================================================================
abbr -a d 'docker'
abbr -a dps 'docker ps'
abbr -a dpsa 'docker ps -a'
abbr -a di 'docker images'
abbr -a dex 'docker exec -it'
abbr -a dl 'docker logs -f'
abbr -a drm 'docker rm'
abbr -a drmi 'docker rmi'
abbr -a dprune 'docker system prune -af'

# Volumes & Networks
abbr -a dvl 'docker volume ls'
abbr -a dvc 'docker volume create'
abbr -a dvrm 'docker volume rm'
abbr -a dnl 'docker network ls'
abbr -a dnc 'docker network create'
abbr -a dnrm 'docker network rm'

# Docker Compose (v2)
abbr -a dc 'docker compose'
abbr -a dcu 'docker compose up --detach'
abbr -a dcub 'docker compose up --detach --build'
abbr -a dcd 'docker compose down'
abbr -a dcdv 'docker compose down -v'
abbr -a dcl 'docker compose logs -f'
abbr -a dcps 'docker compose ps'
abbr -a dcex 'docker compose exec'

# ==============================================================================
# TERRAFORM & KUBERNETES (Complemento DevOps)
# ==============================================================================
abbr -a tf 'terraform'
abbr -a tfi 'terraform init'
abbr -a tfp 'terraform plan'
abbr -a tfa 'terraform apply'
abbr -a tfaa 'terraform apply -auto-approve'
abbr -a tfd 'terraform destroy'
abbr -a tff 'terraform fmt -recursive'
abbr -a tfv 'terraform validate'

abbr -a k 'kubectl'
abbr -a kgp 'kubectl get pods'
abbr -a kgs 'kubectl get svc'
abbr -a kgn 'kubectl get nodes'
abbr -a kd 'kubectl describe'
abbr -a kl 'kubectl logs -f'
abbr -a kex 'kubectl exec -it'

# ==============================================================================
# ASDF
# ==============================================================================
abbr -a asdfpl 'asdf plugin list'
abbr -a asdfpla 'asdf plugin list all'
abbr -a asdfplag 'asdf plugin list all | grep'
abbr -a asdfpa 'asdf plugin add'
abbr -a asdfpr 'asdf plugin remove'
abbr -a asdfi 'asdf install'
abbr -a asdfl 'asdf list'
abbr -a asdfla 'asdf list all'
abbr -a asdflag 'asdf list all | grep'
abbr -a asdfu 'asdf uninstall'
abbr -a asdfset 'asdf set --home'

# ==============================================================================
# NODE / NPM
# ==============================================================================
abbr -a ni 'npm install'
abbr -a nid 'npm install -D'
abbr -a ns 'npm start'
abbr -a nt 'npm test'
abbr -a nr 'npm run'
abbr -a nrs 'npm run start'
abbr -a nrt 'npm run test'
abbr -a nrb 'npm run build'
abbr -a nrd 'npm run dev'
abbr -a naf 'npm audit fix'

# ==============================================================================
# APT (Ubuntu / Debian)
# ==============================================================================
abbr -a sag 'sudo apt'
abbr -a sagu 'sudo apt update'
abbr -a sagug 'sudo apt update && sudo apt upgrade'
abbr -a sagi 'sudo apt update && sudo apt install'
abbr -a sagr 'sudo apt autoremove --purge'
abbr -a sagp 'sudo apt purge --autoremove'
abbr -a sags 'apt search'
abbr -a safs 'apt-file search'

