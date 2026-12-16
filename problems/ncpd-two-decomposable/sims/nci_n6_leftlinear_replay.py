#!/usr/bin/env python3
"""Certify all six-coordinate downsets; uses recorded exact fallback paths."""
import json,sys
from pathlib import Path
from collections import Counter
from ncpd_2decomp_construct_agent16 import mobius,subfaces
from nci_n6_leftlinear import solve
F=json.loads(Path(__file__).with_name('nci_n6_fallback.json').read_text())

def replay(I,seq,mode):
    mu=mobius(I)
    if mode=='zero-free':assert all(mu.values()) and not seq;return
    U=I
    if mode=='residual':
        assert mu[0]
        Z=[z for z,v in mu.items() if not v]
        U=frozenset(x for x in I if any(z&x==z for z in Z))
    assert Counter(seq)==Counter({y:abs(v) for y,v in mu.items() if v and y in U})
    A=frozenset()
    for y in seq:
        assert mu[y]
        D=subfaces(y)&U
        if mu[y]>0:assert not A&D;A=A|D
        else:assert D<=A;A=A-D
    assert A==U

if __name__=='__main__':
    C=Counter();seen=set();fallback=set()
    for m in map(int,sys.stdin):
        assert m not in seen;seen.add(m)
        I=frozenset(i for i in range(64) if m>>i&1)
        assert all(subfaces(x)<=I for x in I)
        if str(m) in F:
            mode,seq=F[str(m)];replay(I,seq,mode);C[mode]+=1;fallback.add(str(m))
        else:
            assert solve(I,10000)[0],m;C['direct']+=1
    assert len(seen)==16353 and fallback==set(F)
    assert C=={'direct':16275,'zero-free':19,'shuffled':23,'reverse':4,'residual':30,'hard explicit':2}
    print('all reps',len(seen),'PASS',dict(C))
