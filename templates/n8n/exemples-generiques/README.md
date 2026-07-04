# Templates d'exemples génériques

Ces workflows sont des templates originaux et anonymises. Ils reprennent des patterns de besoins fréquents sans copier les templates publics n8n et sans publier d'information personnelle.

Tous les workflows sont inactifs par defaut, sans credentials, et commencent par un `Manual Trigger` avec donnees fictives.

Import d'un fichier :

```bash
n8n import:workflow --input=templates/n8n/exemples-generiques/maintenance-notes-rapport.json
```

Import du dossier :

```bash
n8n import:workflow --separate --input=templates/n8n/exemples-generiques/
```

## Fichiers

- `maintenance-notes-rapport.json` : notes terrain fictives -> taches -> priorites -> brouillon de rapport.
- `veille-missions-scoring.json` : annonces fictives -> deduplication -> score explicable -> synthese.
- `mails-plans-paiement.json` : demandes fictives -> regles metier -> decision proposee -> brouillon.
- `cockpit-msp-devis.json` : alertes + clients + produits fictifs -> fiche attention -> brouillon devis.
- `lab-multi-cas-matrice.json` : exemples vitrines fictifs -> score -> matrice de transposition.

## References externes a regarder comme inspiration

Ne pas copier leur JSON sans licence explicite. Les utiliser pour etudier les patterns.

- Maintenance : https://n8n.io/workflows/13705-manage-whatsapp-property-maintenance-tickets-with-wati-and-google-sheets/
- Maintenance preventive : https://n8n.io/workflows/7700-send-preventive-maintenance-schedules-with-google-sheets-and-gmail-ics-invites/
- Veille missions : https://n8n.io/workflows/3543-automated-linkedin-job-hunter-get-your-best-daily-job-matches-by-email/
- Matching CV/missions : https://n8n.io/workflows/12014-automate-job-search-and-resume-matching-with-linkedin-gemini-ai-and-google-sheets/
- Alertes missions : https://n8n.io/workflows/9240-daily-linkedin-job-alerts-with-apify-scraper-google-sheets-and-gmail/
- Support triage : https://n8n.io/workflows/10469-automated-customer-support-with-gpt-4o-mini-ai-triage-for-google-forms-and-gmail/
- Lead follow-up : https://n8n.io/workflows/7680-automate-gmail-lead-follow-up-with-openai-gpt-4o-hubspot-slack-and-google-sheets/
- Analyse commerciale : https://n8n.io/workflows/14799-analyze-sales-calls-with-whisper-transcription-gpt-4o-airtable-and-slack/
