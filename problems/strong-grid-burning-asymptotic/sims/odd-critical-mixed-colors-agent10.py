#!/usr/bin/env python3
"""Exact local mixed-color repair and rank-stream diagnostics.
No external packages. The asymptotic proof is analytic; this checks its finite
combinatorial ingredients, not the full growing-dimensional cover.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product


def rank(b,c,p,l):
    if c == 2:
        return 84-l if b == 0 else l
    return p if b == 0 else 84-p


def repair(p,l,b0,rho,c0,types):
    # All rank thresholds use units 1/84, including exact threshold ties.
    def parity(c):
        return b0 if rank(b0,c,p,l) <= rho else 1-b0
    ep,es=parity(0),parity(2)
    bits=[int(a<p) for s,a in types]  # 0 endpoint, 1 middle
    flips=[]
    if ep==es==0:
        inter=[i for i,(s,a) in enumerate(types) if p<=a<84-l]
        if c0==2 and inter:
            flips=[inter[0]]
    elif ep==es==1:
        inter=[i for i,(s,a) in enumerate(types) if l<=a<84-p]
        if len(inter)>=2:
            i,j=inter[:2]
            for choice in ([],[i],[j],[i,j]):
                c=(c0+sum(types[k][0]*(1-2*bits[k]) for k in choice))%3
                if c==2:
                    flips=choice;break
            else:
                raise AssertionError('two nonzero increments miss residue')
        elif inter:
            i=inter[0]
            c1=(c0+types[i][0]*(1-2*bits[i]))%3
            if c0!=2 and (c1==2 or bits[i]==0):
                flips=[i]
    else:
        assert (ep,es)==(0,1)
    assert len(flips)<=2
    c=(c0+sum(types[k][0]*(1-2*bits[k]) for k in flips))%3
    b=parity(c)
    rr=rank(b,c,p,l)
    if b==b0:
        assert rr<=rho
    else:
        assert rr<84-rho
    for k in flips: bits[k]^=1
    for bit,(s,a) in zip(bits,types):
        if bit:
            assert rank(b,(c-s)%3,p,l)>=a,(p,l,b0,rho,c0,types,flips,b,c)
        else:
            assert rr<=a,(p,l,b0,rho,c0,types,flips,b,c)
    return len(flips)+(b!=b0)


def exhaustive_repair():
    cases=0; max_flips=0
    for p in range(0,43,7):
        for l in range(0,p+1,7):
            lev=sorted({-2,l,p,84-p,84-l,86})
            vals=sorted(set(lev+[(a+b)//2 for a,b in zip(lev,lev[1:])]))
            types=list(product((-1,1),vals))
            # Parity decisions only change at a rank threshold >= 1/2.
            rhos=sorted({42,84,84-p,84-l,max(42,84-p-1),max(42,84-l-1)})
            for n in range(5):
                for pattern in combinations_with_replacement(types,n):
                    for b0,c0,rho in product(range(2),range(3),rhos):
                        max_flips=max(max_flips,repair(p,l,b0,rho,c0,pattern))
                        cases+=1
    return cases,max_flips


C=F(6,7)

def uv0(z):
    return (C/3+2*z/3,z/3) if z<C else (z,z)


def uv(z,eta):
    a,b=C-eta,C+eta
    if not a<=z<=b:
        return uv0(z)
    t=(z-a)/(b-a)
    x,y=uv0(a);X,Y=uv0(b)
    return (1-t)*x+t*X,(1-t)*y+t*Y


def ranks(z,eta):
    u,v=uv(z,eta);p,l=u/2,v/2
    assert 0<=l<=p<=F(1,2)
    assert F(2,7)<=2*p-l<=F(5,7)
    return [p,p,1-l,1-p,1-p,l]


def rank_test():
    checked=0;max_err=F(0)
    eta=F(1,1000)
    for N in (21,70,100,1000,10000):
        rr=sorted(r for j in range(N) for r in ranks(F(j,N),eta))
        assert len(rr)==6*N
        err=max(abs(F(j,6*N)-r) for j,r in enumerate(rr))
        assert err<=2*eta+F(2,N)
        max_err=max(max_err,err);checked+=len(rr)
    return checked,max_err


def class_test():
    # Exact DP for the joint distribution of triple-middle count and colors.
    from math import comb
    cases=0
    for k in (5,7,9,11):
        q=(k-3)//2
        w=[[1,0,0,0,0,0]]
        for d in range(1,101):
            nxt=[[0]*6 for _ in range(d+1)]
            for m,vec in enumerate(w):
                for b,c in product(range(2),range(3)):
                    z=vec[3*b+c]
                    nxt[m][3*b+c]+=(q+1)*z  # q binary 0, triple 0
                    nxt[m][3*(1-b)+c]+=q*z  # q binary 1
                    nxt[m][3*b+(c+2)%3]+=z # triple 2
                    nxt[m+1][3*b+(c+1)%3]+=z # triple middle
            w=nxt
            M=k**d
            assert sum(map(sum,w))==M
            for m,vec in enumerate(w):
                A=comb(d,m)*(k-1)**(d-m)
                assert sum(vec)==A
                # Crude exact root-of-unity discrepancy bound. For the
                # nontrivial characters, magnitude of nonmiddle sum <=
                # sqrt((k-2)^2-(k-2)+1) < k-2 (k>=5).
                # b=1 character magnitude <=2, also <=k-2.
                assert max(abs(6*v-A) for v in vec)<=5*comb(d,m)*(k-2)**(d-m)
                cases+=6
    return cases


if __name__=='__main__':
    print('repair',exhaustive_repair())
    print('rank stream',rank_test())
    print('class level',class_test())
