#!/usr/bin/env python3
"""Exact diagnostics for the odd/odd prime-power rank theorem."""
from itertools import product
from math import gcd


def phi_power(p,j):
    return 1 if j==0 else p**j-p**(j-1)


def orders():
    cnt=0
    for p,q in product((3,5,7,11,13,17),repeat=2):
        if p==q: continue
        for a,b in product(range(1,7),repeat=2):
            P,Q=p**a,q**b
            if P<Q: continue
            A,B=phi_power(p,a),phi_power(q,b)
            assert A*B>=P+Q-1
            for i in range(1,b):
                assert A*phi_power(q,i)+B>=P+Q
            for j in range(1,a):
                d=p**j
                for i in range(1,b+1):
                    assert (phi_power(p,j)-1)*phi_power(q,i)>d-2
            cnt+=1
    return cnt


def restrictions():
    cnt=0
    for p in (3,5,7,11):
        for b in range(6):
            c=p**b
            if c>20000: continue
            for k in range(b+1):
                d=p**k; h=c//d
                assert sum(phi_power(p,i) for i in range(k+1,b+1))==c-d
                for u in range(c):
                    assert h//gcd(u%h,h)==max(1,(c//gcd(u,c))//d)
                    cnt+=1
    return cnt


def sign_orient(n):
    for s in product((0,1),repeat=(n-1)//2):
        yield [0]+list(s)+[1-v for v in reversed(s)]


def fiber_rows():
    # Scale every F0 and G by 2*p to check actual product identities.
    checked=0
    for p,Q in product((3,5,7,11),(3,5,7,9,11)):
        if Q%p==0: continue
        # Even F0, normalized delta row at x=0, top fiber G orientation.
        for H in sign_orient(p):
            F0=[2*p-(p-1)]+[-(p-1)]*(Q-1)
            G=[p-1-2*p*v for v in H]
            assert sum(G)==0
            assert F0[0]+G[0]==2*p
            assert sum(F0)!=0
            assert all((F0[y]+G[k])*(F0[-y]+G[-k])==0 for k in range(p) for y in range(Q) if (k,y)!=(0,0))
            checked+=1
        # Non-even F0, top G fixed on the nonzero lifts.
        for H in sign_orient(Q):
            F0=[2-2*p*v for v in H]
            G=[2*(p-1)]+[-2]*(p-1)
            assert sum(G)==0
            assert F0[0]+G[0]==2*p
            assert sum(F0)!=0
            assert all(F0[y]+F0[-y]==4-2*p for y in range(1,Q))
            assert all((F0[y]+G[k])*(F0[-y]+G[-k])==0 for k in range(p) for y in range(Q) if (k,y)!=(0,0))
            checked+=1
        for h in (1,p,p*p,p**3):
            assert 2*Q-p*h*(Q-1)<0
            assert Q-p*h*(Q-2)<0
    return checked


if __name__=='__main__':
    print(f'PASS: {orders()} odd prime-power order pairs; {restrictions()} literal subgroup character restrictions; {fiber_rows()} exact fiber orientation profiles')
