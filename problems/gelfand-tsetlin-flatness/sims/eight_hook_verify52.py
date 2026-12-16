#!/usr/bin/env python3
"""Exact standard-library replay of the k=8 hook quotient certificates."""
from collections import Counter
from fractions import Fraction as Q
from itertools import permutations, combinations_with_replacement
from functools import lru_cache
from math import factorial, comb

K=8; D=7; Z=(0,)*D
P=list(permutations(range(K)))
def cycles(p):
    seen=set(); out=[]
    for i in range(len(p)):
        if i not in seen:
            j=i; c=[]
            while j not in seen:
                c.append(j); seen.add(j); j=p[j]
            out.append(tuple(c))
    return out
C=[cycles(p) for p in P]
CT=[tuple(sorted(map(len,c))) for c in C]
INV=[tuple(p.index(i) for i in range(K)) for p in P]
@lru_cache(None)
def chi(r,ct):
    # exterior powers of the standard representation
    a=[1]+[0]*K
    for l in ct:
        for i in range(K,l-1,-1): a[i]-=(-1)**l*a[i-l]
    for i in range(1,K+1): a[i]-=a[i-1]
    return a[r]
def mon(i): return tuple(int(j==i) for j in range(1,K))
def add(a,b,c=1):
    for u,v in b.items():
        x=a.get(u,0)+c*v
        if x:a[u]=x
        else:a.pop(u,None)
    return a
def product(a,b):
    out={}
    for u,x in a.items():
        for v,y in b.items():
            w=tuple(s+t for s,t in zip(u,v));out[w]=out.get(w,0)+x*y
    return {u:x for u,x in out.items() if x}
def scale(a,c): return {u:c*x for u,x in a.items() if c*x}
def lead(a): return max(a,key=lambda u:u[::-1])
def divides(u,v): return all(x<=y for x,y in zip(u,v))
def difference(u,v): return tuple(x-y for x,y in zip(u,v))
def shift(a,u,c=1): return {tuple(x+y for x,y in zip(u,v)):c*t for v,t in a.items() if c*t}
def wt(u): return sum(i*x for i,x in enumerate(u,1))
def local_unit(x):
    a=abs(Q(x).numerator);b=Q(x).denominator
    for p in (2,3,5,7):
        while a and a%p==0:a//=p
        while b%p==0:b//=p
    return a==b==1
def red(a,basis):
    a=a.copy();out={}
    while a:
        u=lead(a);c=a[u]
        for v,b in basis:
            if divides(v,u):add(a,shift(b,difference(u,v)),-c);break
        else:out[u]=a.pop(u)
    return out

def substitution(r):
    p=[{}]+[{mon(i):Q(1)} for i in range(1,K)];cc=Counter()
    for cs,ct in zip(C,CT):
        c=next(c for c in cs if K-1 in c)
        cc[(len(c)-1,tuple(sorted(len(z) for z in cs if z!=c)))]+=chi(r,ct)
    u=cc.pop((K-1,()))
    assert u==(-1)**r*factorial(K-1) and local_unit(u)
    A=[{} for _ in range(K-1)]
    for (j,ls),v in cc.items():
        e=tuple(ls.count(i) for i in range(1,K));A[j][e]=-Q(v,u)
        assert wt(e)==K-1-j
    @lru_cache(None)
    def sub(v):
        while len(p)<=max(v):
            j=len(p)-K+1;out={}
            for i,a in enumerate(A):add(out,product(a,p[j+i]))
            assert all(wt(e)==len(p) for e in out)
            p.append(out)
        out={Z:Q(1)}
        for z in v:out=product(out,p[z])
        return out
    return sub

@lru_cache(None)
def rowchars(r,t):
    tau=P[t]
    return [chi(r,tuple(sorted(map(len,cycles(tuple(tau[i] for i in q)))))) for q in INV]
def row(r,arcs,t,sub):
    assert len(arcs)==K and min(arcs)>0
    cc=Counter()
    for cs,z in zip(C,rowchars(r,t)):
        cc[tuple(sorted(sum(arcs[i] for i in c) for c in cs))]+=z
    out={}
    for v,z in cc.items():
        if z:add(out,sub(v),z)
    return out

