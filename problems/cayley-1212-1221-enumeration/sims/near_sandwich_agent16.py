#!/usr/bin/env python3
"""Independent endpoint and residual-vector census of top two sandwich poles
and primitive strata. Enumerates all doubled endpoint words; singleton words
are excluded from the asserted layers by the cover-deficit bound."""
from functools import lru_cache
from itertools import product
from math import factorial
from collections import Counter
import sys

def endpoints(k):
    a=[0]*k; w=[]
    def go():
        if len(w)==2*k:
            yield tuple(w); return
        for b in range(k):
            if a[b]<2:
                a[b]+=1; w.append(b)
                yield from go()
                w.pop(); a[b]-=1
    yield from go()

def cover_cost(intervals, target):
    # At the first uncovered point choose the interval with furthest right end.
    count=0
    while target:
        bit=target & -target
        best=max((a for a in intervals if a&bit),key=int.bit_length)
        target &= ~best; count+=1
    return count

def profile(w,m,p,L):
    k=len(w)//2; n=len(w)
    f=[w.index(b) for b in range(k)]
    l=[n-1-w[::-1].index(b) for b in range(k)]
    I=[((1<<l[b])-1)^((1<<f[b])-1) for b in range(k)]
    u=0; bounds=[]; caps=[]; act=[]; es=0
    for b in range(k):
        cap=tuple(m-1-int(f[a]<f[b]<l[a])-int(f[a]<l[b]<l[a]) for a in range(b))
        caps.append(cap)
        active=tuple((i,tuple(a for a in range(b) if I[a]>>i&1)) for i in range(f[b],l[b]) if u>>i&1)
        act.append(active)
        e=sum(any(f[a]<x<l[a] for a in range(b)) for x in (f[b],l[b]))
        bounds.append((m-1)*cover_cost(I[:b],I[b]&u)-e)
        es+=e; u|=I[b]
    g0=u.bit_count()
    if g0+sum(bounds)<p-1 and g0+2*sum(bounds)+es<L-1:return None
    alloc=[]; M=0
    for b in range(k):
        active=act[b]; cap=caps[b]
        @lru_cache(None)
        def dp(j,c):
            if j==len(active):return 0
            _,H=active[j]
            return max(t+dp(j+1,tuple(x-t if a in H else x for a,x in enumerate(c))) for t in range(min(c[a] for a in H)+1))
        opt=dp(0,cap); M+=opt
        def rec(j,c,z,left):
            if j==len(active):
                if left==0:yield tuple(z)
                return
            if left<0 or left>dp(j,c):return
            i,H=active[j]
            for t in range(min(left,min(c[a] for a in H))+1):
                cc=tuple(x-t if a in H else x for a,x in enumerate(c))
                z[i]=t
                yield from rec(j+1,cc,z,left-t)
                z[i]=0
        alloc.append(tuple(tuple(rec(0,cap,[0]*(n-1),opt-d)) if opt>=d else () for d in (0,1)))
    g=g0+M
    if g<p-1 and g0+2*M+es<L-1:return None
    assert g<=p
    counts=Counter(); prim=Counter()
    for d in (0,1):
        if g-d<p-1 and g0+2*(M-d)+es<L-1:continue
        options=[-1] if d==0 else range(k)
        for b in options:
            for X in product(*(a[int(i==b)] for i,a in enumerate(alloc))):
                ways=1
                for i in range(n-1):
                    c=[x[i] for x in X]
                    ways*=factorial(sum(c))//product_int(factorial(y) for y in c)
                counts[g-d]+=ways
                plen=g0+2*(M-d)+es
                if plen>=L-1:
                    valid=True; eq_sum=0
                    for i in range(n-1):
                        c=[x[i] for x in X]; t=sum(c)
                        if t==0:
                            if w[i]==w[i+1]:valid=False;break
                        else:
                            # Internal and boundary equal-adjacencies.
                            num=sum(y*(y-1) for y in c)+c[w[i]]+c[w[i+1]]
                            assert (ways*num)%t==0
                            eq_sum+=ways*num//t
                    if valid:
                        prim[plen]+=ways
                        if plen==L:
                            allowed=g-d-(2*k-es)
                            prim[plen-1]+=ways*allowed-eq_sum
    return g,counts,prim

def product_int(values):
    p=1
    for v in values:p*=v
    return p

def run(k,m):
    r=k-3;c=m-1;p=c*(3*r+2)+5;L=3*k-2+(2*m-3)*(3*k-7)
    A=6*factorial(r*c)//factorial(c)**r
    B=A*(2*r+5+c*(r+1))
    totals=Counter(); prim=Counter(); eps=Counter(); scanned=0
    for w in endpoints(k):
        scanned+=1
        v=profile(w,m,p,L)
        if v:
            g,count,pc=v; totals.update(count);prim.update(pc);eps[g]+=1
    assert totals[p]==A,(k,m,totals,A)
    if m>=4:
        assert totals[p-1]==B,(k,m,totals,B)
        assert eps[p]==6 and eps[p-1]==12,(k,m,eps)
    assert prim[L]==A and prim[L-1]==A*((r-1)*c+2*r+4),(k,m,prim)
    print(f'PASS k={k} m={m}: {scanned} endpoints; top {totals[p]}, second {totals[p-1]}, primitive top {prim[L]}, second {prim[L-1]}, endpoint maxima {dict(eps)}',flush=True)

if __name__=='__main__':
    k=int(sys.argv[1]) if len(sys.argv)>1 else 5
    for m in map(int,sys.argv[2:] or ['4','5','6']):run(k,m)
