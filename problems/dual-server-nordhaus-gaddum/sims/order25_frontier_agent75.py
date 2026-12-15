"""Actual n=25 sufficient-criterion scan, no graph-order monotonicity assumed."""
import hashlib
import json
from pathlib import Path
from scan_order27_agent30 import scan

base=Path(__file__).parent
pins=json.loads((base/"order27_source_pins_agent30.json").read_text())
print("pins", pins)
# Check pinned source blobs (git blob hash).
for name,sha in pins["sources"].items():
    b=(base/name).read_bytes()
    assert hashlib.sha1(f"blob {len(b)}\0".encode()+b).hexdigest()==sha, name
for b,A in [(7,10),(6,12)]:
    result=scan(25,b,A)
    print("ORDER25_RESULT",b,A,result,flush=True)
