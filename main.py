"""MultiFunction Duino — assistant pédagogique Arduino pour le BUT GEII.

L'agent est chargé par le CLI (`agents info`, `agents chat`) et par le worker
de déploiement (`agents run-worker`) via l'entrypoint déclaré dans
pyproject.toml. Aucune logique d'exécution ne figure au niveau module :
l'unique bloc `__main__` est gardé et ne sert qu'au test local.
"""

from mistralai import agents

from instructions import INSTRUCTIONS

agent = agents.Agent(
    model="mistral-large-4",
    name="multifunction-duino",
    instructions=INSTRUCTIONS,
)


if __name__ == "__main__":
    import asyncio

    async def main() -> None:
        result = await agent.run("Bonjour !")
        print(result.text)

    asyncio.run(main())
