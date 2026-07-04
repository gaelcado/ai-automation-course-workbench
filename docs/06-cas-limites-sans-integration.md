# 06 - Cas limites sans intégration propre

Utiliser cette page quand un site, une webapp ou un logiciel n'a pas de node n8n, pas d'API claire, pas de CLI officielle, ou une intégration trop faible.

## Échelle d'intégration

Monter du plus stable au plus fragile :

```text
export/import -> email/fichier -> webhook/API -> HTTP propre -> script/CLI -> navigateur automatisé -> humain assisté
```

| Niveau | Outil possible | Garde-fou |
|---|---|---|
| Export/import | CSV, PDF, fichier local | modèle de fichier |
| Email | IMAP/Gmail, brouillon | filtres stricts |
| Dossier surveillé | Local File Trigger, script | hash et déduplication |
| Webhook | Webhook n8n | secret, validation payload |
| API REST/GraphQL | HTTP Request | credentials n8n, rate limit |
| Script local | Python/Node, systemd timer | tests, logs, dry-run |
| CLI officielle | wrapper limité | commandes autorisées |
| CLI générée | CLI-Anything ou harness maison | tests E2E |
| Navigateur automatisé | Playwright/Browserless/Apify | compte test, screenshots, ToS |
| Humain assisté | checklist + brouillon IA | action finale humaine |

## n8n dans ce scénario

n8n orchestre :

- déclencheurs ;
- credentials ;
- appels HTTP ;
- notifications ;
- validation humaine ;
- logs ;
- retries simples.

Pour la partie fragile, préférer :

```text
n8n déclenche -> script/CLI testé -> sortie JSON -> n8n notifie -> humain valide
```

## Si une API existe

Checklist :

```text
Documentation officielle:
Endpoint:
Méthode:
Authentification:
Rate limit:
Pagination:
Idempotency key:
Compte de test:
Action sensible:
```

Commencer par lecture seule (`GET`) et volume limité.

## Si seul un site web existe

Chercher avant tout :

1. export CSV/PDF ;
2. email de notification ;
3. RSS, ICS, webhook ou intégration indirecte ;
4. API officielle ;
5. navigateur automatisé seulement si le risque est acceptable.

Si navigateur automatisé :

- compte de test ;
- pas de secret dans le chat ;
- screenshots de preuve ;
- attentes robustes ;
- validation humaine avant action sensible.

## Outils agentiques

- **CLI-Anything** : créer un harness CLI quand un logiciel local/source n'est pas agent-friendly.
- **Graphify** : cartographier un dossier complexe de code, docs, PDFs, schémas ou médias avant modification.
- **Skill dédiée** : capturer une méthode répétée avec déclencheur, limites, références et exemples.

Fiche dédiée : [10-ressources-agentiques-externes.md](10-ressources-agentiques-externes.md).

Sources :

- HTTP Request n8n : https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.httprequest/
- Browserless avec n8n : https://docs.browserless.io/ai-integrations/n8n
- CLI-Anything : https://github.com/HKUDS/CLI-Anything
- Graphify : https://github.com/Graphify-Labs/graphify
- Writing great skills : https://github.com/mattpocock/skills/tree/main/skills/productivity/writing-great-skills
