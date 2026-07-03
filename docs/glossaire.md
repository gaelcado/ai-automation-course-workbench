# Glossaire serveur, automatisation et agents IA

Ce glossaire donne des définitions courtes. L'agent doit y renvoyer quand un mot technique ralentit l'utilisateur.

## Machines et réseau

**Machine locale** : l'ordinateur devant vous. Votre navigateur, Codex App ou Claude App tournent souvent ici.

**Machine distante** : une autre machine accessible par réseau. Elle peut être un VPS, un serveur maison ou un serveur de développement.

**Serveur** : machine qui reste disponible pour exécuter des services, scripts et automatisations.

**VPS** : serveur virtuel loué chez un hébergeur. Il a souvent une IP publique et un accès SSH.

**Serveur maison** : machine chez vous. Elle est souvent derrière une box Internet et une IP locale.

**IP** : adresse réseau d'une machine. Exemple local : `192.168.1.42`. Exemple public : adresse fournie par un hébergeur.

**DNS** : système qui relie un nom de domaine à une adresse IP.

**NAT** : mécanisme de votre box qui permet à plusieurs appareils locaux de partager une connexion Internet.

**CGNAT** : NAT géré par l'opérateur. Il peut empêcher d'exposer facilement un serveur maison sur Internet.

**Port** : porte logique d'un service. SSH utilise souvent `22`, n8n utilise souvent `5678`.

**localhost** : "cette machine-ci". Dans votre navigateur local, `localhost` est votre ordinateur. Dans une session SSH, `localhost` est le serveur.

**Tunnel SSH** : pont sécurisé qui rend un service distant accessible sur votre machine locale.

**Bridge** : pont de travail entre votre agent local et le serveur. Il peut être SSH, Codex App SSH, Claude Remote Control, ou un tunnel.

## Linux serveur

**Shell** : interface texte où l'on lance des commandes.

**Terminal** : fenêtre ou panneau qui affiche un shell.

**Commande** : instruction lancée dans le shell.

**sudo** : permet d'exécuter une commande avec des droits administrateur.

**Utilisateur non-root** : compte normal avec droits limités. Recommandé pour travailler.

**root** : administrateur complet du système. Puissant, donc risqué.

**PATH** : liste des dossiers où le shell cherche les commandes.

**Variable d'environnement** : valeur disponible pour un programme, souvent utilisée pour config ou secrets.

**systemd** : gestionnaire de services Linux. Il démarre, arrête et surveille des programmes.

**Service** : programme lancé et surveillé en arrière-plan, par exemple n8n.

**Timer systemd** : déclencheur planifié géré par systemd. Il est souvent plus lisible que cron sur un serveur, car il donne un statut et des logs via systemd.

**Logs** : traces d'exécution utiles pour comprendre ce qui s'est passé.

**nvm** : outil pour installer et choisir une version de Node.js par utilisateur.

**Node.js** : environnement JavaScript côté serveur. n8n et plusieurs CLIs l'utilisent.

## Sécurité et authentification

**Clé SSH** : paire de fichiers utilisée pour se connecter sans mot de passe.

**Clé publique** : partie partageable d'une clé SSH. Elle finit souvent par `.pub`.

**Clé privée** : partie secrète d'une clé SSH. Ne jamais la coller dans un chat.

**Token** : jeton secret qui donne accès à un service ou une API.

**Clé API** : secret utilisé par un programme pour appeler une API.

**OAuth** : méthode d'autorisation où un service donne accès sans révéler votre mot de passe.

**Device-code** : flux d'authentification où un CLI affiche un code public à saisir dans un navigateur.

**Secret** : toute information qui donne un accès privé : token, mot de passe, clé API, secret OAuth, clé privée.

**.env** : fichier local de variables d'environnement. Il ne doit pas être commité.

**Credentials n8n** : secrets stockés dans n8n pour connecter des services.

**Pare-feu** : outil qui contrôle quels ports sont accessibles.

**HTTPS** : HTTP sécurisé. Nécessaire pour exposer proprement un service public.

**Reverse proxy** : service qui reçoit le trafic web public et le transmet à une application interne.

## Automatisation

**n8n** : outil visuel pour orchestrer des workflows et connecter des services.

**Workflow** : suite d'étapes automatisées.

**Node n8n** : bloc dans un workflow n8n.

**n8n-mcp** : serveur MCP tiers qui permet à un agent de chercher des nodes, lire des schémas, créer, modifier, valider ou inspecter des workflows n8n. Il est optionnel pour apprendre n8n, mais utile pour piloter n8n depuis un agent.

