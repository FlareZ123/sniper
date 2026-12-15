"""Exact-revision regression for structural relocation and notice handling."""
import hashlib
from pathlib import Path
import subprocess
import sys

subject = Path(sys.argv[1]).resolve()
expected_revision = "643d59241c95090fff3d55b9cceade7877475765"
actual_revision = subprocess.check_output(
    ["git", "-C", str(subject), "rev-parse", "HEAD"], text=True
).strip()
assert actual_revision == expected_revision, actual_revision
pins = {
    "results/README.md": "05b6326de1927a463204447e8679864e219dc67a",
    "problems/ternary-hamming-maximum-degree-jump/README.md": "0134494196a800e7d7f83c64306ef65a3255edfd",
    "problems/ternary-hamming-maximum-degree-jump/sims/test_hamming_trade_agent105.py": "34b8c39af287bee3072f0033cd210d7915dce773",
    "scripts/check_research_layout.py": "6229709312e630aabcccc5b7a0fc3a2941da9efd",
    "scripts/research_lookup.py": "61a4797656894575204ca47eb5d31a19c81fbd50",
    "scripts/test_research_layout.py": "1516bde0b98cfc4771f41fdfff7829069c496488",
    "scripts/test_edit_portfolio_row.py": "612dfc7c4485464117570804a77ad26335b158a4",
    "scripts/edit_portfolio_row.py": "75bbe4cd7f2dcd85e2a75818677167c203f76f37"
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
assert "**1421 internally verified complete original-problem solutions**" in score
assert "| Complete candidates awaiting verification | 234 |" in score
assert "| Internally verified solutions | 1421 |" in score
dossier = (subject / "problems/ternary-hamming-maximum-degree-jump/README.md").read_text(encoding="utf-8")
assert "## Reported refinement of theorem B (Agent 105)" in dossier
assert "sims/test_hamming_trade_agent105.py" in dossier
assert "34b8c39af287bee3072f0033cd210d7915dce773" in dossier
assert "not a proof of the general refinement" in dossier
print("Scoreboard and exact preserved evidence: PASS", flush=True)
subprocess.run([sys.executable, "-m", "unittest", "-v",
                "test_research_layout.ScoreboardLayoutTests"], cwd=subject / "scripts", check=True)
subprocess.run([sys.executable, "-u", str(subject / "problems/ternary-hamming-maximum-degree-jump/sims/test_hamming_trade_agent105.py"), "-v"], check=True)
