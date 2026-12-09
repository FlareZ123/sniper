#!/usr/bin/env python3
"""Exhaust displacement images and certify the sufficient affine-slice criterion."""
import itertools,sys,collections,math,time
from semicross_curve_certificates import orthomorphisms

def mask(xs):return sum(1<<x for x in set(xs))
def affine_orbit(S,p):
    return {mask((a*x+b)%p for x in S) for a in range(1,p) for b in range(p)}
def analyze(p):
    D=(p+3)//2;A=tuple(range(1,p-1));Hs=list(orthomorphisms(p));dist={};bad={a:set() for a in A};st=time.time()
    print('normalized mappings',len(Hs),flush=True)
    for a in A:
        ds=set();d=p
        for h in Hs:
            ct=collections.Counter((y-a*x)%p for x,y in enumerate(h));mx=max(ct.values())
            if mx<p:d=min(d,p-mx)
            if 1<len(ct)<D:ds.add(tuple(sorted(ct)))
        dist[a]=d
        for E in ds:bad[a].update(affine_orbit(E,p))
        print('slope',a,'min_dist',d,'displacement sets',len(ds),'affine masks',len(bad[a]),flush=True)
    good=[]
    for r in range(1,min(D,len(A)+1)):
        counts=0;best=None
        for R in itertools.combinations(A,r):
            rm=mask(R)
            if any(any(m&rm==m for m in bad[a]) for a in A if a not in R):continue
            counts+=1;bound=p**r*math.prod(dist[a] for a in A if a not in R)
            if best is None or bound>best[0]:best=(bound,R)
            good.append((bound,R))
        print('r',r,'rigid subsets',counts,'best',best,flush=True)
    print('best',max(good),'dist',dist,'sec',time.time()-st,flush=True)
if __name__=='__main__':analyze(int(sys.argv[1]))
