from pathlib import Path
from itertools import combinations
from math import comb
from collections import Counter
import hashlib,re,sys

base=Path(__file__).resolve().parent
X=list(map(frozenset,combinations(range(9),3)))
Y=list(map(frozenset,combinations(range(9),4)))
sizes=set()
for line in (base/'witnesses.txt').read_text().splitlines():
    m,mask=line.split();m=int(m);mask=int(mask,16)
    assert 0<=mask<1<<84 and m not in sizes
    A={T for i,T in enumerate(X) if mask>>i&1}
    B={U for U in Y if not any(T<=U for T in A)}
    assert A=={T for T in X if not any(T<=U for U in B)}
    assert len(A)+len(B)==m
    sizes.add(m)
assert sizes==set(range(42,115))|{116,117,121,126}
print('77 explicit closed witnesses verified')

def kk(a):
    s=9;j=6;shadow=0
    while a:
        while comb(s,j)>a:s-=1
        assert s>=j
        a-=comb(s,j);shadow+=comb(s,j-1)
        s-=1;j-=1
    return shadow
assert all(126+a-kk(a)<=112 for a in range(4,85))
print('81 exact Kruskal-Katona upper bounds verified')
if len(sys.argv)>1:
    masks=list(map(int,(base/'leaves.txt').read_text().splitlines()))
    assert len(masks)==len(set(masks))==436
    assert [sum(m.bit_count()==k for m in masks) for k in range(9)]==[1,1,2,5,11,24,56,115,221]
    rows=[l.split('\t') for l in Path(sys.argv[1]).read_text().splitlines()]
    assert len(rows)==len(set(int(r[0]) for r in rows))==436
    assert {int(r[0]) for r in rows}==set(masks)
    assert Counter(r[1] for r in rows)=={'trivial':96,'verified':340}
    for r in rows:
        assert len(r)==8
        if r[1]=='verified':
            assert re.fullmatch(r'VERIFIED RUP UNSAT: \d+ additions, \d+ hints, \d+ deletions',r[6])
    print('436-case manifest completeness verified')
    print(Counter((int(r[0]).bit_count(),r[1]) for r in rows))
    print('deterministic manifest SHA256:',hashlib.sha256(('\n'.join(sorted('\t'.join(r[:-1]) for r in rows))+'\n').encode()).hexdigest())
