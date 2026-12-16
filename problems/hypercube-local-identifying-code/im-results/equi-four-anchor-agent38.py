#!/usr/bin/env python3
"""Exact Q10: if alpha=4 and all independent quartets are equilateral,
then tau<=7. Search emits witnesses; independent verifier checks all leaves.
Run python3 equi-four-anchor-agent38.py (no external packages)."""
from itertools import combinations
from functools import lru_cache
import json, hashlib

def ids(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask^=bit

def dist(x,y): return (x^y).bit_count()

def cases():
    for t,A in enumerate(((0,15,51,60),(0,15,51,85),(0,15,51,195))):
        W=list(A)
        for v in range(1024):
            if v.bit_count()%2 or v in A: continue
            ds=[dist(v,a) for a in A]
            near=sum(d<=2 for d in ds)
            if near and (near>1 or ds.count(4)==3): W.append(v)
        yield t,W

def make_balls(W):
    return {y:sum(1<<i for i,w in enumerate(W) if dist(y,w)==1)
            for y in range(1024) if y.bit_count()%2}

def search(W):
    n=len(W); balls=make_balls(W)
    unique={B:y for y,B in balls.items() if B}
    maximal=[(B,y) for B,y in unique.items() if not any(B!=C and B&C==B for C in unique)]
    incident=[[(B,y) for B,y in maximal if B>>i&1] for i in range(n)]
    indep=[sum(1<<j for j in range(n) if dist(W[i],W[j])>=4) for i in range(n)]
    forbid=[[] for _ in W]
    def record(F):
        for i in ids(F): forbid[i].append(F^(1<<i))
    for i,j,k,l in combinations(range(n),4):
        if not (indep[i]>>j&1 and indep[i]>>k&1 and indep[i]>>l&1 and indep[j]>>k&1 and indep[j]>>l&1 and indep[k]>>l&1): continue
        F=(1<<i)|(1<<j)|(1<<k)|(1<<l)
        if any(dist(W[x],W[y])>4 for x,y in combinations((i,j,k,l),2)): record(F)
        else:
            for m in ids(indep[i]&indep[j]&indep[k]&indep[l]&~((1<<(l+1))-1)):
                record(F|(1<<m))
    @lru_cache(None)
    def cover(S,k):
        if not S:return ()
        if k==0:return None
        if S.bit_count()<=k:return tuple(incident[i][0][1] for i in ids(S))
        mx=max((B&S).bit_count() for B,_ in maximal)
        if mx*k<S.bit_count():return None
        opts=min(([(B&S,y) for B,y in incident[i] if (B&S).bit_count()+mx*(k-1)>=S.bit_count()] for i in ids(S)),key=len)
        for B,y in sorted(opts,key=lambda x:(-x[0].bit_count(),x[0])):
            rem=cover(S&~B,k-1)
            if rem is not None:return (y,)+rem
        return None
    def greedy(S):
        out=[]
        while S and len(out)<7:
            B,y=max(maximal,key=lambda x:(x[0]&S).bit_count());S&=~B;out.append(y)
        return None if S else tuple(out)
    def visit(S,P):
        fs=[]
        for i in list(ids(P)):
            for f in forbid[i]:
                if f&S==f:
                    P^=1<<i;fs.append([i,f]);break
        C=greedy(S|P)
        if C is None:C=cover(S|P,7)
        if C is not None: return ['F',fs,['C',list(C)]]
        assert P,('counterexample',list(W[i] for i in ids(S)))
        def score(i):
            return sum(1000 if (f&P).bit_count()==1 else 20 if (f&P).bit_count()==2 else 1 for f in forbid[i] if not f&~(S|P))
        i=max(ids(P),key=score);b=1<<i
        return ['F',fs,['B',i,visit(S|b,P^b),visit(S,P^b)]]
    return visit(15,((1<<n)-1)^15)

def verify(W,tree):
    """Does not invoke search, greedy, or cover solver."""
    balls=make_balls(W); n=len(W); stats={'nodes':0,'cover':0,'forbidden':0}
    def req(p):
        if not p:raise ValueError('invalid witness')
    def walk(S,P,T):
        stats['nodes']+=1
        if T[0]=='F':
            for i,f in T[1]:
                req(0<=i<n and P>>i&1 and f>=0 and f&S==f)
                z=[W[i]]+[W[j] for j in ids(f)]
                ds=[dist(x,y) for x,y in combinations(z,2)]
                req(len(z) in (4,5) and min(ds)>=4 and (len(z)==5 or max(ds)>4))
                P^=1<<i;stats['forbidden']+=1
            T=T[2]
        if T[0]=='C':
            centers=T[1];req(len(centers)<=7 and all(y in balls for y in centers))
            U=0
            for y in centers:U|=balls[y]
            req(not (S|P)&~U);stats['cover']+=1
        elif T[0]=='B':
            i=T[1];req(0<=i<n and P>>i&1);b=1<<i
            walk(S|b,P^b,T[2]);walk(S,P^b,T[3])
        else:raise ValueError('invalid operation')
    walk(15,((1<<n)-1)^15,tree)
    req(stats['nodes']==2*stats['cover']-1)
    return stats

if __name__=='__main__':
    for t,W in cases():
        T=search(W);raw=json.dumps(T,separators=(',',':')).encode()
        print(json.dumps({'case':t,'universe':len(W),'sha256':hashlib.sha256(raw).hexdigest(),**verify(W,T)}))
