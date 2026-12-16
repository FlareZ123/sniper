"""Exhaustive rooted-unlabeled-tree base cases for the minimum theorem."""
from functools import lru_cache

@lru_cache(None)
def size(T):
    return 1+sum(map(size,T))

@lru_cache(None)
def trees(n):
    if n==1: return ((),)
    pool=sorted(T for i in range(1,n) for T in trees(i))
    out=[]
    def rec(rem,i,cur):
        if rem==0:
            out.append(tuple(cur)); return
        for j in range(i,len(pool)):
            T=pool[j]; s=size(T)
            if s<=rem: rec(rem-s,j,cur+[T])
    rec(n-1,0,[])
    assert len(set(out))==len(out)
    return tuple(out)

def count(T):
    parent=[]
    def visit(t,p):
        i=len(parent); parent.append(p)
        for c in t: visit(c,i)
    visit(T,-1)
    anc=[]
    for i in range(len(parent)):
        a=set(); j=i
        while j>=0:
            a.add(j); j=parent[j]
        anc.append(a)
    pairs=[(u,v) for v in range(len(parent)) for u in sorted(anc[v]-{v})]
    pred=[sum(1<<j for j,(x,y) in enumerate(pairs) if j!=i and x in anc[u] and y in anc[v]) for i,(u,v) in enumerate(pairs)]
    full=(1<<len(pairs))-1
    @lru_cache(None)
    def dp(mask):
        if mask==full: return 1
        return sum(dp(mask|1<<i) for i,p in enumerate(pred) if not (mask>>i)&1 and mask&p==p)
    return dp(0)

if __name__=='__main__':
    from math import factorial
    expected=[(1,1,None),(1,1,1),(2,1,1),(4,2,2),(9,12,12),(20,112,286),(48,720,33592),(115,5040,5250960),(286,40320,681080400),(719,362880,81729648000)]
    def path(n): return () if n==1 else (path(n-1),)
    for n,(nt,emin,umin) in enumerate(expected,1):
        vals=[(count(T),T) for T in trees(n)]
        m=min(e for e,T in vals)
        minimizers=[T for e,T in vals if e==m]
        unary=min((e for e,T in vals if len(T)==1),default=None)
        assert (len(vals),m,unary)==(nt,emin,umin)
        assert len(minimizers)==1
        target=path(n) if n<=5 else tuple(sorted((path(3),(),()))) if n==6 else ((),)*(n-1)
        assert minimizers==[target]
        if n>=7: assert m==factorial(n-1) and unary>m
        print(n,len(vals),m,unary,minimizers[0])
