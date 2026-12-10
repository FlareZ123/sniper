import json,hashlib
from pathlib import Path
p=Path(__file__).parent
raw=(p/'roots_index.json').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='685eb3aecd50e4913556938b461218840898e99d4823d82c293b94bc3522c197'
roots=json.loads(raw);assert len(roots)==396
(p/'roots_s4.json').write_text(json.dumps({'roots':[[ids,B,None] for ids,B in roots]}))
cov=json.loads((p/'coverage.json').read_text())
(p/'unresolved.json').write_text(json.dumps(cov['prior_unresolved']))
