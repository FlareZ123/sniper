#!/usr/bin/env python3
"""Exact endpoint-conductor certificates, dense balanced four-row family.

Uses only integer arithmetic. For 2m/3 <= k <= m, compare the normalized
monic endpoint words by three large roots, then lift without scaling.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import factorial, prod
from DenseFour61 import shape, literal, blocks


def mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): out[i+j]+=a*b
    return out


def factors(hs):
    return Counter(h for b in hs for h in range(1,b))


def quotient(m,k,t,s0,s1):
    """Integer quotient P / (H_m H_k), specialize s=s0+s1*z, t constant."""
    _,_,words,M,_=shape(m,k)
    common=factors([m,k]); d=3*m-k+1
    p=[0]*(d+1)
    for C in range(8):
        fs=factors(words[C]); assert all(fs[h]>=a for h,a in common.items())
        fs.subtract(common)
        z=[M[C]*t**C.bit_count()]
        for h,a in fs.items():
            for _ in range(a): z=mul(z,[t+h*s0,h*s1])
        # (j*s-t), one per adjacent internal cut boundary in each block.
        for i,j in blocks(C):
            for h in range(1,j-i): z=mul(z,[h*s0-t,h*s1])
        assert len(z)==d+1-C.bit_count()
        for j,v in enumerate(z):p[j]+=v
    return p


def carry(c,A):
    """Signed Euclidean carry in t,(t+s),(t+As) words. No scaling."""
    d=len(c)-1; a=defaultdict(int,{(b,0):v for b,v in enumerate(c)})
    for b in range(d,0,-1):
        for j in range(d-b+1):
            q,r=divmod(a[b,j],A);a[b,j]=r
            a[b-1,j]+=(A-1)*q;a[b-1,j+1]+=q
    return a, min(a[0,j] for j in range(d+1))>=0


def small(m,k):
    A=4*m-k-3;d=3*m-k+1
    # c is the signed integer polynomial in t^(d-b)(t+s)^b.
    c=quotient(m,k,1,-1,1)
    a,ok=carry(c,A)
    # Independent endpoint test and exact reconstruction at two positive t values.
    endpoint=quotient(m,k,A,-1,1)
    for t in (2,4):
        v=sum(v*t**(d-b-j)*(t+1)**b*(t+A)**j for (b,j),v in a.items())
        common=prod(range(t+1,t+m))*prod(range(t+1,t+k))
        assert t*common*v==literal(m,k,t),(m,k,t)
    return ok,min(endpoint),min(a[0,j] for j in range(d+1))


def scalar_checks():
    # m>=30, A>=87. First three roots r_i=A/i-1, s_i<=4.
    # prod r_i>=A^3/8, e2(r)>=A^2/2, e1(r)>=5A/3.
    A=87
    assert prod(F(1,i)-F(1,A) for i in (1,2,3))>=F(1,8)
    assert sum((F(1,i)-F(1,A))*(F(1,j)-F(1,A)) for i,j in ((1,2),(1,3),(2,3)))>=F(1,2)
    assert F(11,6)-F(3,A)>=F(5,3)
    assert F(3,5)*A*A/8>=48 and F(3,5)*A/2>=12
    # alpha <= 13/50; epsilon<=1/60. Outer-negative constant kernel K <= 11/20 A^3.
    assert F(30,118)<=F(13,50)
    assert F(30,88)**4<F(1,60)
    assert 2*F(A+1,A)*F(13,50)+F(A+3,A)**3/60<F(11,20)
    assert F(57,31)-F(11,20)*512/A**2>1
    # delta/beta <= 3/20, hence beta coefficient reserve.
    assert F(48,343)*F(31,30)*F(60,59)<F(3,20)
    assert (6+F(8,A))*F(3,20)<F(23,25)
    assert F(9,16)/(1+F(1,40))>F(27,50)
    assert F(2,25)*F(27,50)+F(1,2)-2*F(A+1,A)*F(13,50)**2>F(2,5)
    assert F(2,5)-F(11,20)*F(3,5)>=F(7,100)
    # epsilon/delta <=1/8? q=0 max at finite m ~.1, crude bound 1/5 enough.
    # m(2m+q-1)_3/(3m+q-2)_4 <= m/(3m+q-2) * ((2m+q+1)/(3m+q-1))^3
    assert F(30,88)*F(71,99)**3 < F(1,5)
    assert F(6*(A+1)+3*(A+2)+2*(A+3),A)/5<4
    # mass tail m>=130.
    m=130
    assert 7**m>=192*5**m*m**4*(4*m+1)**3
    assert F(m+1,m)**7<F(7,5)


def mass(m,k):
    A=4*m-k-3;d=3*m-k+1
    N=factorial(4*m)//factorial(m)**4
    mu=factorial(m-1)**3//factorial(k-1)
    return N*mu>=16*d*(A-1)*A**(d-1)


if __name__=='__main__':
    scalar_checks();print('PASS scalar checks',flush=True)
    bad=[];good=0
    for m in range(2,30):
        for k in range((2*m+2)//3,m+1):
            ok,ep,mn=small(m,k)
            if ok: good+=1
            else: bad.append((m,k,ep>=0,mn))
    print('small pass',good,'fail',len(bad),bad,flush=True)
    assert good==163 and not bad
    bad=[];good=0
    for m in range(30,130):
        for k in range((2*m+2)//3,m+1):
            if mass(m,k):good+=1
            else:bad.append((m,k))
    print('mass pass',good,'fail',bad,flush=True)
    assert good==2717 and not bad
    # The analytic endpoint reserve has independent exact cross-checks.
    checks=0
    for m in (30,31,40,65,129,130):
        for k in sorted({(2*m+2)//3,(5*m+5)//6,m}):
            A=4*m-k-3;d=3*m-k+1
            f=quotient(m,k,A,-1,1)
            N=factorial(4*m)//factorial(m)**4
            mu=factorial(m-1)**3//factorial(k-1)
            assert all(16*v>=N*mu*A for v in f[:-1]) and f[-1]>=0
            assert all(v>=d*(A-1)*A**d for v in f[:-1])
            checks+=len(f)
    print('PASS independent exact analytic endpoint checks',checks,flush=True)
