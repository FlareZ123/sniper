#!/usr/bin/env python3
"""Exact short-tile construction and verification. No solver dependencies."""
import argparse
import itertools
import random

def blocks():
    out = {}
    for b in range(3,10):
        E = set([-1,0]+list(range(2,b-1))+[b+1])
        out[b] = [p for p in itertools.permutations(range(b))
                  if {2*x-i for i,x in enumerate(p)} == E]
    return out

def candidate(N, rng, lib):
    r=[]
    while len(r)<N:
        a=len(r)
        b=rng.choice([s for s in lib if s<=N-a and N-a-s not in (1,2)])
        r.extend(a+x for x in rng.choice(lib[b]))
    return [N+2]+[2*x+3 for x in r]

def single_cycle(f):
    L=len(f); x=0; seen=set()
    while x not in seen:
        seen.add(x);x=f[x]%L
    return x==0 and len(seen)==L

def verify(h,f):
    n=2*h-1; L=n-2; B=[0,1]+list(range(2,L,2))
    I=sorted(set(range(L))-set(B))
    assert len(f)==L and sorted(f)==sorted(I+[L+s for s in B])
    assert sorted(y-x for x,y in enumerate(f))==sorted(set(range(1,n+1))-{3,L})
    paths={};pi={}
    for s in B:
        x=s;path=[]
        while x<L:
            y=f[x];assert y>x;path.append(y-x);x=y
        assert x-L in B
        paths[s]=path;pi[s]=x-L
    assert set(pi.values())==set(B)
    cycle=[0];x=pi[0]
    while x!=0:
        assert x not in cycle;cycle.append(x);x=pi[x]
    assert len(cycle)==h
    W=h*n;all_joints=set()
    for s in B:
        x=s;t=s;row=[]
        for _ in range(h):
            for d in paths[t]:
                assert x%W not in all_joints
                all_joints.add(x%W);row.append(d);x+=d
            t=pi[t]
        assert x==h*L+s and t==s
        for d in ([L,3] if s==1 else [3,L]):
            assert x%W not in all_joints
            all_joints.add(x%W);row.append(d);x+=d
        assert x==W+s and sorted(row)==list(range(1,n+1))
    assert len(all_joints)==W

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--stop',type=int,default=201)
    ap.add_argument('--attempts',type=int,default=1000)
    a=ap.parse_args();rng=random.Random(23);lib=blocks()
    verify(4,[7,5,3,9,6])
    verify(5,[5,3,8,11,13,9,7])
    successes=0;worst=0;miss=[]
    for h in range(5,a.stop+1):
        for t in range(a.attempts):
            f=candidate(2*(h-2),rng,lib)
            if single_cycle(f):
                verify(h,f);successes+=1;worst=max(worst,t+1)
                break
        else:miss.append(h)
    print("Verified",successes,"block constructions; maximum attempts",worst,"misses",miss)
    print("Literal short tiles at h=4,5 verified.")
    if a.stop==201 and a.attempts==1000:
        assert successes==196 and miss==[5] and worst==719

if __name__=="__main__":
    main()
