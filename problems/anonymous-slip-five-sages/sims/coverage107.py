#!/usr/bin/env python3
"""Recompute exact union; require at least the locally checked conservative gain."""
from pathlib import Path
import base64,zlib,hashlib
from cover79 import coverage
from selected105 import selected
BASE=Path(__file__).resolve().parent.parent/'im-results'
def decode(src,dst,digest=None):
    raw=zlib.decompress(base64.b64decode(src.read_text().strip(),validate=True))
    if digest: assert hashlib.sha256(raw).hexdigest()==digest
    dst.write_bytes(raw)
decode(BASE/'mask20-cores79/greedy300.b64',Path('greedy107.cores'),'11013b7d8ec7e15156891a6b03fdfd40c629e905dc8a9c410440cc228d1b2f59')
decode(BASE/'mask20-cores79/min300.b64',Path('min107.cores'),'1960a87f653cdde6479059a44c5e2132203a08ad0935bdc6bfdbfdb0c0a994f8')
decode(BASE/'mask20-cores107/batch1.b64',Path('new107.cores'),'948be060e8b1bd2156be7fca50859ee8c1fff452b0bdc946513b56fb0fe426c7')
old=coverage(20,['greedy107.cores','min107.cores'])
new=coverage(20,['new107.cores'])
prior,complement=selected()
assert len(old)==32463 and len(prior)==20622 and len(old|prior)==53073
assert len(new)==1319 and new<=prior|complement
gain=len(new-(old|prior))
assert gain>=316
print('EXACT_GAIN',gain,'TOTAL',len(new|old|prior),'REMAIN',97675-len(new|old|prior))
