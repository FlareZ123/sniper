#!/usr/bin/env python3
"""Exact diagnostics for the weighted hub-omitted and >=360-leg theorems."""
from itertools import product
from fractions import Fraction as F
from random import Random
from math import factorial
from importlib.machinery import SourceFileLoader
from pathlib import Path
_m=SourceFileLoader("leg_counts",str(Path(__file__).with_name("spider-many-active-agent41.py"))).load_module()
add,trim,shift,conv,mul,coef,lr,ulc,e_num,tables=(_m.add,_m.trim,_m.shift,_m.conv,_m.mul,_m.coef,_m.lr,_m.ulc,_m.e_num,_m.tables)


def symuni(p,degree):
    p=tuple(coef(p,i) for i in range(degree+1))
    return min(p)>=0 and p==p[::-1] and all(p[i]<=p[i+1] for i in range(degree//2))


def pad(p,n):
    return tuple(coef(p,i) for i in range(n))


def sub(p,q):
    return tuple(coef(p,i)-coef(q,i) for i in range(max(len(p),len(q))))


def leg_fibers(L):
    # Status 0 selected both, 1 omitted both, 2 differential.
    # Hub is omitted both.  Each assignment is checked against every
    # closed neighborhood of the nonhub vertices for each color.
    fibers=[];checked=decomposed=0
    for st in product(range(3),repeat=L):
        d=st.count(2);p=[0]*(d+1);q=[0]*(d+1)
        for bits in product(range(2),repeat=d):
            bit=iter(bits);a=[1];b=[1];first=-1
            for i,s in enumerate(st):
                if s==2:
                    r=next(bit);a.append(r);b.append(1-r)
                    if i==0:first=r
                else:a.append(s);b.append(s)
            if any(all(a[v-1:min(L,v+1)+1]) or all(b[v-1:min(L,v+1)+1]) for v in range(1,L+1)):continue
            (q if first==1 else p)[sum(bits)]+=1
        checked+=1
        if st[0]==2:
            assert p==q[::-1]
            if not any(p):continue
            assert lr(p,q) and lr(q,shift(tuple(p)))
            B=[];z=0
            for x,y in zip(p,q):z+=x-y;B.append(z)
            A=[x-y for x,y in zip(p,B)]
            assert B[-1]==0 and symuni(B[:-1],d-1) and symuni(A,d)
            assert pad(add(tuple(A),tuple(B)),d+1)==tuple(p)
            assert pad(add(tuple(A),shift(tuple(B))),d+1)==tuple(q)
            decomposed+=1
        else:
            if not any(p):continue
            assert symuni(p,d)
        fibers.append((st[0],tuple(p),tuple(q),d))
    return fibers,checked,decomposed


def test_fibers():
    fibers=[];checked=decomposed=0
    for L in range(1,9):
        fs,a,b=leg_fibers(L);fibers.extend(fs);checked+=a;decomposed+=b
    rng=Random(41360)
    for _ in range(12000):
        legs=rng.choices(fibers,k=rng.randint(1,9))
        d=sum(x[3] for x in legs)
        allp=mul(add(p,q) if s==2 else p for s,p,q,_ in legs)
        if any(s==0 for s,*_ in legs):
            v=allp
        elif not any(s==2 for s,*_ in legs):
            v=(0,)
        else:
            v=sub(sub(allp,mul(p for s,p,q,_ in legs)),mul(q if s==2 else p for s,p,q,_ in legs))
        assert symuni(v,d),(legs,v,d)
    print('leg fiber statuses',checked,'; nonzero first-color decompositions',decomposed,'; mixed hub-fixed fibers 12000',flush=True)


def test_adjacent(H,K):
    rows=0
    for L in range(1,len(H)):
        for p in (H[L],K[L]):
            for j in range(len(p)-1):
                e0=F(*e_num(p,j,0));e1=F(*e_num(p,j+1,0))
                assert 0<=e0-e1<=6;rows+=1
    print('sharper local expectation differences',rows,flush=True)


def test_event(H,K):
    rng=Random(41919);rows=0
    for _ in range(100):
        L=rng.randint(3,40);Ls=[rng.randint(1,25) for _ in range(rng.randint(3,10))]
        W=mul((H,K)[rng.randrange(2)][l] for l in Ls)
        A=conv(H[L],W);B=conv(K[L],W);D=sub(A,B);N=L+sum(Ls)
        assert lr(B,D) and lr(D,shift(B,2))
        for j in range(max(11,(N+3)//4),len(B)):
            eA=F(*e_num(A,j,0));eB=F(*e_num(B,j,0));p=F(coef(D,j),A[j]);
            assert 0<=eA-eB<=19*p,(L,Ls,j,eA,eB,p)
            rows+=1
    print('event-weighted expectation comparisons',rows,flush=True)


def large_spider(Ls,H,K,J):
    N=sum(Ls);k=sum(L!=2 for L in Ls);b=Ls.count(2)
    U=mul(H[L] for L in Ls);K0=mul(K[L] for L in Ls);Z=mul(J[L] for L in Ls);V=trim(sub(K0,Z));R=add(U,shift(V));
    M=max(i for i,x in enumerate(U) if x==max(U));lo=3*(N+2)//11
    assert lr(V,U) and all(V[j]**2>=coef(V,j-1)*coef(V,j+1) for j in range(len(V)))
    assert all(R[i]>R[i-1] for i in range(1,lo+1))
    assert all(coef(R,i)>=coef(R,i+1) for i in range(M+1,len(R)))
    rows=0
    for i in range(lo+1,M+1):
        j=i-2;assert 4*j>=N
        if coef(V,j):
            assert 100*coef(V,j)>=99*coef(K0,j)
        assert R[i]**2>coef(R,i-1)*coef(R,i+1);rows+=1
    mode=max(i for i,x in enumerate(R) if x==max(R))
    assert all(R[i-1]<=R[i] for i in range(1,mode+1)) and all(R[i]>=R[i+1] for i in range(mode,len(R)-1))
    return (len(Ls),N,k,b,rows,M,mode)


def exp_lower(x,n):return sum(x**i/F(factorial(i)) for i in range(n+1))


def constants():
    # max exp(-s)*(19s+1/100)^2 <=200
    assert exp_lower(F(2)-F(1,1900),7)>F(4*19*19,200)
    # k>=81, s>=81/22, decreasing beyond maximum; bound <=150
    s=F(81,22);assert exp_lower(s,8)>(19*s+F(1,100))**2/150
    def upper(N,C):return F(300,99)*(1+F(28,N))*(1+F(8,N))*C/(N+1)
    assert upper(640,200)<1 and upper(491,150)<1
    assert 168*(229+24)*100<2**24
    print('exact rational constants PASS',flush=True)


if __name__=='__main__':
    constants();test_fibers();H,K,J=tables(250);test_adjacent(H,K);test_event(H,K)
    rng=Random(4136)
    tests=[[2]*360,[1]*80+[2]*280,[3]*80+[2]*280,[1]*229+[2]*131,[3]*229+[2]*131,
           [2]*279+[rng.choice([3,4,7,9,12]) for _ in range(81)],
           [2]*131+[rng.choice([1,3,4,5,8]) for _ in range(229)],
           [2]*400+[250],[2]*359+[250]]
    for Ls in tests:print('large spider (t,N,k,b,central rows,U-mode,R-mode):',large_spider(Ls,H,K,J),flush=True)
    print('PASS')
