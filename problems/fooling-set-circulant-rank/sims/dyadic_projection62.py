#!/usr/bin/env python3
"""Exact finite diagnostics for dyadic projection payments; not the universal proof."""
from itertools import product
from math import gcd


def prime(n):
    return n >= 2 and all(n % d for d in range(2, int(n**0.5)+1))


def invariant_sets(p, a):
    n = p**a
    cells = [{x for x in range(n) if n//gcd(x,n) == p**j}
             for j in range(a+1)]
    return [set().union(*(c for i,c in enumerate(cells) if mask>>i&1))
            for mask in range(1,1<<len(cells))]


def product_sets(p,a,q,c):
    P,Q=p**a,q**c
    cells=[{(x,y) for x in range(P) for y in range(Q)
            if P//gcd(x,P)==p**i and Q//gcd(y,Q)==q**j}
           for i in range(a+1) for j in range(c+1)]
    return [set().union(*(cell for i,cell in enumerate(cells) if mask>>i&1))
            for mask in range(1,1<<len(cells))]


def conditions(p,a,q,c,H):
    P,Q=p**a,q**c
    return (H>=max(P,Q) and
            (a==1 or (p*(p-1)-1)*H>=p*(p-1)*Q-1) and
            (c==1 or (q*(q-1)-1)*H>=q*(q-1)*P-1) and
            (p+q-4)*H >= (p-1)*Q+(q-1)*P-1)


def main():
    one=two=graphs=profiles=single=general=equal=0
    for p,a in [(3,1),(3,2),(3,3),(3,4),(5,1),(5,2),(7,1),(7,2),(11,1)]:
        n=p**a; sets=invariant_sets(p,a)
        for U,V in product(sets,repeat=2):
            assert len({(u+v)%n for u in U for v in V})<=len(U)+len(V)-1
            one+=1
    for p,a,q,c in [(3,1,5,1),(3,2,5,1),(3,1,7,2),(3,2,5,2)]:
        P,Q=p**a,q**c; sets=product_sets(p,a,q,c)
        for R in sets:
            s=len({x for x,y in R}); t=len({y for x,y in R})
            if any(x and y for x,y in R):
                assert len(R)>=s+t; graphs+=1
        # All pairs for <= 6 cells; deterministic sampling for 9 cells.
        for i,L in enumerate(sets):
            for j,R in enumerate(sets):
                if len(sets)>100 and (37*i+19*j)%503: continue
                s=len({x for x,y in R}); t=len({y for x,y in R})
                S={((x+u)%P,(y+v)%Q) for x,y in L for u,v in R}
                assert len(S)<=len(L)+Q*(s-1)+P*(t-1)
                two+=1
    primes=[p for p in range(3,50,2) if prime(p)]
    for p,q in product(primes,repeat=2):
        if p==q:continue
        for a,c,b in product(range(1,5),range(1,5),range(2,25)):
            P,Q,X=p**a,q**c,2**b; H=X//2; B=max(P,Q)
            if X>=3*B-1:
                assert conditions(p,a,q,c,H); general+=1
            if a>=2 and c==1 and 5*X>=12*B-2:
                assert conditions(p,a,q,c,H); single+=1
            if not conditions(p,a,q,c,H):continue
            for u,v,d in [(p,P,Q),(q,Q,P)]:
                D=u
                while D<=v:
                    phi=D-D//u
                    assert (phi-1)*H >= (D-phi)*d
                    if D==u: assert (D-1)*(H-d)>=0
                    else: assert (u*(u-1))*(H-d)>=H-1
                    D*=u
            assert (H-Q)*(p-1)+(H-P)*(q-1)>=2*H-1
            profiles+=1
    for p in primes:
        for a in range(2,7):
            P=p**a
            for j in range(1,a):
                d=p**j; q=P-d+1
                if not prime(q):continue
                D=(d-d//p-1)*(q-1)
                for b in range(2,25):
                    X=2**b
                    target=min(P+X*q-1,X+P*q-1)
                    bound=(X+1)*(q-1)+1+D
                    if bound<target: assert (P,d,q,X)==(9,3,7,8)
                    equal+=1
    assert conditions(3,3,19,1,32)
    assert conditions(5,2,3,3,64)
    print(f'PASS one_dim={one} projection_pairs={two} mixed_graphs={graphs} '
          f'profiles={profiles} general_ratio={general} simple_ratio={single} equal_weight={equal}')

if __name__=='__main__':main()
