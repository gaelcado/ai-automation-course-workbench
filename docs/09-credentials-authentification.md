# 09 - Credentials et authentification

Cette fiche sert a mettre en place, utiliser, auditer et retirer des credentials sans les exposer dans le chat, les docs, les workflows JSON ou les logs.

Regle de base :

```text
humain -> login officiel / keychain OS
workflow n8n -> credential n8n ou external secret
script planifie -> secret injecte au runtime
serveur partage -> compte dedie + droits minimaux + rotation
```

Ne jamais coller dans un prompt, `USER.md`, un node Set, un export JSON ou une capture d'ecran :

- cle API ;
- token OAuth ;
- mot de passe ;
- cookie ;
- cle SSH privee ;
- fichier de service account ;
- contenu complet d'un credential.

## Choix rapide

| Besoin | Chemin recommande | A eviter |
|---|---|---|
| Humain sur son poste | login CLI officiel + keychain OS | token copie dans `.bashrc` |
| Serveur Linux personnel | login officiel ou secret manager + utilisateur dedie | compte root, secrets en clair dans repo |
| n8n self-hosted | credentials n8n + `N8N_ENCRYPTION_KEY` stable | credentials dans nodes Set/Code |
| n8n Cloud | credentials n8n Cloud, OAuth gere quand disponible | Execute Command, secrets dans workflow |
| Automatisation nocturne | env file protege ou secret manager injecte au runtime | variable globale lisible par tout le job |
| GitHub CLI | `gh auth login`, puis `gh auth setup-git` | `git credential.helper store` |
| Google Cloud CLI | `gcloud auth login` pour CLI, ADC seulement pour SDK | service account key JSON durable si impersonation possible |
| Agent Codex | ChatGPT login, `CODEX_API_KEY` inline, ou access token workspace | `CODEX_API_KEY` job-wide dans repo non fiable |
| Agent Claude | `/login`, `claude setup-token`, ou API key selon billing voulu | `ANTHROPIC_API_KEY` oublie qui prend le dessus |
| OpenCode | `/connect` ou `opencode auth login` par provider | cle provider commitee dans `opencode.json` |

## Couche OS

### macOS

- Stockage humain : Keychain macOS.
- Git : `osxkeychain`, Git Credential Manager ou `gh auth setup-git`.
- Codex : configurer `cli_auth_credentials_store = "keyring"` si possible.
- Claude Code : credentials dans le Keychain macOS.

Commandes utiles :

```bash
git config --global credential.helper osxkeychain
gh auth login
gh auth setup-git
```

### Windows

- Stockage humain : Windows Credential Manager ou DPAPI via Git Credential Manager.
- Git pour Windows inclut les chemins habituels.
- Claude Code stocke ses credentials dans `%USERPROFILE%\.claude\.credentials.json` avec les ACL du profil utilisateur.

Commandes utiles :

```powershell
gh auth login
gh auth setup-git
git config --global credential.credentialStore dpapi
```

### Linux desktop

- Stockage humain : Secret Service via GNOME Keyring ou KDE Wallet quand une session graphique existe.
- Alternative terminal : `pass` + GPG.
- Serveur headless : preferer secret manager, env file protege, ou login device-code officiel.

Commandes utiles :

```bash
git config --global credential.credentialStore secretservice
# ou
git config --global credential.credentialStore gpg
pass init <gpg-id>
```

### Linux serveur

Creer un utilisateur dedie par role :

```bash
sudo useradd --system --create-home --shell /bin/bash agent-runner
sudo install -d -m 700 -o agent-runner -g agent-runner /home/agent-runner/.config
```

Env file systemd :

```bash
sudo install -m 600 -o root -g root /dev/null /etc/agent-nightly.env
sudoedit /etc/agent-nightly.env
```

Exemple de service :

```ini
[Service]
User=agent-runner
EnvironmentFile=/etc/agent-nightly.env
ExecStart=/usr/local/bin/agent-nightly
```

Points d'attention :

