#!/usr/bin/env python3
"""Exact grouped-anchor replacement checks; standard library only."""
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location("robust_oracle",Path(__file__).with_name("robust-bond-check-agent41.py"))
_module=importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_module)
oracle=_module.oracle
from itertools import combinations
from random import Random
from collections import Counter

def case(rng, mult, k, trial):
    p=len(mult); b=sum(mult); L=b-min(mult)
    nw=2*p-1
    m=max(1,(L+nw-2)//(nw-1))
    be=[e for e in combinations(range(nw),2) for _ in range(m)]
    ports=rng.sample(range(nw),p); nb=nw
    endpoints=[]
    for i,d in enumerate(mult):
        if rng.randrange(3)==0 and p<=3:
            be.extend([(ports[i],nb)]*d)
            endpoints.append([nb]*d); nb+=1
        else:
            endpoints.append([ports[i]]+[rng.randrange(nw) for _ in range(d-1)])
    na=k+(rng.randrange(2) if k<=6 else 0)
    density=[.10,.25,.45,.65,.90][trial%5]
    ae=[(i-1,i) for i in range(1,na)]
    for i,j in combinations(range(na),2):
        if rng.random()<density: ae.append((i,j))
        if rng.random()<density/3: ae.append((i,j))
    anchors=rng.sample(range(na),p)
    e=ae+[(na+u,na+v) for u,v in be]+[(a,na+z) for a,ls in zip(anchors,endpoints) for z in ls]
    M=max(mult)
    gadget=[(i,j) for i,j in combinations(range(2*p-1),2) for _ in range(M if j<p else 1)]
    f=ae+[(na+u,na+v) for u,v in gadget]+[(a,na+i) for i,(a,d) in enumerate(zip(anchors,mult)) for _ in range(d)]
    a=(1<<na)-1
    x=oracle(na+nb,e,k,a);y=oracle(na+2*p-1,f,k,a);z=oracle(na+2*p-1,f,k)
    assert x==y==z,(mult,k,na,nb,e,x,y,z)
    return x, oracle(na,ae,k)

def main():
    rng=Random(412009)
    for mult,k,n in [((1,3),5,60),((2,2),5,60),((1,1,2),5,100),((1,2,2),6,60),((1,1,3),6,60),((2,2,2),7,30),((1,1,1,2),7,12)]:
        stat=Counter()
        for t in range(n):
            x,a=case(rng,mult,k,t)
            stat['YES' if x else 'NO']+=1
            if x and not a: stat['genuine lift']+=1
        print(mult,k,dict(stat),flush=True)
    print('All grouped-anchor comparisons passed.')
if __name__=='__main__':main()
