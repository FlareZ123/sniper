"""Finite diagnostics only for the all-n Lean/analytic alignment theorem."""
from collections import deque
from functools import lru_cache
from itertools import permutations, product
from random import Random

@lru_cache(None)
def moves(n,q,p):
    todo=deque([(q,0)]); seen={q}; out={}
    while todo:
        q,k=todo.popleft()
        v=set(range(1,n+1))-{x for a,x in q}
        eligible=[x for x in v if x>=p]
        if eligible:
            out.setdefault(((p,min(eligible)),*q)[:2],k)
            continue
        for i,(a,x) in enumerate(q):
            for f in v:
                if f>=a:
                    r=q[:i]+((a,f),)+q[i+1:]
                    if r not in seen:
                        seen.add(r);todo.append((r,k+1))
    return out

def ordinary(n,q,p):
    v=[x for x in range(p,n+1) if x not in {x for a,x in q}]
    return ((p,v[0]),*q)[:2] if v else None

def swap(n,x): return 2*n-1-x if x>=n-1 else x

def budget(n,q,c):
    if q==c:return 0
    if q==tuple((a,swap(n,x)) for a,x in c):return 1
    return 2

def assignments(n,prefs):
    return [tuple(zip(prefs,s)) for s in permutations(range(1,n+1),len(prefs)) if all(a<=x for a,x in zip(prefs,s))]

def check_local(n):
    total=0
    for a,b in product(range(1,n+1),repeat=2):
        qs=assignments(n,(a,b))
        for q,c in product(qs,repeat=2):
            for p in range(1,n+1):
                C=ordinary(n,c,p)
                if C is None:continue
                assert any(k+budget(n,Q,C)<=budget(n,q,c) for Q,k in moves(n,q,p).items()),(n,q,c,p)
                total+=1
    return total

def offline(n,q,w):
    d={q:0}
    for p in w:
        e={}
        for Q,k in d.items():
            for R,l in moves(n,Q,p).items():e[R]=min(e.get(R,10**9),k+l)
        d=e
        if not d:return None
    return min(d.values())

def online(n,w):
    q=(); h=[]; chosen=None; spent=0; credit=2; epochs=0
    for p in w:
        if len(q)<2:
            q=ordinary(n,q,p)
            if q is None:return None
            continue
        if not h:
            h=[(i,c) for i,c in enumerate(assignments(n,tuple(a for a,x in q)))]
            chosen=None
        # Remember each surviving hypothesis' old state while advancing it.
        live=[(i,c,C) for i,c in h if (C:=ordinary(n,c,p)) is not None]
        outcomes=moves(n,q,p)
        if not outcomes:return None
        if not live:
            q,k=min(outcomes.items(),key=lambda z:(z[1],z[0]));spent+=k
            assert k<=2
            h=[]; chosen=None; epochs+=1
            continue
        if chosen not in {i for i,c,C in live}:
            chosen=live[0][0];credit=2
        _,c,C=next(z for z in live if z[0]==chosen)
        assert budget(n,q,c)<=credit
        q,k=min(((Q,k) for Q,k in outcomes.items() if k+budget(n,Q,C)<=credit),key=lambda z:(z[1]+budget(n,z[0],C),z[1],z[0]))
        credit-=k;spent+=k
        h=[(i,C) for i,c,C in live]
    return spent,epochs

if __name__=='__main__':
    total=sum(check_local(n) for n in range(3,10))
    print('local budget checks',total)
    for n in range(3,20):
        r=n-3; q=((r+1,r+1),(r+1,r+2)); c=((r+1,r+2),(r+1,r+3)); w=(r+1,r+3,r+2)
        assert offline(n,q,w)==2 and offline(n,c,w)==0
    rng=Random(57); cases=0
    for n in range(3,9):
        for i in range(250):
            w=[rng.randint(1,n) for j in range(rng.randint(1,80))]
            opt=offline(n,(),w); out=online(n,w)
            assert (out is None)==(opt is None)
            if opt is not None:
                cost,e=out;N=n*(n-1)
                assert e<=opt and cost<=(2*N+2)*opt+2*N and cost<=(4*N+2)*opt
            cases+=1
    print('sharp witnesses 17; online/offline comparisons',cases,'PASS')