- Les variables d'environnement peuvent etre visibles par des processus du meme utilisateur ou par un administrateur.
- Ne pas mettre de secret dans la ligne de commande si elle peut apparaitre dans l'historique ou `ps`.
- Donner les permissions minimales au compte systeme.
- Prevoir une commande de logout/revocation documentee.

## n8n

### Credentials d'apps

Pour les apps n8n, utiliser l'onglet Credentials de n8n :

```text
n8n -> Credentials -> New credential -> app ou credential generique -> test
```

Regles :

- preferer les credential types predefinis quand ils existent ;
- utiliser les generic credentials HTTP seulement si le node/app n'existe pas ;
- ne pas stocker un bearer token dans un node Set, Code ou HTTP header en dur ;
- nommer les credentials par usage, pas par secret : `gmail-test-atelier`, `github-readonly-demo` ;
- creer des credentials separes pour test/prod et par apprenant si les comptes sont differents ;
- verifier les scopes OAuth avant validation.

### n8n self-hosted

Definir une cle de chiffrement stable avant de creer les credentials :

```bash
N8N_ENCRYPTION_KEY=<valeur-longue-aleatoire>
```

Cette valeur doit rester identique entre redemarrages, restaurations, workers et modes queue. Si elle est perdue, les credentials stockes peuvent devenir inutilisables.

Sauvegardes minimales :

```text
base n8n + N8N_ENCRYPTION_KEY + fichiers de configuration + version n8n
```

### n8n Cloud

- Certains credentials Google peuvent proposer un OAuth gere par n8n Cloud.
- `Execute Command` n'est pas disponible sur n8n Cloud.
- Pour appeler un script serveur, preferer SSH, webhook prive, ou bridge HTTP authentifie.

### Google dans n8n

Choisir selon le besoin :

- OAuth gere n8n Cloud si disponible et suffisant ;
- OAuth custom via Google Cloud Console si self-hosted ou besoin de quotas/scopes propres ;
- service account seulement pour les nodes/services qui le supportent et quand le modele d'acces convient.

Ne pas partager un credential Google personnel entre plusieurs apprenants. Utiliser compte de test, projet de test et scopes minimaux.

### External secrets

En edition qui le permet, connecter n8n a un vault externe depuis :

```text
Settings -> External Secrets -> Add secrets vault
```

Bon usage :

- secrets dans AWS Secrets Manager, Azure Key Vault, HashiCorp Vault ou autre vault supporte ;
- workflow qui reference le secret sans le recopier ;
- rotation dans le vault, puis test du workflow ;
- separation dev/prod par vault ou par instance.

## Codex

Codex a deux familles d'authentification :

- ChatGPT login : utilise les permissions, l'espace de travail et les politiques ChatGPT/Codex.
- API key : utilise le compte OpenAI Platform et la facturation API.

Commandes :

```bash
codex login
codex login --device-auth
codex logout
```

Stockage :

```toml
# ~/.codex/config.toml
cli_auth_credentials_store = "keyring" # file | keyring | auto
```

Si `file` est utilise, traiter `~/.codex/auth.json` comme un mot de passe.

Automatisation :

```bash
CODEX_API_KEY="$CODEX_API_KEY" codex exec --sandbox read-only "Resume les risques"
```

Regles :

- `CODEX_API_KEY` est supporte pour `codex exec` et doit etre defini au plus pres de l'invocation.
- Ne pas mettre `OPENAI_API_KEY` ou `CODEX_API_KEY` comme variable job-wide si le job execute du code du repo.
- Pour les workspaces Business/Enterprise, utiliser `CODEX_ACCESS_TOKEN` seulement sur runners de confiance quand l'automatisation doit utiliser l'identite workspace.
- Preferer une API key Platform pour CI simple et jetable.

## Claude Code

Login interactif :

```bash
claude
/login
/logout
/status
```

Token long pour script ou CI :

```bash
claude setup-token
export CLAUDE_CODE_OAUTH_TOKEN=<token>
```

API key Anthropic :

```bash
export ANTHROPIC_API_KEY=<sk-ant-...>
```

