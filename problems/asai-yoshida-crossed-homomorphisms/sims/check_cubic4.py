"""Finite diagnostics for the two exceptional congruence counts in the cubic-source proof.
No sampling of groups is needed: the congruence lemma holds for arbitrary coefficients.
"""
from itertools import product
from random import Random
from math import gcd


def count_elementary(p,n,A,T1,T2,L1,L2,c):
    # Count low-dimensional B equations and cyclic coefficient fibres.
    a,b=A
    d=gcd(gcd(a,b),p*p)
    sol=0
    for v0,v1,w0,w1 in product(range(p),repeat=4):
        v=(v0,v1);w=(w0,w1)
        if any((sum(T1[i][j]*w[j]-T2[i][j]*v[j] for j in range(2)))%p for i in range(2)):continue
        q=(sum(L1[i]*w[i]-L2[i]*v[i] for i in range(2))+c*(v0*w1-v1*w0))%p
        if (p*q)%d==0:sol+=d*p**(n+1)
    return sol


def cyclic_lift(p,n,L,M,c,eps):
    # Variables (s,t,r,w); count low solutions and lift high digits.
    total=0
    has_unit=any(a%p for a in L)
    for z in product(range(p),repeat=4):
        s,t,r,w=z
        if sum(a*x for a,x in zip(M,z))%p:continue
        f=sum(a*x for a,x in zip(L,z))+p*c*(s*w-eps*t*r)
        if f%p:continue
        if has_unit:total+=p**3
        elif f%(p*p)==0:total+=p**4
    return total*p**(n-1)


def cyclic_literal(p,n,L,M,c,eps):
    # Literal enumeration of all four variables modulo p^2 (higher digits free).
    total=0
    for z in product(range(p*p),repeat=4):
        s,t,r,w=z
        if sum(a*x for a,x in zip(M,z))%p:continue
        f=sum(a*x for a,x in zip(L,z))+p*c*(s*w-eps*t*r)
        total+=f%(p*p)==0
    return total*p**(n-1)


def elementary_literal(p,n,A,T1,T2,L1,L2,c):
    # literal cyclic coefficient count modulo p^2 for each B pair.
    a,b=A
    ans=0
    for v0,v1,w0,w1 in product(range(p),repeat=4):
        v=(v0,v1);w=(w0,w1)
        if any((sum(T1[i][j]*w[j]-T2[i][j]*v[j] for j in range(2)))%p for i in range(2)):continue
        q=(sum(L1[i]*w[i]-L2[i]*v[i] for i in range(2))+c*(v0*w1-v1*w0))%p
        ans+=sum((a*t-b*s+p*q)%(p*p)==0 for s,t in product(range(p*p),repeat=2))
    return ans*p**(n-1)


def main():
    rng=Random(20261208);N=0;literal=0
    for p in (2,3,5,7,11):
        for n in (3,4,8):
            for i in range(30):
                # force all three branches: some unit, nonzero multiples p, zero mod p^2
                scale=(1,p,p*p)[i%3]
                A=tuple((rng.randrange(p*p)*scale)%(p*p) for _ in range(2))
                vec=lambda m: tuple(rng.randrange(p) for _ in range(m))
                T1=(vec(2),vec(2));T2=(vec(2),vec(2));L1=vec(2);L2=vec(2);c=rng.randrange(p)
                E=count_elementary(p,n,A,T1,T2,L1,L2,c)
                assert E and E%p**(n+3)==0
                L=tuple((rng.randrange(p*p)*scale)%(p*p) for _ in range(4));M=vec(4);eps=int(n==3)
                C=cyclic_lift(p,n,L,M,c,eps)
                assert C and C%p**(n+3)==0
                N+=2
                if p<=3:
                    assert C==cyclic_literal(p,n,L,M,c,eps)
                    assert E==elementary_literal(p,n,A,T1,T2,L1,L2,c)
                    literal+=2
    print(f'{N} arbitrary-coefficient divisibility tests, {literal} literal counts, PASS')

if __name__=='__main__':main()
