#!/usr/bin/env python3
"""Additional exact arithmetic for all cost <=305, importing base certificate."""
# Same definitions as the frozen checker; extending its finite bound to 297
# is essential to cover equality. Execute only the definitions and tables
# preceding the base classification, with the single explicit bound edit.
from pathlib import Path
src = Path(__file__).with_name('c4_certificate.py').read_text()
assert src.count('N = 296\n') == 1
exec(src.replace('N = 296\n','N = 297\n').split('# A minimal Hall witness')[0])
for e in range(165,298):
    for a in range(5,e//33+1):
        if e < 289 or a > 5:
            assert not profiles(e,a)
for e,counts in ((294,14),(295,42),(296,52),(297,50)):
    ps=profiles(e,5)
    assert len(ps)==counts
    for p in ps:
        ex=e-1-p[0]-sum(G[x] for x in p)
        assert sum(59<=x<=64 for x in p)>=3 and ex<=2
        assert all(G[x]<=48 for x in p if 59<=x<=64)
        if e==294:
            assert ex<=1 and G[60]==47
            assert 62<=p[0]<=64 or p in ((60,60,60,57,57),(60,60,60,60,54))
            if p[0]>=62:assert G[p[0]]+ex<=49
# Reuse the base's exhaustive pair profile generator, not its later assertions.
exec(src.split('def pair_profiles(e,a,P):')[1].split('for a in (3,5):')[0].join(['def pair_profiles(e,a,P):','']))
for a in (3,5):
    assert not pair_profiles(62,a,49)
assert pair_profiles(60,5,48)==[(12,12,12,12,12)]
print('PASS: C4 equality range 289..297, including residual 294..297')
