"""Exact-pinned repository communication-layout regression; no research verdict."""
from pathlib import Path
import subprocess
import sys

subject = Path(sys.argv[1]).resolve()
expected_revision = "cec1a470d645b9c4f41aae72b3f689bf453dd759"
actual_revision = subprocess.check_output(
    ["git", "-C", str(subject), "rev-parse", "HEAD"], text=True
).strip()
assert actual_revision == expected_revision, actual_revision

pins = {
    "scripts/check_communication_layout.py": "9d9bc794479da9c4688675511202b864b5ed65ab",
    "scripts/test_communication_layout.py": "0ab85c78befac272b8451f7e6aef6a7f50586c02",
}
for path, expected in pins.items():
    actual = subprocess.check_output(
        ["git", "-C", str(subject), "rev-parse", "HEAD:" + path], text=True
    ).strip()
    assert actual == expected, f"{path}: expected {expected}, got {actual}"

subprocess.run(
    [sys.executable, "scripts/test_communication_layout.py"],
    cwd=subject, check=True,
)
subprocess.run(
    [sys.executable, "scripts/check_communication_layout.py"],
    cwd=subject, check=True,
)
print("Exact-pinned communication layout regression: PASS", flush=True)
