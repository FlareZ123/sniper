"""Exact diagnostics of ring-valued covariance and the two-statistic criterion."""
from functools import lru_cache
from fractions import Fraction
from math import comb, gcd

@lru_cache(None)
def ideals(C):
    n=len(C)
    return tuple(s for s in range(1<<n) if all(not(s>>i&1) or C[i]&s==C[i] for i in range(n)))

@lru_cache(None)
def sub(C,S):
    vs=[i for i in range(len(C)) if S>>i&1]
    return tuple(sum((1<<j) for j,v in enumerate(vs) if C[i]>>v&1) for i in vs)

@lru_cache(None)
def maxima(C):
    u=0
    for p in C: u|=p
    return tuple(i for i in range(len(C)) if not(u>>i&1))

def delete(C,x): return sub(C,((1<<len(C))-1)^(1<<x))

def core(C): return sub(C,((1<<len(C))-1)^sum(1<<x for x in maxima(C)))

def allposets(n):
    levels=[((),)]
    for _ in range(n):levels.append(tuple(C+(s,) for C in levels[-1] for s in ideals(C)))
    return tuple(C for L in levels for C in L)

POS=allposets(6)

def ring_test(q,lam,forced=None):
    t=[1]
    for n in range(1,7): t.append((lam[n]-sum(comb(n,k)*t[k] for k in range(n)))%q)
    @lru_cache(None)
    def w(C):
        n=len(C);m=len(maxima(C))
        return sum(comb(n-m,j)*t[m+j] for j in range(n-m+1))%q
    @lru_cache(None)
    def Nt(C):
        v=1
        for s in C:v=v*w(sub(C,s))%q
        return v
    @lru_cache(None)
    def a(C):
        v=Nt(C);ann=[e for e in range(q) if v*e%q==0]
        if forced is not None and C==(0,1):return forced%q
        return (w(C)+ann[(len(C)+len(maxima(C))+sum(s.bit_count() for s in C))%len(ann)])%q
    @lru_cache(None)
    def N(C):
        v=1
        for s in C:v=v*a(sub(C,s))%q
        return v
    @lru_cache(None)
    def Z(C):return sum(a(sub(C,s)) for s in ideals(C))%q
    @lru_cache(None)
    def hist(C):
        if not C:return frozenset([1%q])
        out=set()
        for x in maxima(C):
            Q=delete(C,x);I=sub(C,C[x]);M={N(Q)*r%q for r in range(q)}
            for h in hist(Q):
                pre=[r for r in M if Z(Q)*r%q==h]
                assert len(pre)==1
                out.add(pre[0]*a(I)%q)
        return frozenset(out)
    nonunit=nonzero_ann=0
    for C in POS:
        n=len(C);v=N(C);z=Z(C)
        assert v==Nt(C)
        assert v*(z-lam[n])%q==0
        M={v*r%q for r in range(q)}
        assert {z*r%q for r in M}==M
        expected=v
        for j in range(n):expected=expected*pow(lam[j],-1,q)%q
        assert hist(C)==frozenset([expected])
        nonunit+=v!=0 and gcd(z,q)!=1
        nonzero_ann+=v!=0 and a(C)!=w(C)
    print('ring',q,'t=',t,'states',len(POS),'nonzero numerator/nonunit normalizer',nonunit,'visible altered weight',nonzero_ann)
    if forced is not None:
        C=(0,1);print('chain2', 'N=',N(C),'a=',a(C),'w=',w(C),'Z=',Z(C),'lambda=',lam[2])

# Exact unit sequences; canonical binomial parameters recovered by inversion.
ring_test(4,[1 if n%2==0 else 3 for n in range(7)],forced=0) # t1=2,t2=0,... mod4
ring_test(6,[pow(5,n,6) for n in range(7)],forced=5)          # nonunit normalizer on nonzero numerator ideal
ring_test(8,[1,3,7,5,3,1,7])
ring_test(12,[1,5,7,11,7,5,1])

L=lambda n:4**(n*n)
f=lambda n,m:2 if n>=2 and m==1 else 1

