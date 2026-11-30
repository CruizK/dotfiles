export PATH="$HOME/.devcontainers/bin:$PATH"
export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"
export PATH="$HOME/dev/protoc/bin:$PATH"
### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/cruiz.kusman/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)

source ~/.env

# Too many files lol
ulimit -n 65536

atlas_migrate_all_envs() {
    AWS_PROFILE=rh-sandbox-sso nx run migrations-atwood-redshift:migrate:sandbox -- setup set-version $1
    AWS_PROFILE=rh-prod-infra-sso  nx run migrations-atwood-redshift:migrate:production -- setup set-version $1
    AWS_PROFILE=rh-loadtest-sso  nx run migrations-atwood-redshift:migrate:loadtest -- setup set-version $1
}

nx_cmds() {
    nx show project $1 --json | jq -r '.targets | keys[]'
}
export DOCKER_HOST="unix:///Users/cruiz.kusman/.rd/docker.sock"
# Set node to allow for 4G
export NODE_OPTIONS="--max-old-space-size=4096"
export HUSKY=0

# fnm
FNM_PATH="/opt/homebrew/opt/fnm/bin"
if [ -d "$FNM_PATH" ]; then
eval "$(fnm env --shell zsh)"
fi
