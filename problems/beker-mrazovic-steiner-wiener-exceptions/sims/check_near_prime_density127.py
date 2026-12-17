#!/usr/bin/env python3
"""Exact finite checks for near-prime signed residues and order confinement."""
from math import comb, isqrt
from fractions import Fraction
from random import Random

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def signed(x,p,g):
    t=x%p-(p-g)
    return 0 if t<0 else (-1)**t*comb(g-1,t)

def check_tree(par,p,g,exact=True):
    n=len(par); k=p-g; h=n%p
    a=[1]*n
    for v in range(n-1,0,-1): a[par[v]]+=a[v]
    a=a[1:]
    z=(n-1)*signed(n,p,g)-sum(signed(x,p,g)+signed(n-x,p,g) for x in a)
    if exact:
        val=(n-1)*comb(n,k)-sum(comb(x,k)+comb(n-x,k) for x in a)
        assert val%p==z%p
    if 3*h>=p and 3*h<=2*p and 10*g<=p:
        assert 10*n*2**(g-1)>=p*abs(z)
        M=max((p-1).bit_length(),2**(g-1))
        if n*100*M<=p*p:
            assert abs(z)*10<=p
            assert not (4*(z%p)>=p and 4*(z%p)<=3*p)

def check_order(p,g):
    assert prime(p) and p%2 and g%2 and 10*g<=p
    M=max((p-1).bit_length(),2**(g-1))
    assert 1000*M<=p
    k=p-g; h=p//2; b=p//10; cap=p*p//(100*M)
    n=cap-(cap-h)%p
    assert 200*M*n>=p*p and 400*M*(n-1)>=p*p
    assert n-b>=k
    G=(n-1)*comb(n-1,k-1)
    U=(n-b-1)*comb(n-b,k)
    assert U<G,(p,g,n)
    delta=n*comb(n,k-1)-G
    assert delta>=comb(n-1,k-1) and delta>=4*p
    middle=(3*p)//4-(p+3)//4+1
    assert (delta//p)*middle*4>=delta
    assert 3*((n-b+1)%p)>=p and 3*(n%p)<=2*p
    assert n*100*M<=p*p
    return n

def factors(x):
    out=[]
    for p in range(2,isqrt(x)+1):
        if x%p==0:
            out.append(p)
            while x%p==0:x//=p
    if x>1:out.append(x)
    return out

def check_factor(d):
    F=Fraction(1); terms={1:Fraction(1)}
    for l in factors(d):
        if l==2:continue
        F*=Fraction(l-1,l-2)
        terms.update({m*l:v/Fraction(l-2) for m,v in list(terms.items())})
    assert all(d%m==0 for m in terms) and sum(terms.values())==F
    return F

def main():
    rng=Random(127151215)
    residues=trees=orders=0
    for p in [11,23,41,71,101,151]:
        for g in range(1,p//10+1,2):
            for x in range(3*p+1):
                assert comb(x,p-g)%p==signed(x,p,g)%p
                residues+=1
            for _ in range(30):
                n=rng.randrange(2,240)
                check_tree([-1]+[rng.randrange(v) for v in range(1,n)],p,g)
                trees+=1
            for n in (p+p//2,2*p+p//2,3*p+p//2):
                check_tree([-1]+[0]*(n-1),p,g)
                check_tree([-1]+list(range(n-1)),p,g)
                trees+=2
    for p,g in [(20011,1),(20011,5),(30011,3),(40009,5)]:
        check_order(p,g);orders+=1
    total=Fraction(0)
    for d in range(1,1001):
        total+=check_factor(d)
    assert total<3000
    print(f"PASS: {residues} signed Lucas values, {trees} rooted-tree checks, {orders} exact order boundaries, 1000 divisor expansions")
    assert residues>1000 and trees>100 and orders==4

if __name__=="__main__":
    main()