Precedence importante :

```text
cloud provider -> ANTHROPIC_AUTH_TOKEN -> ANTHROPIC_API_KEY -> apiKeyHelper -> CLAUDE_CODE_OAUTH_TOKEN -> login abonnement
```

Donc, si l'objectif est d'utiliser l'abonnement Claude Pro/Max/Team et non l'API facturee, verifier :

```bash
unset ANTHROPIC_API_KEY
unset ANTHROPIC_AUTH_TOKEN
claude
/status
```

Stockage :

- macOS : Keychain.
- Linux : `~/.claude/.credentials.json` en mode `0600`.
- Windows : `%USERPROFILE%\.claude\.credentials.json`.
- `CLAUDE_CONFIG_DIR` deplace les fichiers Claude sur Linux/Windows.

Pour credentials dynamiques, utiliser `apiKeyHelper` plutot qu'un secret en dur dans un fichier projet.

## OpenCode

OpenCode gere les credentials par provider.

Commandes :

```bash
opencode
/connect
/models
opencode auth login
```

Stockage indique par la doc CLI :

```text
~/.local/share/opencode/auth.json
```

Configuration :

```bash
export OPENCODE_CONFIG_DIR=/chemin/config-opencode
opencode run "Hello"
```

Regles :

- Ajouter les providers par `/connect` ou `opencode auth login`.
- Ne pas commiter `auth.json`.
- Ne pas mettre de cle provider en clair dans `opencode.json`.
- Si un provider supporte la lecture depuis environnement ou fichier, preferer une reference a la valeur secrete plutot que la valeur elle-meme.

## GitHub CLI

Login humain :

```bash
gh auth login
gh auth status
gh auth setup-git
```

Avec GitHub Enterprise :

```bash
gh auth login --hostname github.example.com
gh auth setup-git --hostname github.example.com
```

Automatisation :

```bash
GH_TOKEN="$GH_TOKEN" gh pr list
```

Precedence :

```text
GH_TOKEN -> GITHUB_TOKEN
GH_ENTERPRISE_TOKEN -> GITHUB_ENTERPRISE_TOKEN
```

Regles :

- `gh auth login` stocke le token dans le credential store systeme quand disponible.
- Si aucun credential store n'est utilisable, `gh` peut retomber sur un fichier en clair : verifier avec `gh auth status`.
- `gh auth token` affiche un token actif : ne jamais le mettre dans les logs.
- Pour Git over HTTPS, `gh auth setup-git` configure Git pour utiliser `gh` comme credential helper.
- Pour integrations durables d'organisation, preferer GitHub App plutot qu'un PAT personnel long terme.

Revocation :

```bash
gh auth logout
gh auth refresh --remove-scopes <scope>
```

## Google Cloud CLI

Il faut distinguer deux auths :

| Commande | Utilise par | Quand |
|---|---|---|
| `gcloud auth login` | commandes `gcloud` | humain qui administre |
| `gcloud auth application-default login` | SDKs et librairies via ADC | dev local qui lance du code |

Login CLI :

```bash
gcloud auth login
gcloud init
gcloud auth list
gcloud config list
```

Machine sans navigateur :

```bash
gcloud auth login --no-launch-browser
gcloud auth application-default login --no-browser
```

ADC pour dev local :

```bash
gcloud auth application-default login
gcloud auth application-default set-quota-project <project-id>
gcloud auth application-default revoke
```

Service accounts :

```bash
gcloud storage buckets list \
  --impersonate-service-account=SERVICE_ACCOUNT_EMAIL
```

Par defaut pour une config :

```bash
gcloud config set auth/impersonate_service_account SERVICE_ACCOUNT_EMAIL
```

Regles :

- Ne pas utiliser `gcloud auth login` pour workloads automatises persistants sur serveur distant si une option workload/service account plus controlee existe.
- Preferer l'impersonation de service account : credentials courts, pas de key JSON durable.
- Si une key JSON est inevitable, la stocker dans un secret manager, jamais dans le repo, et prevoir rotation/revocation.
- Sur VM Google Cloud, preferer l'identite attachee a la VM et IAM minimal.