# (arcs or S-pair, tau index, leading coefficient, leading exponents)
CERT={
2:[
((1,1,1,1,1,1,1,2),25920,'-120',(0,0,1,0,0,1,0)),
((1,1,1,1,1,1,1,3),25920,'-120',(0,0,1,0,0,0,1)),
((1,1,1,1,1,1,2,2),0,'1440',(0,0,0,1,0,1,0)),
((1,1,1,1,1,1,1,4),25920,'-120',(0,0,0,1,0,0,1)),
((1,1,1,1,1,1,2,3),0,'720',(0,0,0,0,1,1,0)),
((1,1,1,1,1,1,1,5),25920,'-120',(0,0,0,0,1,0,1)),
((1,1,1,1,1,1,2,4),0,'720',(0,0,0,0,0,2,0)),
((1,1,1,1,1,1,1,6),25920,'-240',(0,0,0,0,0,1,1)),
((1,1,1,1,1,1,2,5),0,'270',(0,3,0,0,0,0,1)),
((1,1,1,1,1,1,1,7),25920,'-120',(0,0,0,0,0,0,2))],
3:[
((1,1,1,1,1,1,1,2),38016,'60',(0,0,0,1,1,0,0)),
((1,1,1,1,1,1,1,3),38016,'60',(0,0,0,1,0,1,0)),
((1,1,1,1,1,1,2,2),0,'-1440',(0,0,0,0,2,0,0)),
((1,1,1,1,1,1,1,4),38016,'60',(0,0,0,1,0,0,1)),
((1,1,1,1,1,1,2,3),0,'-2160',(0,0,0,0,1,1,0)),
((1,1,1,1,1,1,2,3),23904,'20/9',(0,1,1,0,0,1,0)),
((1,1,1,1,1,1,1,5),38016,'120',(0,0,0,0,1,0,1)),
((1,1,1,1,1,1,2,4),0,'-600',(0,1,1,0,0,0,1)),
((1,1,1,1,1,1,3,3),0,'-1440',(0,0,0,0,0,2,0)),
((1,1,1,1,1,1,1,6),38016,'120',(0,0,0,0,0,1,1)),
((1,1,1,1,1,1,3,4),0,'-240',(0,0,2,0,0,0,1)),
((10,7),None,'-21/4',(5,0,1,0,0,0,1)),
((1,1,1,1,1,1,1,7),38016,'60',(0,0,0,0,0,0,2)),
((10,3),None,'9/16',(0,5,0,0,0,0,1))]}

def polyproduct(a,b):
    c=Counter()
    for i,x in a.items():
        for j,y in b.items():c[i+j]+=x*y
    return {i:x for i,x in c.items() if x}
def den(a,b):
    x={0:1}
    for i in range(a,b+1):x=polyproduct(x,{0:1,i:-1})
    return x
def targetnum(r):
    s=K-r-1;a=Counter(den(r+1,D));a.update(den(s+1,D))
    rect=Counter(sum(v) for v in combinations_with_replacement(range(s+1),r));a.subtract(polyproduct(rect,den(1,D)))
    return {i:x for i,x in a.items() if x}
def hnum(mons):
    a={Z:1}
    for u in mons:
        for v,c in list(a.items()):
            w=tuple(max(x,y) for x,y in zip(u,v));a[w]=a.get(w,0)-c
        a={u:c for u,c in a.items() if c}
    b=Counter()
    for u,c in a.items():b[wt(u)]+=c
    return {i:x for i,x in b.items() if x}

def verify(r):
    assert chi(r,(1,)*K)==comb(D,r)
    assert sum(chi(r,ct)**2 for ct in CT)==factorial(K)
    sub=substitution(r);basis=[]
    for arcs,t,cs,u in CERT[r]:
        if t is None:
            i,j=arcs;v,f=basis[i];w,g=basis[j];m=tuple(max(x,y) for x,y in zip(v,w))
            raw=shift(f,difference(m,v));add(raw,shift(g,difference(m,w)),-1)
        else:raw=row(r,arcs,t,sub)
        h=red(raw,basis);c=Q(cs)
        assert h and lead(h)==u and h[u]==c and local_unit(c)
        b=scale(h,1/c);assert all(wt(v)==wt(u) for v in b)
        for v in b.values():
            z=Q(v).denominator
            for p in (2,3,5,7):
                while z%p==0:z//=p
            assert z==1
        basis.append((u,b))
    assert hnum([u for u,b in basis])==targetnum(r)
    print('PASS hook r=%d: %d monic pivots, numerator=%s'%(r,len(basis),sorted(targetnum(r).items())))
if __name__=='__main__':
    for r in (2,3):verify(r)
