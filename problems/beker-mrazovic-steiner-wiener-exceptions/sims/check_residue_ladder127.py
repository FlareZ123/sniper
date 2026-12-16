#!/usr/bin/env python3
"""Exact finite regression for residue-ladder switches; not the asymptotic proof."""
from collections import Counter
from math import comb, prod
from random import Random

A = [1]*135 + [2]*50 + [3]*15
B = [1]*104 + [2]*45 + [3]*51
LA = 3665167863557869107891970218909999943901104
LB = 44754704833480919637226646223776011568

def mulstep(P, d):
    Q = Counter()
    for i, c in P.items():
        Q[i] -= c
        Q[i+d] += c
    return {i:c for i,c in Q.items() if c}

def coeff(ds):
    P = {0:1}
    for d in ds:
        P = mulstep(P,d)
    return P

def norm(ds):
    return sum(map(abs,coeff(ds).values()))

def bn(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def f(n,k,a):
    return bn(n-1,k)-bn(a,k)-bn(n-a,k)

def g(n,k,r,a):
    return bn(n-a-r,k-r)+(-1)**r*bn(a,k-r)

def weight(n,k,ds,a=1):
    r=len(ds)
    return (-1)**(r+1)*sum(c*f(n,k,a+i) for i,c in coeff(ds).items())

def params(k,r):
    a2=50*(k//200)+1
    a3=15*(k//200)
    M=2**a2*3**a3
    if r==k:
        return k//200,0,k%200,0,1
    if r==2:
        return 0,0,2,0,1
    s=k-r
    if 8*(r-1)>=5*k:
        b=min(r//200,(2*r-k-a2)//150,(r-a3-s//2)//185)
        assert b>=0
        e=r-200*b
        assert 50*b+e-s>=a2
        assert 15*b+e-s//2>=a3
        return b,0,0,e,1
    if 1000*r>=542*k:
        lam=2**max(a2-max(2*r-k,0),0)*3**max(a3-max(r-s//2,0),0)
        return 0,0,0,r,lam
    return 0,r//200,r%200,0,M

def check_parameters():
    # Fixed exact slack C = 2^200 suffices for the block norm bound.
    # Use integer exponents: D^10000 <= 2^(7083k+2000000).
    # Avoid enormous exponentiation by exact bit-length ceilings, which
    # are stricter than the asserted C bound for these finite tests.
    count=0
    for k in range(4,1202,2):
        for r in range(2,k+1):
            a,b,u,e,lam=params(k,r)
            assert 200*(a+b)+u+e==r
            D=LA**a*LB**b*2**(u+e)*lam
            assert 10000*D.bit_length() <= 7083*k+2000000
            count+=1
    return count

def main():
    assert norm(A)==LA and norm(B)==LB
    assert LA**5<2**707 and LB**5<2**626
    assert (2**50*3**15)**5<2**369
    rng=Random(127)
    num=0
    for _ in range(1200):
        k=rng.randrange(2,13)*2
        r=rng.randrange(2,k+1)
        ds=[rng.choice([1,2,3,6,4,8,12]) for _ in range(r)]
        a=rng.randrange(1,k+1)
        n=10000+2*rng.randrange(100)
        w=weight(n,k,ds,a)
        assert w>0
        s=k-r
        for p in (2,3):
            t=sum(d%p==0 for d in ds)
            assert w % p**max(t-s//(p-1),0)==0
        if r==k:
            assert w==2*prod(ds)
        i=rng.randrange(r)
        d2=ds.copy();d2[i]*=2
        assert w<=weight(n,k,d2,a)<=2*w
        num+=1
    # Residue generators: exact CRT coverage on small moduli.
    crt=0
    for k in range(4,28,2):
        for n in range(100,114,2):
            w2=next(g(n,k,3,a) for a in range(1,k-1) if g(n,k,3,a)%2)
            w3=next(g(n,k,3,a) for a in range(1,k-1) if g(n,k,3,a)%3)
            for i,j in [(1,0),(2,1),(3,2),(4,3)]:
                m2,m3=2**i,3**j;M=m2*m3
                S={m3*a*w2+m2*b*w3 for a in range(m2) for b in range(m3)}
                assert len({s%M for s in S})==M
                crt+=1
    print('block norms exact; mixed difference checks:',num,
          'CRT checks:',crt,'parameter cases:',check_parameters())

if __name__=='__main__':
    main()
