#!/usr/bin/env python3
"""400 exact finite diagnostics of the odd-support permutation reduction."""
import random
from itertools import product
from importlib.machinery import SourceFileLoader
from pathlib import Path
base=SourceFileLoader("shear_check",str(Path(__file__).with_name("shear-dominance-agent35.py"))).load_module()
apply,bases,parity,mul=base.apply,base.bases,base.parity,base.mul
rng=random.Random(3501241)
def field_block(k,poly,t):
    q=1<<k
    return tuple(a|(b<<k)|((mul(a,b,k,poly)^t)<<(2*k)) for a in range(q) for b in range(q))
def linear_random(n,r):
    return tuple(rng.randrange(1<<r) for _ in range(n))
def main():
    for _ in range(400):
        r=rng.choice([1,2,3]); n=rng.choice([2,3,4]); m=rng.randrange(1,6)
        k=m.bit_length(); q=1<<k; poly={1:3,2:7,3:11}[k]
        odd=[v for v in range(1,1<<n) if parity(v)]
        rows=[(rng.choice(odd),rng.randrange(1<<r)) for _ in range(m)]
        f0=linear_random(n,r); fp=linear_random(3*k,r); C=rng.choice(list(bases(r)))
        score=0
        for j,(v,c) in enumerate(rows):
            score+=sum((apply(f0,v)^apply(fp,p)^apply(C,u)^u)==c
                       for p in field_block(k,poly,j) for u in range(1<<r))
        best=max(sum((apply(f0,v)^h)==c for v,c in rows) for h in range(1<<r))
        scale=(1<<r)*q*q
        assert q*score<=q*scale*best+m*scale
        opt=max(sum(apply(a,v)==c for v,c in rows) for a in product(range(1<<r),repeat=n))
        assert score<scale*(opt+1)
        pairs=[((u,v,p),(u^(c|(1<<r)),v,p)) for j,(v,c) in enumerate(rows)
               for p in field_block(k,poly,j) for u in range(1<<(r+1))]
        xs={x for x,y in pairs}; ys={y for x,y in pairs}
        assert len(xs)==len(pairs)==len(ys) and xs==ys and all(x!=y and parity(x[1]) for x,y in pairs)
    print("400 exact permutation-rank diagnostics passed")
if __name__=="__main__": main()
