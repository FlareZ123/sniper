#!/usr/bin/env python3
"""Exact replay of the (5,3) mixed-difference identity over Z[1/8!]."""
import collections as co, math, gzip, base64, json
from fractions import Fraction as Q
import numpy as np
from nonhook8_verify52 import character_rows, full_groups, localpart, add
from eight_53_mixed_data52 import DATA

def main():
    patterns,certs=json.loads(gzip.decompress(base64.b64decode(DATA)))
    one=(1,0,0,0,0)
    def v(s):return tuple(sorted([one]+[(a,)+tuple(int(i==j) for j in range(4)) for i,a in enumerate(s)]))
    target={v((3,2,1,2)):1,v((2,3,1,2)):-1,v((3,2,2,1)):-1,v((2,3,2,1)):1}
    def drop(v):return len(v)<5 or len(v)==5 and (v.count(one)>=2 or (one in v and any((a,0,0,0,0) in v for a in (2,3))))
    rows=character_rows((5,3),{t for d,tags in certs for i,t in tags})
    ids={v:j for j,v in enumerate(target)};raw={}
    for i,(ar,rho) in enumerate(patterns):
        ar=tuple(map(tuple,ar));rho=tuple(map(tuple,rho))
        assert len(ar)==8 and all(len(a)==5 and a[0]>=1 and min(a)>=0 for a in ar+rho)
        assert tuple(map(sum,zip(*(ar+rho))))==(9,1,1,1,1)
        keys,g=full_groups(ar);keys=[tuple(sorted(v+rho)) for v in keys]
        keep={j:ids.setdefault(v,len(ids)) for j,v in enumerate(keys) if not drop(v)}
        for t in {t for d,tags in certs for j,t in tags if j==i}:
            r=np.zeros(len(keys),np.int64);np.add.at(r,g,rows[t]);raw[i,t]={u:int(r[j]) for j,u in keep.items() if r[j]}
    tv={ids[v]:Q(c) for v,c in target.items()};g=0
    for expected,tags in certs:
        basis={};tags=list(map(tuple,tags))
        for i,tag in enumerate(tags):
            a={u:Q(x) for u,x in raw[tag].items()};w={i:Q(1)}
            while a:
                u=max(a);x=a[u]
                if u not in basis:
                    basis[u]=({j:v/x for j,v in a.items()},{j:v/x for j,v in w.items()});break
                b,c=basis[u];add(a,b,-x);add(w,c,-x)
        z=tv.copy();ww={}
        while z:
            u=max(z);x=z[u];b,c=basis[u];add(z,b,-x);add(ww,c,x)
        den=math.lcm(*(x.denominator for x in ww.values()));assert den==expected
        out={}
        for i,x in ww.items():add(out,raw[tags[i]],int(x*den))
        assert out=={ids[v]:c*den for v,c in target.items()}
        g=math.gcd(g,den)
        print('PASS mixed identity',den,'weighted rows',len(ww),flush=True)
    assert localpart(g)==1
    print('PASS localized gcd',g,'patterns',len(patterns),'projected columns',len(ids),flush=True)
if __name__=='__main__':main()
