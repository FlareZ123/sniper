from collections import defaultdict, Counter
from itertools import combinations
from math import comb
import random


def subsets_in_range(items, lo, hi):
    """Yield subsets of (edge, positive weight) with sum in [lo,hi]."""
    if hi<0:return
    items=sorted(items,key=lambda ew:ew[1],reverse=True)
    suff=[0]*(len(items)+1)
    for i in range(len(items)-1,-1,-1):suff[i]=suff[i+1]+items[i][1]
    def go(i,total,chosen):
        if total>hi or total+suff[i]<lo:return
        if i==len(items):
            yield frozenset(chosen),total;return
        e,w=items[i]
        yield from go(i+1,total,chosen)
        chosen.append(e);yield from go(i+1,total+w,chosen);chosen.pop()
    yield from go(0,0,[])


def path_forest(edges):
    deg=Counter(v for e in edges for v in e)
    if max(deg.values(),default=0)>2:return False
    par={}
    def root(v):
        while v in par:v=par[v]
        return v
    for a,b in edges:
        x,y=root(a),root(b)
        if x==y:return False
        par[x]=y
    return True


def certify(runs):
    """Return (True,None) if the first-two-event equations rule out every
    nonreversal equal-census competitor; otherwise return a necessary resonance,
    NOT a collision. Target runs must be pairwise distinct and >=2."""
    N=len(runs);assert N%2==0 and N>=2 and len(set(runs))==N and min(runs)>=2
    V=set(runs);E={tuple(sorted(x)) for x in zip(runs,runs[1:])}
    groups=defaultdict(list)
    for a,b in combinations(sorted(V),2):groups[a+b].append((a,b))
    for s,ps in sorted(groups.items()):
        base={e for e in E if sum(e)<s};nexts=groups.get(s+1,[])
        remain=N-sum(v<s for v in V)
        es0={e for e in ps if e in E};es1={e for e in nexts if e in E}
        E0=sum(comb(s,a) for a,b in es0);B0=sum(comb(s+2,a+1) for a,b in es0)
        E1=sum(comb(s+1,a) for a,b in es1)
        ms0=int(s in V);ms10=int(s+1 in V)
        for fs0,F0 in subsets_in_range([(e,comb(s,e[0])) for e in ps],E0-ms0,E0-ms0+remain):
            if fs0==es0:continue
            ms=ms0+F0-E0
            if not path_forest(base|fs0):continue
            B1=sum(comb(s+2,a+1) for a,b in fs0)
            lo=E1-ms10-B0+B1;hi=lo+remain-ms
            for fs1,F1 in subsets_in_range([(e,comb(s+1,e[0])) for e in nexts],lo,hi):
                ms1=ms10+B0-B1+F1-E1
                assert 0<=ms1<=remain-ms
                if not path_forest(base|fs0|fs1):continue
                return False,(s,sorted(es0),sorted(fs0),sorted(es1),sorted(fs1),ms,ms1,remain)
    return True,None


def test():
    rng=random.Random(23)
    for r in range(2,13):
        counts=[0,0];ex=None
        for _ in range(100):
            a=list(range(2,2*r+2));rng.shuffle(a)
            ok,info=certify(a);counts[not ok]+=1
            if not ok and ex is None:ex=(a,info)
        print('consecutive r',r,counts,'first unresolved',ex,flush=True)
    for r in [5,10,20,30]:
        counts=[0,0];ex=None
        for _ in range(100):
            a=rng.sample(range(2,10*r+2),2*r);rng.shuffle(a)
            ok,info=certify(a);counts[not ok]+=1
            if not ok and ex is None:ex=(a,info)
        print('random r',r,counts,'first unresolved',ex,flush=True)
    # Wide-spread even Sidon class, and a weak-Sidon family with huge disparity.
    for r in [2,3,5,8]:
        a=[2*4**i for i in range(2*r)];rng.shuffle(a)
        # avoid huge comb values: only verify criterion pair-sum isolation here
        sums=[x+y for x,y in combinations(a,2)]
        assert len(set(sums))==len(sums) and not any(s+1 in set(sums) for s in sums)
    print('wide-spread isolated-sum criterion: 4 examples',flush=True)

if __name__=='__main__':test()
