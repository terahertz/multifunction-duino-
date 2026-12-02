# MultiFunction Duino

Assistant pédagogique de programmation Arduino pour le BUT GEII (Université de
Bordeaux), construit avec le SDK Mistral Agents (`mistralai-agents`).

L'agent génère des exercices de programmation Arduino personnalisés, adaptés
aux centres d'intérêt et au niveau des étudiants, pour une carte Arduino UNO
équipée d'un Multifunction Shield. Il ne fournit jamais les corrections des
exercices : il accompagne la démarche de l'étudiant.

## Structure

- `main.py` — définition de l'agent (modèle, nom, instructions).
- `instructions.py` — spécification pédagogique complète et annexe décrivant
  le contenu exact du fascicule de référence « TP Programmation sur Arduino »
  (BUT1 GEII S1, v1.5).
- `pyproject.toml` — projet uv, avec l'entrypoint déclaré pour le CLI Mistral.

## Utilisation locale

```bash
uv sync
export MISTRAL_API_KEY="..."
uv run agents chat
```

## Déploiement géré (Mistral Cloud)

Le projet est déployé depuis ce dépôt Git : la plateforme construit le
`Dockerfile`, qui lance `agents run-worker`. L'agent enregistré sous le nom
`multifunction-duino` est ensuite joignable :

- dans Vibe (Le Chat) : https://chat.mistral.ai/managed-agents/multifunction-duino
- par le CLI : `mistral agents chat multifunction-duino`
- par programme : `agents.Agent.load_from(agent_name="multifunction-duino")`
