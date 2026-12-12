#!/usr/bin/env python3
"""Literal independent oracle: verify every grouped row and the optimized summary."""
from itertools import permutations, product, combinations
from collections import defaultdict, Counter
from math import ceil
from pathlib import Path
import subprocess, random, re, sys, os

# Explicit literal successors, distinct physical positions, arrival before release.
def literal(n,t,cap):
    g=tuple(j for j,c in enumerate(cap) for _ in range(c))
    Q=[q for p in range(t+1) for q in permutations(range(n),p)]
    groups=defaultdict(list)
    for q in Q:
        k=tuple(g[x] for x in q)
        counter=Counter()
        for p in range(n):
            v=next((x for x in range(p,-1,-1) if x not in q),None)
            if v is not None:
                z=q[1:] if len(q)==t else q
                counter[tuple(g[x] for x in z+(v,))]+=1
        R=next(x for x in range(n) if x not in q)
        groups[k].append((R,counter))
    return groups,len(Q)

def row(q,f,cap,t):
    c=Counter(q);tail=q[1:] if len(q)==t else q
    v=0;z=0
    for j,g in enumerate(cap):
        if c[j]==g:z+=g*v
        else:
            w=f[tail+(j,)]
            z+=g*w+c[j]*min(0,v-w);v=w
    return z

def verify_one(n,t,cap,a,b,sign,CAP,exe,H=8):
    groups,N=literal(n,t,cap)
    scale=CAP//max(a,abs(a-b*t));assert scale>0
    f={q:min(sign*scale*(a-b*R) for R,_ in v) for q,v in groups.items()}
    # The grouped initial bound is attained because the extremal leading run fits.
    for q in f:
        c=Counter(q);R=0;j=0
        while c[j]==cap[j]:R+=cap[j];j+=1
        if sign>0:R+=c[j]
        assert f[q]==sign*scale*(a-b*R)
    rng=random.Random(12345)
    # Arbitrary signed values exercise the shared minimizer, not only hazard scores.
    for _ in range(2):
        z={q:rng.randrange(-1000,1001) for q in groups}
        for q,cs in groups.items():
            assert row(q,z,cap,t)==min(sum(z[w]*k for w,k in v.items()) for _,v in cs)
    # C++ iterates on exact grouped minima; independent physical min at every step.
    cmd=[exe,str(t),str(H),str(sign),str(a),str(b),str(H+1),*map(str,cap)]
    p=subprocess.run(cmd,capture_output=True,text=True,check=True,env={**os.environ,'OMP_NUM_THREADS':'1'})
    lines=[dict((k,int(v))for k,v in re.findall(r'(\w+)=(-?\d+)',x)) for x in p.stdout.splitlines()]
    assert len(lines)==H+1 and lines[0]['empty']==f[()] and lines[0]['max']==max(map(abs,f.values()))
    assert int(re.search(r'state=(\d+)',p.stderr)[1])==sum(len(q)==t for q in groups)
    for h in range(1,H+1):
        d=max(1,(n*max(map(abs,f.values()))+CAP-1)//CAP)
        f={q:min(sum(f[w]*k for w,k in v.items()) for _,v in cs)//d for q,cs in groups.items()}
        x=lines[h]
        assert x['divisor']==d and x['min']==min(f.values()) and x['max']==max(map(abs,f.values())) and x['empty']==f[()],(n,t,cap,a,b,sign,h,x)
    return len(groups),N

def main():
    rng=random.Random(20261212);cnt=G=N=0
    for n in range(2,8):
        for t in range(1,min(4,n-1)+1):
            for k in range(6):
                cuts=[0]+sorted(rng.sample(range(1,n),rng.randrange(n)))+[n]
                cap=tuple(b-a for a,b in zip(cuts,cuts[1:]))
                a,b=rng.randrange(1,21),rng.randrange(1,21)
                for sign in (-1,1):
                    for exe,CAP in [('./hazard32',2147483640),('./hazard16',32760)]:
                        g,z=verify_one(n,t,cap,a,b,sign,CAP,exe)
                        cnt+=1;G+=g;N+=z
    print(f'PASS {cnt} integer-iteration cases; {G} projected, {N} literal states per iteration; both signs and precisions')
if __name__=='__main__':main()
