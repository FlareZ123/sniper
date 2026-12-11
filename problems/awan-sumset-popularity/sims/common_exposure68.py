#!/usr/bin/env python3
"""Exact finite common-exposure diagnostics; sampling is not a proof."""
import argparse, itertools, math, random
from collections import Counter

def det(p,q): return p[0]*q[1]-p[1]*q[0]
def cross(p,q):
    return p[1]*q[2]-p[2]*q[1],p[2]*q[0]-p[0]*q[2],p[0]*q[1]-p[1]*q[0]
def weight(d): return sum(max(0,x) for x in d)
def directions(u,v,h):
    D=max(map(abs,cross(u[:3],v[:3])))
    R=2*(h+1)*max(map(abs,v))//D; S=2*(h+1)*max(map(abs,u))//D
    return [(a,b,d) for a in range(-R,R+1) for b in range(-S,S+1)
            if (a>0 or a==0 and b>0) and math.gcd(a,b)==1
            for d in [tuple(a*x+b*y for x,y in zip(u,v))] if weight(d)<=h+1]
def generic(ds):
    for i in range(4):
        vals=[abs(d[i]) for _,_,d in ds]
        if 0 in vals or len(set(vals))!=len(vals): return False
    return True
def exposed(h,ds,literal=False):
    E={}
    for i in range(4):
        others=[j for j in range(4) if j!=i]
        D=[(a*s,b*s,tuple(max(0,s*d[j]) for j in others))
           for a,b,d in ds for s in [-1 if d[i]>0 else 1]]
        for j in range(3):
            l,r=[z for z in range(3) if z!=j]
            out=E[i,others[j]]=set()
            if literal:
                for x in range(h+2):
                    for y in range(h+2-x):
                        z=h+1-x-y
                        if z<=0: continue
                        eligible=[(d[j],a,b) for a,b,d in D if d[l]<=x and d[r]<=y]
                        if eligible:
                            threshold,a,b=min(eligible)
                            if threshold==z: out.add((a,b))
                continue
            for a,b,d in D:
                z=d[j]
                if z<=0: continue
                H=h+1-z; L,R=d[l],H-d[r]
                if L>R: continue
                intervals=sorted((e[l],H-e[r]) for _,_,e in D
                                 if e[j]<z and e[l]+e[r]<=H)
                for left,right in intervals:
                    if right<L: continue
                    if left>L: break
                    L=right+1
                    if L>R: break
                if L<=R: out.add((a,b))
    return E
def run(h,trials,seed):
    rng=random.Random(seed);stats=Counter(); checks=0;example=None
    for _ in range(trials):
        u=tuple(rng.randint(-h,h) for _ in range(3));u+=(-sum(u),)
        v=tuple(rng.randint(-h,h) for _ in range(3));v+=(-sum(v),)
        if max(weight(u),weight(v))>h: continue
        normal=cross(u[:3],v[:3])
        if math.gcd(*normal)!=1 or len(set(normal+(0,)))!=4: continue
        ds=directions(u,v,h)
        if not generic(ds): continue
        E=exposed(h,ds)
        if checks<100:
            assert E==exposed(h,ds,literal=True)
            checks+=1
        A=sorted((d for d in ds if weight(d[2])<=h),key=lambda d:(weight(d[2]),d))
        p,q=A[0][:2],A[1][:2]
        common=any(any(det(r,s) for r,s in itertools.combinations(S,2)) for S in E.values())
        shortest=any(any(det(p,r)==0 for r in S) and any(det(q,r)==0 for r in S) for S in E.values())
        stats[len(A),common,shortest]+=1
        if not shortest and common and example is None: example=(u,v,normal,A,E)
        if not common:
            print("COUNTEREXAMPLE to conjecture:",u,v,normal,A,E)
            break
    print("h, trials, seed:",h,trials,seed)
    print("generic samples:",sum(stats.values()),"literal cross-checks:",checks)
    print("by (active classes, common exposure, shortest-pair exposure):",sorted(stats.items()))
    if example is not None: print("shortest-pair counterexample:",example)
    return stats
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--h",type=int,default=40)
    p.add_argument("--trials",type=int,default=100000)
    p.add_argument("--seed",type=int,default=222)
    a=p.parse_args();run(a.h,a.trials,a.seed)