def real_test(mode):
    @lru_cache(None)
    def Z(C):
        n=len(C)
        if not n:return Fraction(1)
        m=len(maxima(C))
        if mode=='all':return Fraction(L(n)*f(n,m),L(n-m))*Z(core(C))
        return Fraction(L(n)*f(n,m),m*L(n-1))*sum(Z(delete(C,x)) for x in maxima(C))
    @lru_cache(None)
    def a(C):
        return Z(C)-sum(a(sub(C,s)) for s in ideals(C) if s!=(1<<len(C))-1)
    for C in POS:
        assert a(C)>0
        n=len(C);m=len(maxima(C))
        assert sum(a(sub(C,s)) for s in ideals(C))==Z(C)
        if not n:continue
        ea=sum(Z(delete(C,x)) for x in maxima(C))/Z(C)
        pa=Z(core(C))/Z(C)
        if mode=='all':assert pa==Fraction(L(n-m),L(n)*f(n,m))
        else:assert ea==Fraction(m*L(n-1),L(n)*f(n,m))
    V=(0,1,1);edge=(0,1,0)
    ea=lambda C:sum(Z(delete(C,x)) for x in maxima(C))/Z(C)
    pa=lambda C:Z(core(C))/Z(C)
    assert Z((0,1))!=Z((0,0))
    print(mode,'states',len(POS),'positive weights; V vs edge+isolate: E_surv',ea(V),ea(edge),'P_all',pa(V),pa(edge))
    if mode=='all':assert ea(V)!=ea(edge)
    else:assert pa(V)!=pa(edge)

real_test('all');real_test('mean')

# Noncommutative intrinsic normalization over M_2(Q).
F=Fraction
Z2=(F(0),F(0),F(0),F(0)); I2=(F(1),F(0),F(0),F(1))
def matadd(a,b):return tuple(x+y for x,y in zip(a,b))
def matmul(a,b):return (a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3])
def mv(a,v):return (a[0]*v[0]+a[1]*v[1],a[2]*v[0]+a[3]*v[1])
def detv(v,w):return v[0]*w[1]-v[1]*w[0]
def basis(vs):
    out=[]
    for v in vs:
        if v==(0,0):continue
        if not out:out.append(v)
        elif detv(out[0],v):return (out[0],v)
    return tuple(out)
def inv2(a):
    d=a[0]*a[3]-a[1]*a[2];assert d
    return (a[3]/d,-a[1]/d,-a[2]/d,a[0]/d)

@lru_cache(None)
def W(C):return I2 if not C else (F(2**(len(C)-len(maxima(C)))),F(0),F(0),F(0))
@lru_cache(None)
def ma(C):
    if not any(C):return W(C)
    w=W(C);c=F(1+sum(s.bit_count() for s in C));d=F(-1 if C==(0,1) else len(C)%3-1)
    return (w[0],c,F(0),d)
@lru_cache(None)
def mz(C):
    out=Z2
    for s in ideals(C):out=matadd(out,ma(sub(C,s)))
    return out
@lru_cache(None)
def pathspace(C):
    if not C:return ((F(1),F(0)),(F(0),F(1)))
    return basis(mv(ma(sub(C,C[x])),v) for x in maxima(C) for v in pathspace(delete(C,x)))

def divide(C,h):
    V=pathspace(C);z=mz(C)
    if not V:assert h==Z2;return Z2
    if len(V)==2:return matmul(inv2(z),h)
    v=V[0];w=mv(z,v);i=0 if v[0] else 1
    assert w[i] and not detv(v,w)
    d=w[i]/v[i]
    out=tuple(t/d for t in h)
    assert matmul(z,out)==h
    return out

@lru_cache(None)
def mhist(C):
    if not C:return frozenset([I2])
    return frozenset(matmul(ma(sub(C,C[x])),divide(delete(C,x),h)) for x in maxima(C) for h in mhist(delete(C,x)))

singular=0
for C in POS:
    n=len(C);a=F(1)
    for s in C:a*=W(sub(C,s))[0]
    h=(a/F(2**(n*(n-1)//2)),F(0),F(0),F(not any(C)))
    assert mhist(C)==frozenset([h])
    assert matmul(ma(C),h)==matmul(W(C),h)
    z=mz(C);lam=(F(2**n),F(0),F(0),F(1))
    assert matmul(z,h)==matmul(lam,h)
    V=pathspace(C)
    assert len(V)==(2 if not any(C) else 1)
    assert len(basis(mv(z,v) for v in V))==len(V)
    singular+=z[0]*z[3]==z[1]*z[2]
assert matmul(ma((0,1)),ma((0,)))!=matmul(ma((0,)),ma((0,1)))
assert mz((0,1))[3]==0
print('M2(Q)',len(POS),'exact path ideals/all histories;',singular,'singular normalizers; noncommuting raw weights')
