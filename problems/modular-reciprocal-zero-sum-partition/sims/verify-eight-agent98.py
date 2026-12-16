"""Verify the literal complete eight-set census emitted by scan-eight-agent98.cpp."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys
M=10567**3
a={i:pow(i,-1,M) for i in range(3697,4326)}
assert sum(a.values())%M==0
p=Path(sys.argv[1] if len(sys.argv)>1 else 'eight-0-5284.txt')
seen=set()
h=sha256()
for line in p.open('rb'):
    h.update(line)
    k,*e=map(int,line.split())
    assert k==8 and len(e)==8 and e==sorted(set(e))
    assert sum(a[x] for x in e)%M==0
    t=tuple(e)
    assert t not in seen
    seen.add(t)
assert len(seen)==493179
assert h.hexdigest()=='a8bab0171bc64d0e621ae0b5774b616ae1fa05458a44f105d124aab51b063ef3'
print('493179 distinct eight-sets; SHA256',h.hexdigest())
