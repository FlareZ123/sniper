#!/usr/bin/env python3
"""Exact common exterior-difference cut certificate for H5[2], no solver."""
from higher_tail_pair55 import g,score,typ
from functools import lru_cache
from collections import defaultdict,Counter

def sp_add(C,R,w):
    seen=set(R);q=[]
    def push(u,v):
        if u.startswith(v):r=u[len(v):]
        elif v.startswith(u):r=v[len(u):]
        else:return True
        if not r:return False
        if r not in seen:seen.add(r);q.append(r)
        return True
    if any(not push(v,w) for v in C) or any(not push(r,w) for r in R):return None
    D=C+[w]
    for r in q:
        if any(not push(r,v) for v in D):return None
    return tuple(seen)
def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)
def bases(rs):
    V=[('a'*l+'b'+'a'*(a-l),a) for a in range(1,6) for l in range(a+1)]
    def dfs(i,C,R,used):
        if tuple(sorted(map(enc,C)))<=tuple(sorted(enc(w[::-1]) for w in C)):yield C.copy()
        for k in range(i,len(V)):
            w,a=V[k]
            if a<=rs and a in used:continue
            T=sp_add(C,R,w)
            if T is not None:yield from dfs(k+1,C+[w],T,used|{a})
    return list(dfs(0,[],(),set()))

P=[(l,r) for l in range(6) for r in range(6)];IX={p:i for i,p in enumerate(P)}
def bit(mask,d):return d>0 and bool(mask&(1<<(d-1)))
def compat(mask,p,q):
    if p==q:return False
    a=abs(p[0]-q[0]);b=abs(p[1]-q[1])
    return not (a==0 or bit(mask,a)) or bit(mask,b)
ADJ=[[sum(1<<j for j,q in enumerate(P) if compat(mask,p,q)) for p in P] for mask in range(32)]
def indices(S):
    while S:
        l=S&-S;S-=l;yield l.bit_length()-1
def ok(mask,pts):
    seen=0
    for p in pts:
        i=IX[p]
        if seen&~ADJ[mask][i]:return False
        seen|=1<<i
    return True
def filterpts(mask,S,pts):
    for p in pts:S&=ADJ[mask][IX[p]]
    return S
@lru_cache(None)
def clique(mask,S):
    if not S:return 0
    i=min(indices(S),key=lambda i:(S&ADJ[mask][i]).bit_count())
    T=S^(1<<i)
    return max(clique(mask,T),1+clique(mask,T&ADJ[mask][i]))
@lru_cache(None)
def core_profile(mask,gap,S,rs):
    high=sum(1<<i for i in indices(S) if sum(P[i])+gap>rs)
    low=[sum(1<<i for i in indices(S) if sum(P[i])+gap==a) for a in range(1,rs+1)]
    out=[-1000]*(1<<rs)
    def dfs(k,S,used,n):
        if k==rs:out[used]=max(out[used],n+clique(mask,S&high));return
        dfs(k+1,S,used,n)
        for i in indices(S&low[k]):dfs(k+1,S&ADJ[mask][i],used|(1<<k),n+1)
    dfs(0,S,0,0)
    return tuple(out)
def optional_mask(gap):
    return sum(1<<i for i,p in enumerate(P) if 1<=sum(p)+gap<=5)
def bound2(B1,rs=3):
    pts=[typ(w)[2:] for w in B1];M=defaultdict(list)
    for l,r in pts:
        for ll,rr in pts:M[r+ll].append((l,rr))
    fixedscore=sum(score(w.count('a'),1,5,2) for w in B1)
    best=-1
    for mask in range(32):
        if not ok(mask,pts) or any(not ok(mask,v) for v in M.values()):continue
        dp=[0]+[-1000]*((1<<rs)-1)
        for gap in range(6):
            S=filterpts(mask,optional_mask(gap),M[gap]);prof=core_profile(mask,gap,S,rs)
            nxt=[-1000]*(1<<rs)
            for i,x in enumerate(dp):
                for j,y in enumerate(prof):
                    if not i&j:nxt[i|j]=max(nxt[i|j],x+y)
            dp=nxt
        best=max(best,fixedscore+max(dp))
    assert best>=0
    return best
if __name__=='__main__':
    bs=bases(3);assert len(bs)==3662
    hist=Counter(bound2(B1) for B1 in bs)
    assert sum(hist.values())==3662 and max(hist)==36<g(5,2)
    print('bases',len(bs),'max upper score',max(hist),'H5[2] >=',g(5,2)-max(hist))
    print(sorted(hist.items()))
