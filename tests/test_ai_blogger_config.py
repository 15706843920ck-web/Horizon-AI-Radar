from pathlib import Path

from src.orchestrator import HorizonOrchestrator
from src.storage.manager import StorageManager


ROOT = Path(__file__).resolve().parents[1]


def test_ai_blogger_config_initializes_with_every_loaded_profile():
    storage = StorageManager(
        data_dir=str(ROOT / "data"),
        config_path=ROOT / "data" / "config.ai-blogger.json",
    )
    config = storage.load_config()

    orchestrator = HorizonOrchestrator(config, storage)

    assert set(config.digest.profile_order) == orchestrator.profiles.ids
