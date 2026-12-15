#!/usr/bin/env python3
"""Exact finite regression checks, not a proof of CFSG or infinite-family claims."""
from itertools import product, combinations
from math import gcd, prod, factorial
from fractions import Fraction

def feasible_constant():
    exceptions = []
    for a in range(2, 101):
        for b in range(a, 301):
            lo = max(a*b, (9*a*a*b*b + 63)//64)
            hi = (b-1)*(a*a-a+1)
            exceptions.extend((a,b,n) for n in range(lo,hi+1))
    expected = [(2,3,6),(2,4,9),(3,3,12),(3,3,13),(3,3,14),
                (3,4,21),(4,4,36),(4,4,37),(4,4,38),(4,4,39)]
    assert exceptions == expected
    # Certify the finite exceptional subgroup interval sizes.
    for a,b,n,h,cyclic in [(2,3,6,2,1),(3,3,12,3,1),(3,3,13,13,1),
                            (3,3,14,7,1),(3,4,21,3,1),(4,4,36,4,0),
                            (4,4,37,37,1),(4,4,38,19,1),(4,4,39,13,1)]:
        assert n%h == 0 and h>=a
        assert (h//a if cyclic else 1)*(n//h) >= b
    for moduli,want in [((9,),True),((3,3),False)]:
        G=list(product(*map(range,moduli)))
        plus=lambda x,y:tuple((u+v)%m for u,v,m in zip(x,y,moduli))
        exists=any(len({plus(x,y) for x in A for y in B})==8
                   for A in combinations(G,2) for B in combinations(G,4))
        assert exists==want
    print("PASS product-feasible endpoint arithmetic and both order-nine groups")

def lie_arithmetic():
    checked=0
    for q in [2,3,4,5,7,8,9,16,25]:
        for r in range(1,51):
            # A_r and ^2A_r.
            d=r+1; N=d*(d-1)//2
            for unitary in [False,True]:
                z=gcd(d,q+1 if unitary else q-1)
                n=q**N*prod(q**i-((-1)**i if unitary else 1)
                             for i in range(2,d+1))//z
                if unitary:
                    t=((q*q-1)**(d//2) if d%2 else
                       (q*q-1)**(d//2-1)*(q-1))
                else: t=(q-1)**r
                B=q**N*t//z
                P=B*(3**((r+1)//2) if q==2 and not unitary else 1)
                assert 18*P*P>=n, (q,r,unitary)
                checked+=1
            # B_r, C_r.
            N=r*r; z=gcd(2,q-1)
            n=q**N*prod(q**(2*i)-1 for i in range(1,r+1))//z
            B=q**N*(q-1)**r//z
            P=B*(3**((r+1)//2) if q==2 else 1)
            assert 18*P*P>=n
            checked+=1
            if r>=4:
                for eps in [1,-1]:
                    N=r*(r-1); z=gcd(4,q**r-eps)
                    n=q**N*(q**r-eps)*prod(q**(2*i)-1 for i in range(1,r))//z
                    B=q**N*(q-1)**(r-1)*(q-eps)//z
                    k=(r+1)//2 if eps==1 else (r-1)//2
                    P=B*(3**k if q==2 else 1)
                    assert 18*P*P>=n, (q,r,eps)
                    checked+=1
    for m in range(32,101):
        k=(3*m+3)//4
        assert factorial(k)**2>2*factorial(m)
    print("PASS",checked,"classical order and parabolic index arithmetic cases; alternating factorial inequality")

def even_subset(X,k,inv):
    assert k%2==0 and 0<=k<=len(X)
    singles=[];pairs=[];seen=set()
    for x in sorted(X):
        if x in seen: continue
        y=inv(x);assert y in X
        seen.update((x,y))
        if x==y:singles.append(x)
        else:pairs.append((x,y))
    out=set()
    for x,y in pairs:
        if len(out)==k: break
        out.update((x,y))
    out.update(singles[:k-len(out)])
    assert len(out)==k and all(inv(x) in out for x in out)
    return out

def abelian_case(moduli,a,b):
    G=list(product(*map(range,moduli))); n=len(G);zero=(0,)*len(moduli)
    plus=lambda x,y:tuple((u+v)%m for u,v,m in zip(x,y,moduli))
    inv=lambda x:tuple(-u%m for u,m in zip(x,moduli))
    invol=[x for x in G if x!=zero and inv(x)==x]
    assert 36*a*b<=n and (n%2==0 or a%2==b%2==0)
    if a==1 or b==1:
        swapped=b==1 and a!=1
        if swapped:a,b=b,a
        z=invol[0];A={z}; avail=set(G)-{zero,z}
        if b%2:
            if len(invol)>1:w=invol[1]
            else: w=z;avail.add(z)
            B={w}|even_subset(avail-{w},b-1,inv)
        else:B=even_subset(avail,b,inv)
        if swapped:A,B=B,A;a,b=b,a
    else:
        x=a+2;y=b+2
        h=1;i=0
        while h*moduli[i]<x:h*=moduli[i];i+=1
        m=moduli[i];alpha=(x+h-1)//h
        if alpha%2==0 and alpha<m:alpha+=1
        beta=m//alpha
        if beta%2==0:beta-=1
        I=set(range(m)) if alpha==m else {j%m for j in range(-(alpha//2),alpha//2+1)}
        J={alpha*j%m for j in range(-(beta//2),beta//2+1)}
        X={v for v in G if v[i] in I and all(w==0 for w in v[i+1:])}
        Y={v for v in G if v[i] in J and all(w==0 for w in v[:i])}
        assert len(X)>=x and len(Y)>=y
        za=invol[0] if a%2 else zero
        zb=(invol[1] if a%2 and len(invol)>1 else invol[0]) if b%2 else zero
        U={plus(v,za) for v in X}-{zero};V={plus(v,zb) for v in Y}-{zero}
        common=U&V;assert len(common)<=1
        if common and not(a%2 and b%2 and len(invol)==1):
            w=next(iter(common))
            if a%2==0 or w!=za:U.remove(w)
            else:V.remove(w)
        A=({za}|even_subset(U-{za},a-1,inv)) if a%2 else even_subset(U,a,inv)
        B=({zb}|even_subset(V-{zb},b-1,inv)) if b%2 else even_subset(V,b,inv)
    assert len(A)==a and len(B)==b
    assert zero not in A and zero not in B
    assert all(inv(x) in A for x in A) and all(inv(y) in B for y in B)
    AB={plus(x,y) for x in A for y in B}
    assert len(AB)==a*b
    assert (zero in AB)==bool(a%2 and b%2 and len(invol)==1)
    return 1

def abelian_checks():
    checked=0
    for m in [(37,),(72,),(144,),(361,),(3,3,5,7),(2,2,2,2,2,2,3),
              (4,8,9),(2,3,5,7),(9,9,9),(2,2,4,4,4),(6,10,12),
              (16,27,5),(2,)*10,(3,)*7,(2,4,8,16)]:
        n=prod(m)
        for a in range(1,n//36+1):
            for b in range(1,n//(36*a)+1):
                if n%2 and (a%2 or b%2):continue
                checked+=abelian_case(m,a,b)
    print("PASS",checked,"symmetric abelian cardinality, identity and literal product checks")

def heisenberg_checks():
    checked=0
    for p in (5,7,11):
        G=list(product(range(p),repeat=3));n=len(G);e=(0,0,0)
        def mul(g,h):
            x,y,z=g;u,v,w=h
            return ((x+u)%p,(y+v)%p,(z+w+x*v)%p)
        def inv(g):
            x,y,z=g
            return (-x%p,-y%p,(x*y-z)%p)
        for a in range(2, min(30,n//24)+1,2):
            h=1 if a+1<=p else p if a+1<=p*p else p*p
            alpha=(a+1+h-1)//h
            if alpha%2==0:alpha+=1
            interval={j%p for j in range(-(alpha//2),alpha//2+1)}
            if h==1:X={g for g in G if g[:2]==(0,0) and g[2] in interval}
            elif h==p:X={g for g in G if g[1]==0 and g[0] in interval}
            else:X={g for g in G if g[1] in interval}
            A=even_subset(X-{e},a,inv)
            D={mul(inv(x),y) for x in A for y in A}
            assert len(D)<6*a
            for b in range(2,min(30,n//(12*a))+1,2):
                B=set()
                for _ in range(b//2):
                    DB={mul(d,t) for d in D for t in B}
                    x=next((x for x in G if x not in A and x not in DB and
                            inv(x) not in DB and mul(x,x) not in D),None)
                    assert x is not None
                    B.update((x,inv(x)))
                AB={mul(x,y) for x in A for y in B}
                assert len(B)==b and len(AB)==a*b and e not in AB and e not in B
                assert all(inv(y) in B for y in B)
                checked+=1
    print("PASS",checked,"nonabelian odd-order Heisenberg constructions")

if __name__=="__main__":
    feasible_constant()
    lie_arithmetic()
    abelian_checks()
    heisenberg_checks()
