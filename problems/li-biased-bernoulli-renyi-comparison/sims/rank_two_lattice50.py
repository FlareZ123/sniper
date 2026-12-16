#!/usr/bin/env python3
"""Exact certificate for arbitrary rank-two relation lattice theorem.

All acceptance tests are rational/integer. The finite box case exhausts
all collision-membership patterns of every rank-two sublattice, not just
a range of generators or saturated lattices.
"""
from fractions import Fraction as F
from math import comb, gcd, prod
from functools import reduce
from itertools import product, combinations

def exp_neg_upper(x, N=24):
    t = s = F(1)
    for k in range(1,N+1):
        t = t*x/k
        s += t
    return 1/s

def exp_upper(x, N=24):
    t = s = F(1)
    for k in range(1,N+1):
        t=t*x/k
        s+=t
    # Terms after N have ratio <= x/(N+1).
    r=x/(N+1)
    assert r<1
    return s+t*r/(1-r)

def theta_sq_upper(q):
    R=exp_neg_upper(2*q)
    return (1+2*R/(1-R**3))**2

def scalar():
    assert theta_sq_upper(F(1)) < F(13,8)
    G=F(53,20)
    assert F(13,8)**2<G
    for k in range(1000,1334):
        a,b=F(k,1000),min(F(k+1,1000),F(4,3))
        assert theta_sq_upper(a)*theta_sq_upper(max(F(3,4)*a,1/b))<=G,k
    C1,C2,C3=F(33,40),F(3,4),F(7223,10000)
    assert F(1,2)*exp_upper(F(1,2))<C1
    assert F(9,16)*exp_upper(F(1,4))<C3
    assert F(45,64)<C3<C2<C1
    for v in [C1**6,C1**4*C2,C1*C2**3,C1**2*C2*C3,C3**3]:
        assert G*v<1
    print("334 scalar intervals and multiplicity gates PASS")

def exact_rank2_box(ns):
    m=len(ns)
    ds=[d for d in product(*(range(-n,n+1) for n in ns))
        if any(d) and next(x for x in d if x)>0]
    pairs=list(combinations(range(m),2))
    def wedge(v,w):
        return tuple(v[i]*w[j]-v[j]*w[i] for i,j in pairs)
    def norm(w):
        g=reduce(gcd,w,0)
        if not g:return None
        if next(x for x in w if x)<0:g=-g
        return tuple(x//g for x in w)
    pts=list(product(*(range(n+1) for n in ns)))
    pid={x:i for i,x in enumerate(pts)}
    mass=[prod(comb(n,k) for n,k in zip(ns,x)) for x in pts]
    edges=[]
    for d in ds:
        edges.append([(i,pid[y]) for i,x in enumerate(pts)
                      if (y:=tuple(xj+dj for xj,dj in zip(x,d))) in pid])
    plane_cache={}
    checked=set()
    worst=0
    paircount=0
    def verify(mask):
        nonlocal worst
        if mask in checked:return
        checked.add(mask)
        par=list(range(len(pts)))
        def root(i):
            while par[i]!=i:
                par[i]=par[par[i]]
                i=par[i]
            return i
        for z in mask:
            for i,j in edges[z]:
                a,b=root(i),root(j)
                if a!=b:par[a]=b
        sums={}
        for i,c in enumerate(mass):
            r=root(i)
            sums[r]=sums.get(r,0)+c
        L=len(sums);p=max(sums.values())
        val=L*p*p
        assert val<=4**sum(ns),(ns,L,p,mask)
        worst=max(worst,val)
    for iv,v in enumerate(ds):
        for iw in range(iv+1,len(ds)):
            w=ds[iw]
            raw=wedge(v,w);key=norm(raw)
            if key is None:continue
            paircount+=1
            q=next(j for j,x in enumerate(raw) if x)
            i,j=pairs[q];det=raw[q];mod=abs(det)
            def coords(z):
                return z[i]*w[j]-z[j]*w[i],v[i]*z[j]-v[j]*z[i]
            if key not in plane_cache:
                idx=[]
                for iz,z in enumerate(ds):
                    a,b=coords(z)
                    if all(det*zk==a*vk+b*wk for zk,vk,wk in zip(z,v,w)):
                        idx.append(iz)
                plane_cache[key]=idx
            idx=plane_cache[key]
            residues=[tuple(c%mod for c in coords(ds[z])) for z in idx]
            rs=set(residues)
            hs=[frozenset([(0,0)])];seen=set(hs)
            for H in hs:
                verify(tuple(z for z,r in zip(idx,residues) if r in H))
                for a,b in rs-H:
                    H2=frozenset(((x+t*a)%mod,(y+t*b)%mod)
                                 for x,y in H for t in range(mod))
                    if H2 not in seen:
                        seen.add(H2)
                        hs.append(H2)
    result=(len(ds),paircount,len(plane_cache),len(checked),worst,4**sum(ns))
    print(ns,result,"PASS")
    return result

def interval_mixture(t,maxq,N):
    checked=0
    for n in range(1,N+1):
        M=n+1;B=comb(n,n//2)
        for q in range(1,maxq+1):
            for d in range(n+1 if q>=2 else 1):
                s=B if q==1 else (q-2)*B+max(comb(n,k)+comb(n,k+d)
                                            for k in range(n-d+1))
                assert ((t-q+1)*M+d)*s*s<=t*t*4**n,(t,n,q,d)
                checked+=1
    print("Mixture",t,maxq,checked,"PASS")

def mixture_gates():
    # 8 patterns, at most 4 contribute; n>=6.
    for q in range(1,4):
        assert F(3,4)*(10-q)*q*q/64<=1
    assert F(3,4)*(5+F(1,3))*16/64<=1
    assert F(3,4)*6*(3+F(63,83))**2/64<1
    assert F(7,18)-F(1,14)==F(20,63)
    # 4 patterns, all can contribute; n>=32.
    for q in range(1,3):
        assert F(3,4)*(6-q)*q*q/16<=1
    for q in (3,4):
        assert F(3,4)*(5-q+F(1,3))*q*q/16<=1
        assert F(3,4)*(6-q)*(q-1+F(1,4))**2/16<=1
    assert F(33,18)-F(1,66)>F(9,5)
    assert 1+F(9,5)+F(9,5)**2/2>4

if __name__=="__main__":
    scalar()
    assert exact_rank2_box((1,1,2,2))==(112,6212,2778,3380,2304,4096)
    interval_mixture(8,4,5)
    interval_mixture(4,4,31)
    mixture_gates()
    print("All rank-two finite certificate gates PASS")