**Pack de skills n8n** : ensemble de skills embarquées dans ce dépôt pour guider l'agent sur les patterns n8n, expressions, configuration de nodes, validation, erreurs, fichiers, sous-workflows et AI Agents.

**Webhook** : URL qui déclenche une automatisation quand elle reçoit une requête.

**Déclencheur** : événement qui démarre une automatisation : clic manuel, horaire, webhook, formulaire, message, nouveau fichier, nouveau mail, appel d'un autre workflow ou autre signal. Voir `docs/05-n8n-patterns-templates.md`.

**Listener** : programme ou workflow qui reste à l'écoute d'un événement, par exemple un dossier, une boîte mail, une queue ou un webhook.

**Cron** : système de planification historique sur Unix/Linux.

**Worker** : programme qui traite des tâches en arrière-plan.

**Retry** : nouvelle tentative automatique après un échec.

**Idempotence** : propriété d'une action qui peut être relancée sans créer de dégâts ou doublons.

**Mock** : fausse donnée ou faux service utilisé pour tester sans compte réel.

**Validation humaine** : étape où une personne confirme avant une action sensible.

**Journalisation** : écriture de logs ou traces pour audit et dépannage.

## IA et agents

**Agent IA** : système capable d'utiliser des outils, lire un contexte, proposer ou effectuer des actions.

**Codex** : agent OpenAI orienté code, terminal, fichiers, app, CLI et automatisations.

**Claude Code** : agent Anthropic orienté code, terminal, IDE, Remote Control et automatisations.

**CLI** : interface en ligne de commande.

**App** : interface graphique locale ou web.

**Remote Control** : surface permettant de piloter ou suivre une session distante depuis web/mobile, selon l'outil.

**Codex App SSH** : connexion de Codex App à un hôte SSH pour travailler dans un dossier distant.

**codex exec** : mode non interactif de Codex pour scripts et jobs.

**Codex app-server** : interface avancée pour piloter Codex depuis un client. À garder local-only et protégé.

**MCP** : Model Context Protocol, standard pour connecter des outils et données à un agent.

**Skill** : dossier d'instructions, scripts et références qui enseigne à l'agent une capacité précise.

**Skill de setup** : skill qui initialise le contexte local, choisit le chemin utilisateur et nettoie la fin de phase. Ici : `$setup-projet-automatisation`.

**Skill de reset** : skill qui encadre une remise à zéro du dépôt avec garde-fous. Ici : `$reset-projet-automatisation`.

**Skill routeur** : skill qui ne fait pas tout lui-même, mais choisit quelle skill spécialisée charger. Ici, `$using-n8n-mcp-skills` route vers les skills n8n adaptées.

**grill-with-docs** : variante de challenge de brief qui pose des questions comme `grill-me`, tout en documentant le vocabulaire dans `CONTEXT.md` et certaines décisions dans des ADR.

**CONTEXT.md** : glossaire local du projet. Il sert à stabiliser les termes métier, pas à stocker des secrets ni une spécification complète.

**ADR** : Architecture Decision Record. Petite note dans `docs/adr/` qui explique une décision durable, difficile à inverser ou surprenante sans contexte.

**Context repo** : dépôt qui contient les règles, docs et scripts dont l'agent a besoin pour agir correctement.

**AGENTS.md** : fichier d'instructions durable injecté par Codex et d'autres harnesses compatibles pour comprendre les règles du projet.

**CLAUDE.md** : fichier de contexte utilisé par Claude Code. Ici, c'est une copie réelle de `AGENTS.md` pour que le packaging Claude fonctionne sans lien symbolique.

**USER.example.md** : modèle versionné du carnet de bord utilisateur. Il sert à créer un `USER.md` local sans partir d'une page vide.

**USER.md** : carnet de bord local du projet, créé depuis `USER.example.md` et ignoré par git. Il décrit le niveau, les machines, les services, les automatisations et les règles personnelles, sans secret.

**Cycle de vie du contexte** : règle de maintenance qui dit quand enrichir, condenser, archiver ou supprimer du contexte pour éviter les contradictions.

**.agents/skills** : emplacement principal des skills maintenues dans ce dépôt.

**.claude/skills** : emplacement projet lu par Claude Code pour les skills. Ici, c'est un package réel généré depuis `.agents/skills`, sans métadonnées OpenAI inutiles, pour que les packages Claude contiennent les dossiers de skills.
