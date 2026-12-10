#!/usr/bin/env python3
"""Exact replay of three alternating identities for eight-prefix nonhooks."""
import collections as co, itertools as it, math, gzip, base64, json
import numpy as np
from nonhook8_verify52 import character_rows, full_groups, localpart
from eight_alt_data52 import DATA

def sign(s):return (-1)**sum(x>y for i,x in enumerate(s) for y in s[i+1:])
def act(v,g):return tuple(sorted((a[0],)+tuple(a[1+i] for i in g) for a in v))

def verify(rec):
    mu,n,d,L,base,blocks,prefix,certs=rec;z=(0,)*d;one=(1,)+z
    G=[(sum((tuple(b[x] for x in p) for b,p in zip(blocks,pp)),()),math.prod(sign(p) for p in pp)) for pp in it.product(*(list(it.permutations(range(len(b)))) for b in blocks))]
    v0=tuple(sorted([tuple([a]+[0]*d) for a in prefix]+[(a,)+tuple(int(i==j) for j in range(d)) for i,a in enumerate(base)]))
    assert sum(base)+sum(prefix)==n and len(base)+len(prefix)==L
    assert sorted(sum((tuple(b) for b in blocks),()))==list(range(d))
    target=co.Counter()
    for g,s in G:target[act(v0,g)]+=s
    assert len(target)==len(G) and all(abs(x)==1 for x in target.values())
    def drop(v):
        if len(v)<L:return True
        if len(v)!=L:return False
        if not prefix:return any((a,)+z in v for a in (1,2,3))
        return v.count(one)>=2 or (one in v and any((a,)+z in v for a in (2,3)))
    rows=character_rows(tuple(mu),{t for den,cert in certs for (ar,rho,t),w in cert});gcd=0
    for den,cert in certs:
        out=co.Counter()
        for (ar,rho,t),w in cert:
            ar=tuple(map(tuple,ar));rho=tuple(map(tuple,rho))
            assert len(ar)==8 and all(len(a)==d+1 and a[0]>=1 and min(a)>=0 for a in ar+rho)
            assert tuple(map(sum,zip(*(ar+rho))))==(n,)+(1,)*d
            keys,ids=full_groups(ar);r=np.zeros(len(keys),np.int64);np.add.at(r,ids,rows[t])
            for i,c in enumerate(r):
                if not c:continue
                v=tuple(sorted(keys[i]+rho))
                if drop(v):continue
                # Explicit expansion: no orbit-compression assumptions in replay.
                for g,s in G:out[act(v,g)]+=int(c)*w*s
        assert {v:c for v,c in out.items() if c}=={v:den*c for v,c in target.items()}
        gcd=math.gcd(gcd,den)
        print('PASS',mu,'length',L,'multiplier',den,'base rows',len(cert),'relabelled rows',len(cert)*len(G),'target terms',len(target),flush=True)
    assert localpart(gcd)==1
    print('PASS localized gcd',gcd,flush=True)
if __name__=='__main__':
    for rec in json.loads(gzip.decompress(base64.b64decode(DATA))):verify(rec)
