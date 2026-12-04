#!/usr/bin/env python3
"""Polynomial-size type recurrence for exact central-root law of [I_k,A]."""
from collections import Counter
from fractions import Fraction
from math import comb
from functools import lru_cache


def gl(h):
    p=1
    for i in range(h): p*=2**h-2**i
    return p


def sp(r):
    assert r%2==0
    p=2**((r//2)**2)
    for i in range(1,r//2+1): p*=2**(2*i)-1
    return p


@lru_cache(None)
def aut_b(d,r,alt):
    h=d-r
    if alt: o=sp(r)
    elif r%2: o=sp(r-1)
    else: o=2**(r-1)*sp(r-2)
    return gl(h)*2**(h*r)*o


@lru_cache(None)
def phases(r,alt):
    if alt:
        if r==0: return {0:1}
        return {0:(2**r+2**(r//2))//2,4:(2**r-2**(r//2))//2}
    p=Counter()
    for j in range(r+1): p[(r-2*j)%8]+=comb(r,j)
    return dict(p)


@lru_cache(None)
def aut_q(d,r,alt,p):
    h=d-r
    count=(2**h-1)*2**r if p==-1 else phases(r,alt)[p]
    a=aut_b(d,r,alt)
    assert count>0 and a%count==0
    return a//count


def conv(a,b):
    return [sum(a[i]*b[(j-i)%4] for i in range(4)) for j in range(4)]


@lru_cache(None)
def complement_values(r,alt,p):
    """Return q value counts on a nondegenerate representative and q(c) for canonical vector c."""
    a=[1,0,0,0]
    if alt:
        # choose hyperbolic planes except for one anisotropic plane when phase=4
        if p==-1: p=0
        for i in range(r//2):
            a=conv(a,[1,0,3,0] if i==0 and p==4 else [3,0,1,0])
        return a,0
    if p==-1: j=0
    else: j=next(j for j in range(r+1) if (r-2*j)%8==p)
    for i in range(r): a=conv(a,[1,0,0,1] if i<j else [1,1,0,0])
    return a,(r-2*j)%4


@lru_cache(None)
def hyperplanes(t):
    d,r,alt,p=t; h=d-r; out=Counter()
    assert d>=1
    # f nonzero on radical.
    if h:
        if p!=-1:
            out[d-1,r,alt,p]+=(2**h-1)*2**r
        else:
            out[d-1,r,alt,-1]+=(2**h-2)*2**r
            for pp,cnt in phases(r,alt).items(): out[d-1,r,alt,pp]+=cnt
    # f zero on radical: f=B(w,-), nonzero w in nondegenerate complement.
    counts,cval=complement_values(r,alt,p); counts=counts[:]; counts[0]-=1
    # Separate canonical vector when nonzero: its perpendicular is alternating.
    if not alt:
        counts[cval]-=1
    def add(qv,cnt,newalt):
        if not cnt: return
        assert cnt>0
        if qv%2:
            rr=r-1; pp=-1 if p==-1 else (p-(1 if qv==1 else -1))%8
        else:
            rr=r-2; pp=-1 if p==-1 or qv==2 else p
        assert 0<=rr<=d-1
        out[d-1,rr,newalt,pp]+=cnt
    for v,cnt in enumerate(counts): add(v,cnt,alt)
    if not alt: add(cval,1,True)
    out=+out
    assert sum(out.values())==2**d-1
    # Check type is valid and orbit-stabilizer divides.
    for tt in out: aut_q(*tt)
    return dict(out)


@lru_cache(None)
def gb(n,d):
    if not 0<=d<=n: return 0
    a=b=1
    for i in range(d): a*=2**n-2**i; b*=2**d-2**i
    assert a%b==0
    return a//b


def hist(n):
    q=Counter({(n,n,n==0,n%8):1}); layer=q.copy()
    for d in range(n,0,-1):
        nxt=Counter()
        for t,cnt in layer.items():
            for tt,v in hyperplanes(t).items(): nxt[tt]+=cnt*v
        den=2**(n-d+1)-1
        assert all(v%den==0 for v in nxt.values())
        layer=Counter({t:v//den for t,v in nxt.items()})
        assert sum(layer.values())==gb(n,d-1)
        q.update(layer)
    b=Counter()
    for t,cnt in q.items(): b[t[:-1]]+=cnt
    return b,q


def neg(t): return t[:-1]+((-t[-1])%8 if t[-1]>=0 else -1,)


def moments(k,m,Hk,Hm,qflag):
    result=[0]*(k+1)
    for t,count in Hk.items():
        d=t[0]
        if d>m: continue
        other=neg(t) if qflag else t
        a=aut_q(*t) if qflag else aut_b(*t)
        result[d]+=count*Hm.get(other,0)*a*2**((k-d)*(m-d))
    return result


def distribution(mom):
    out=[0]*len(mom)
    for d in reversed(range(len(mom))):
        out[d]=mom[d]-sum(gb(h,d)*out[h] for h in range(d+1,len(mom)))
        assert out[d]>=0
    assert sum(out)==mom[0]
    return out


def solve(k,m,Hk=None,Hm=None):
    if Hk is None: Hk=hist(k)
    if Hm is None: Hm=hist(m)
    D=distribution(moments(k,m,Hk[0],Hm[0],False))
    E=distribution(moments(k,m,Hk[1],Hm[1],True))
    z=[0]*(k+2)
    for d in reversed(range(k+1)):
        z[d]=D[d]-E[d]+z[d+1]
        assert 0<=z[d]<=D[d]
    assert z[0]==0
    return D,E,z[:-1],Fraction(sum(z),2**(k*m))


if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('sizes',type=int,nargs='*',default=[8,20,40]);p.add_argument('--check',action='store_true');a=p.parse_args()
    if a.check:
        from finite_central_root import hist as direct_hist, brute
        for n in range(1,9):
            assert hist(n)==direct_hist(n),n
        for k in range(1,4):
            for m in range(1,5): assert solve(k,m)[:3]==brute(k,m),(k,m)
        print('All RREF histograms through dimension eight and small exhaustive rectangular checks passed.')
    for n in a.sizes:
        D,E,z,p=solve(n,n)
        print(f'k=m={n} P0={p} ({float(p):.15f})')
        print('  exact central roots:',sum(z))
        print('  total matrices:',2**(n*n))