## `.env`, shell et scripts

Un fichier `.env` sert au developpement local, pas au partage.

Checklist :

```bash
printf '%s\n' '.env' '.env.*' '!.env.example' >> .gitignore
chmod 600 .env
```

Bon pattern :

```bash
set -a
. ./.env
set +a
command_that_needs_secrets
```

Meilleur pattern pour scripts :

```bash
op run --env-file ./secrets.env -- command_that_needs_secrets
```

ou :

```bash
systemd service -> EnvironmentFile=/etc/app.env -> permissions 600
```

Attention :

- Les variables d'environnement peuvent etre lues par des processus du meme utilisateur selon le systeme et la configuration.
- Les commandes avec secrets en argument peuvent apparaitre dans l'historique shell, `ps`, logs CI ou journaux systeme.
- Les agents de code peuvent lire les fichiers du workspace si les permissions l'autorisent. Garder les secrets hors du repo quand c'est possible.

## Rotation et incident

Rotation normale :

```text
1. creer nouveau secret
2. installer dans le store cible
3. smoke test
4. retirer ancien secret
5. noter seulement la decision, jamais la valeur
```

Incident ou doute :

```text
1. revoquer le secret cote fournisseur
2. couper l'automatisation
3. verifier logs et derniers runs
4. recreer secret a moindre privilege
5. restaurer avec validation humaine
```

Commandes utiles :

```bash
gh auth status
gh auth logout
gcloud auth list
gcloud auth revoke
gcloud auth application-default revoke
codex logout
claude
# puis /logout
```

## Checklist atelier

Avant activation :

- compte de test ou scope minimal ;
- credential cree dans le bon outil ;
- secret absent du repo, de `USER.md`, des exports JSON et du chat ;
- commande de verification documentee ;
- commande de logout/revocation documentee ;
- run manuel avec donnees fictives ;
- validation humaine pour toute action externe.

Pendant l'atelier :

- partager les etapes, pas les valeurs secretes ;
- si un secret apparait a l'ecran, le revoquer ;
- separer compte personnel, compte test et compte production ;
- preferer OAuth officiel et device-code officiel aux copier-coller de tokens.

## Sources

- Codex authentication : https://developers.openai.com/codex/auth
- Codex environment variables : https://developers.openai.com/codex/environment-variables
- Codex non-interactive auth : https://developers.openai.com/codex/noninteractive
- Claude Code authentication : https://code.claude.com/docs/en/authentication
- Claude Code settings : https://code.claude.com/docs/en/settings
- OpenCode providers : https://opencode.ai/docs/providers/
- OpenCode CLI : https://opencode.ai/docs/cli/
- OpenCode config : https://opencode.ai/docs/config/
- n8n credentials : https://docs.n8n.io/integrations/builtin/credentials/httprequest
- n8n encryption key : https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/configuration-examples/set-a-custom-encryption-key
- n8n external secrets : https://docs.n8n.io/administer/manage-credentials/use-external-secret-stores
- n8n Google credentials : https://docs.n8n.io/integrations/builtin/credentials/google
- GitHub CLI auth login : https://cli.github.com/manual/gh_auth_login
- GitHub CLI environment variables : https://cli.github.com/manual/gh_help_environment
- GitHub personal access tokens : https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens
- Google Cloud CLI authentication : https://docs.cloud.google.com/sdk/docs/authenticate
- Google Cloud ADC login : https://docs.cloud.google.com/sdk/gcloud/reference/auth/application-default/login
- Google service account impersonation : https://docs.cloud.google.com/docs/authentication/use-service-account-impersonation
- Git credential helpers : https://git-scm.com/doc/credential-helpers
- Git Credential Manager stores : https://github.com/git-ecosystem/git-credential-manager/blob/main/docs/credstores.md
- 1Password CLI runtime secrets : https://www.1password.dev/cli/secrets-environment-variables
