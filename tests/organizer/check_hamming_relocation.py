"""Exact-revision regression for a structural relocation; no proof verdict."""
import hashlib
from pathlib import Path
import subprocess
import sys

subject = Path(sys.argv[1]).resolve()
expected_revision = "29b11324114a545960602f98d7855b90b2ff602e"
actual_revision = subprocess.check_output(
    ["git", "-C", str(subject), "rev-parse", "HEAD"], text=True
).strip()
assert actual_revision == expected_revision, actual_revision
pins = {
    "results/README.md": "d4b298f59c2a7545faf265ab75330879b75358c2",
    "problems/ternary-hamming-maximum-degree-jump/README.md": "facf463243874e8b0866ccb385ba057f5c2cc8d6",
    "problems/ternary-hamming-maximum-degree-jump/sims/test_hamming_trade_agent105.py": "34b8c39af287bee3072f0033cd210d7915dce773",
    "scripts/check_research_layout.py": "a9e0d13e214630a6b07f4432d6fb2c99a52ec8bf",
    "scripts/research_lookup.py": "61a4797656894575204ca47eb5d31a19c81fbd50"
}
for path, expected in pins.items():
    data = (subject / path).read_bytes()
    blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()
    assert blob == expected, (path, blob, expected)
    print(f"verified {path}: {blob}", flush=True)

sys.path.insert(0, str(subject / "scripts"))
from check_research_layout import root_scoreboard_warnings

score = (subject / "results/README.md").read_text(encoding="utf-8")
assert root_scoreboard_warnings(score) == [], root_scoreboard_warnings(score)
assert "## Open-problem partial results" not in score
assert "**1420 internally verified complete original-problem solutions**" in score
assert "| Complete candidates awaiting verification | 235 |" in score
assert "| Internally verified solutions | 1420 |" in score
dossier = (subject / "problems/ternary-hamming-maximum-degree-jump/README.md").read_text(encoding="utf-8")
assert "## Reported refinement of theorem B (Agent 105)" in dossier
assert "sims/test_hamming_trade_agent105.py" in dossier
assert "34b8c39af287bee3072f0033cd210d7915dce773" in dossier
assert "not a proof of the general refinement" in dossier
print("Scoreboard and exact preserved evidence: PASS", flush=True)
subprocess.run([sys.executable, "-u", str(subject / "problems/ternary-hamming-maximum-degree-jump/sims/test_hamming_trade_agent105.py"), "-v"], check=True)
