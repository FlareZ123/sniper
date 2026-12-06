#!/usr/bin/env python3
"""Exact diagnostics for the higher-rank characteristic-two argument.

All polynomial identities are checked with integer arithmetic; evaluations of C
reuse the exact residue-field truncation in forest_spider_coprime_agent4.py.
These are diagnostics, not premises of the theorem.
"""
from collections import Counter
from itertools import combinations
from math import comb
import random
from forest_spider_coprime_agent4 import exact_valuation, vp


def add(a,b,scale=1,shift=0):
    z=dict(a)
    for i,c in b.items():
        z[i+shift]=z.get(i+shift,0)+scale*c
        if not z[i+shift]: del z[i+shift]
    return z


def mul(a,b):
    z=Counter()
    for i,c in a.items():
        for j,d in b.items(): z[i+j]+=c*d
    return {i:c for i,c in z.items() if c}


def powpoly(a,n):
    z={0:1}
    while n:
        if n&1: z=mul(z,a)
        n//=2
        if n: a=mul(a,a)
    return z


def divexact(a,n):
    assert all(c%n==0 for c in a.values())
    return {i:c//n for i,c in a.items() if c}


def odd(a): return {i:c for i,c in a.items() if i%2}


def mod2(a): return {i:1 for i,c in a.items() if c%2}


def diag_twist(a):
    """B(a)=(a(x)^2-a(x^2))/2, for integer Laurent polynomials."""
    return divexact(add(mul(a,a),{2*i:c for i,c in a.items()},-1),2)


def fpoly(L,k):
    if k==1: return {i:1 for i in range(1,L+1)}
    assert k==2
    f=Counter(i+j for i in range(1,L+1) for j in range(i,L+1))
    return dict(f)


def pair_block(c,k):
    S={};diag={}
    for L,ct in c.items():
        F=fpoly(L,k)
        S=add(S,F,ct)
        diag=add(diag,mul(F,F),ct)
    return divexact(add(mul(S,S),diag,-1),2)


def valuation(poly): return min((vp(c,2) for c in poly.values()),default=10**9)


def lift_identity(c,beta):
    B=diag_twist(c)
    assert valuation(B)>=beta
    support=sorted(mod2(c));a=min(support)
    assert all((L-a)%(2**beta)==0 for L in support)
    A={(L-a)//2**beta:1 for L in support}
    E={i//2:1 for i in A if i%2==0};O={i//2:1 for i in A if i%2}
    # Frobenius powers computed directly by the binary product formula.
    P={0:1}
    for k in range(beta):
        P=mod2(mul(P,{2**k*i:1 for i in A}))
    P=mod2(mul(mul(P,E),O))
    rhs={2*a+1+2*i:1 for i in P}
    lhs=mod2(odd(divexact(B,2**beta)))
    assert lhs==rhs,(c,beta,lhs,rhs)
    if lhs: assert max(lhs)<=2*max(support)-1
    return support,B


def tied_blocks(c,beta):
    """Direct integer-polynomial check of the combined first two pair blocks."""
    h=sum(c.values());M=1+sum(L*ct for L,ct in c.items());alpha=vp(h-1,2)
    assert alpha>2*beta
    S,B=lift_identity(c,beta);a,b=S[:2];L2,Lmax=S[-2:];eps=a%2
    B1=pair_block(c,1);B2=pair_block(c,2)
    assert valuation(B1)==beta
    assert mod2(B2)
    assert min(mod2(B2))==2*a+b+5
    # Cross-check the generating-function identity for B2.
    N=mod2(add(powpoly(mod2(c),3),{3*L:1 for L in S}))
    lhs=mod2(mul(B2,powpoly({0:1,1:1},5)))
    rhs={i+5:v for i,v in N.items()}
    assert lhs==rhs
    # Check the odd-degree identity after clearing the denominator.
    Q=mod2(add(divexact(B1,2**beta),B2))
    Qodd=odd(Q)
    assert Qodd
    # x^-2 (1+x)^2 (1+x^4) * odd Q equals the two polynomials in the proof.
    qtest=mod2(mul(Qodd,{0:1,2:1,4:1,6:1}))
    qtest={i-2:v for i,v in qtest.items()}
    pred=mod2(add(mul(odd(divexact(B,2**beta)),{0:1,4:1}),N,shift=3+eps))
    assert qtest==pred
    assert max(pred)==2*Lmax+L2+3+eps
    Ebound=2*Lmax+L2+5+eps
    assert min(Qodd)<=Ebound
    midpoint=(Lmax+L2)//2
    assert c.get(midpoint,0)>=2+int(midpoint in S)
    assert M-1>=2*Lmax+2*L2+a+h-5
    if a>=3: assert Ebound+alpha*(alpha+1)//2<M
    return M,alpha,min(Qodd)


def construct(beta,a,exponents,rng):
    # S=x^a A(x)^(2^beta), a natural integral lift of the desired odd support.
    A={i:1 for i in exponents}
    c={a+i:ct for i,ct in powpoly(A,2**beta).items()}
    # Add a multiple of 2^(beta+1) to arrange alpha>=2beta+1.
    h=sum(c.values());mod=2**(2*beta+2);step=2**(beta+1)
    assert (h-1)%step==0
    addcount=(1+2**(2*beta+1)-h)%mod
    assert addcount%step==0
    if addcount:
        L=a+rng.randrange(0,5);c[L]=c.get(L,0)+addcount
    c={L:ct for L,ct in c.items() if ct}
    assert vp(sum(c.values())-1,2)==2*beta+1
    return c


def main():
    rng=random.Random(40810948);lifts=0;tied=0;direct=0;noncritical=0
    # Independent random integer Laurent polynomials that happen to satisfy the
    # divisibility. This includes negative exponents (the shift in the proof).
    for _ in range(500):
        c={i:rng.randrange(0,9) for i in range(-4,7)}
        c={i:v for i,v in c.items() if v}
        S=mod2(c);beta=valuation(diag_twist(c))
        if S and 1<=beta<=4:
            lift_identity(c,beta);lifts+=1
    # Construct exact high-divisibility cases with several odd length types.
    for beta in (1,2,3,4):
        for _ in range(25):
            a=rng.randrange(1,8)
            # Include 0 and an odd index, so divisibility cannot exceed beta.
            e=sorted({0,1,rng.randrange(2,7)})
            c=construct(beta,a,e,rng)
            assert valuation(diag_twist(c))==beta
            lift_identity(c,beta);lifts+=1
            tied_blocks(c,beta);tied+=1
            shifted={L-a-10:ct for L,ct in c.items()}
            shifted[-20]=shifted.get(-20,0)+2**(beta+1)
            lift_identity(shifted,beta);lifts+=1
    # Small true hard cases: h=9 (alpha=3), beta=ell=1, a>=3, n=3.
    for a in range(3,8):
        for exps in ((0,1,2),(0,1,3),(0,2,5)):
            c={a+i:ct for i,ct in powpoly({i:1 for i in exps},2).items()}
            M,alpha,e=tied_blocks(c,1)
            assert alpha==3 and e<M
            v=exact_valuation(c,2,1,3,alpha+1)
            assert v<alpha,(c,v,alpha)
            direct+=1
    # Noncritical beta<ell or high block already above the constant.
    for a in (2,3,4):
        c={a+i:ct for i,ct in powpoly({0:1,1:1,2:1},2).items()}
        for n in (4,5):
            assert exact_valuation(c,2,1,n,4)<=3
            noncritical+=1
    print(f'PASS {lifts} Frobenius-lift checks, {tied} constructed tied-block identities, '
          f'{direct} exact hard rank-three evaluations, {noncritical} exact higher-rank evaluations')

if __name__=='__main__': main()
