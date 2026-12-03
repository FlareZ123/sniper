"""Exact small-core diagnostic for mixed corona theorem; standard library."""
import itertools
from functools import lru_cache

def adj(s, edges):
    a=[0]*s
    for u,v in edges:
        a[u]|=1<<v; a[v]|=1<<u
    return tuple(a)

def greedy(a,L=None):
    @lru_cache(None)
    def f(mask):
        ds=[((a[i]&mask).bit_count(),i) for i in range(len(a)) if mask>>i&1]
        d=max((d for d,i in ds),default=0)
        if L is None and d==0: return mask.bit_count()
        if L is not None and d<=1:
            U=mask&L
            return U.bit_count()-sum((a[i]&U).bit_count() for i in range(len(a)) if U>>i&1)//2
        return max(f(mask^(1<<i)) for x,i in ds if x==d)
    return f((1<<len(a))-1)

def corona(a,L):
    s=len(a)
    e=[(i,j) for i in range(s) for j in range(i+1,s) if a[i]>>j&1]
    n=s
    for i in range(s):
        e.append((i,n)); n+=1
        if L>>i&1: e.append((n-1,n)); n+=1
    return adj(n,e)

def connected(a):
    seen=1
    while True:
        t=seen
        for i in range(len(a)):
            if seen>>i&1: t|=a[i]
        if t==seen: return seen==(1<<len(a))-1
        seen=t

def codegree(a):
    return max(((a[i]&a[j]).bit_count() for i in range(len(a)) for j in range(i+1,len(a)) if not a[i]>>j&1),default=0)

def main():
    checks=0; smallest=100; witnesses=[]
    for s in range(2,6):
        ep=list(itertools.combinations(range(s),2))
        for k in range(1<<len(ep)):
            a=adj(s,[e for j,e in enumerate(ep) if k>>j&1])
            if not connected(a): continue
            for L in range(1<<s):
                r=s-L.bit_count(); n=3*s-r; g=greedy(a,L); c=max(1,codegree(a))
                if c-r-g>0:
                    if n<smallest: smallest=n; witnesses=[]
                    if n==smallest: witnesses.append((s,k,L,g,c))
                if s<=4:
                    b=corona(a,L)
                    assert greedy(b)==s+g
                    assert codegree(b)==c
                    checks+=1
    assert (checks,smallest,len(witnesses))==(644,13,10)
    ep=list(itertools.combinations(range(5),2))
    for s,k,L,g,c in witnesses:
        missing=[(i,j) for h,(i,j) in enumerate(ep) if not k>>h&1]
        assert s==5 and len(missing)==1 and (g,c)==(0,3)
        assert all(not L>>i&1 for i in missing[0])
        b=corona(adj(s,[e for h,e in enumerate(ep) if k>>h&1]),L)
        assert greedy(b)==5 and codegree(b)==3
    print("PASS: 644 direct comparisons; minimum order 13, ten labeled witnesses")

if __name__=="__main__": main()
