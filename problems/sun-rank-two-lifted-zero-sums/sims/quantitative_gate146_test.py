#!/usr/bin/env python3
"""Exact arithmetic and finite regression checks for Agent146's new lemmas.

Not a complete Gate A certificate: checks constants, local inequalities, and
small-modulus witnesses/perturbations, not the inherited additive theorems,
maximal-convex geometry, or the universal analytic proof.
"""
from itertools import product
from fractions import Fraction


def cutoff():
    beta_inv = 737_280_000_000
    Q = max(100, 16*beta_inv, 32*20)
    J = Q*Q
    C0 = 120
    E = (1+4*C0)*J*J
    K = 12*Q*(240+2*J)+2
    D0 = 201_840_100
    R = 8*K*D0
    S = 2+J*(2*R+1)**2
    M = max(8*S*D0, 2*beta_inv)
    ell = (J-1).bit_length()
    Cg = 2*J*J*ell
    C = Cg+2*(S+Cg)*R
    coef = 6*M*(S+1)*R*R*(C+2)
    e = coef.bit_length()+2*J*ell+1
    assert 2*8**15 > 1616**2*3**15
    assert Fraction(8000,527) > 15
    assert 2*(1_920_000)*192_000 == beta_inv
    assert Fraction(1_920_000,192_000*8) >= 1
    assert Q == 11_796_480_000_000
    assert ell == 87 and coef.bit_length() == 1790
    assert e == 24213307627929600000000001791 and e < 2**95
    for v in (100000,beta_inv,Q,40*J,8*Q**3,8*(E+5)*D0,2*M):
        assert v.bit_length() < e
    eps = Fraction(1,168200)
    assert eps == Fraction(1,8*145**2)
    assert 144*(1+eps) < 145 and eps*4*145**2 == Fraction(1,2)
    assert (1+12/eps)/D0 == Fraction(1,100)
    assert 7*Fraction(97,100) > 6 and 6-Fraction(13,100)>5
    print("Explicit cutoff exponent:",e,"< 2^95; constants PASS")


def arithmetic():
    checks = 0
    for n in range(3,121):
        q = n//2
        max_t = q if n%2 else q-1
        for d in range(1,n-q+1):
            b = (d-1)//2
            assert b<q and 2*d-2<=n-1
            for A in range(d,2*d-1):
                for B in range(A+1):
                    m = A-B
                    # Maximal permissible prefix length is A-|B|.
                    if B<=q:
                        assert m+n-A+B<=n
                    else:
                        assert n-B<=q and m+2*n-A-B<=n
                    checks+=1
        for t in range(1,max_t+1):
            for m in range(2,n+1):
                if (m-1)*t>n-1: continue
                assert m+t<=n+1
                for A in range((n+m+1)//2,(n+2*t-2+m)//2+1):
                    if A<=n:
                        assert 0<=n-A<=q and m+2*(n-A)<=n
                    else:
                        assert A-n<=q and m+2*(A-n)<=n
                    checks+=1
        for D in range((n-1)//3+1 if n>=5 else 1):
            assert n-1-D>(n-q-1)//2
            assert n-1-3*D//2>=q
            if n%2==0:
                assert n-1-D-2>(q-1)//2
                assert n==4 or n-1-3*(D+2)//2>=1
            checks+=1
        # The half-height basis excludes all alternative diagonal directions.
        assert (n-q-1)//2<q
    print("Crossed-axis scalar inequalities:",checks,"PASS")


def finite_core_checks():
    checks = 0
    for n in range(3,9):
        q=n//2
        # All available short sums of the four core types.
        reductions={}
        for a,b,c,d in product(range(q+1),repeat=4):
            if a+b+c+d>n-1: continue
            x,y=a-b,c-d
            reductions.setdefault((x%n,y%n),set()).add((x%(n*n),y%(n*n)))
        for x,y in product(range(n),repeat=2):
            if (x,y)==(0,0): continue
            reps=reductions.get((x,y),set())
            if n%2:
                assert len(reps)==1
            elif (x,y)==(q,q):
                assert not reps
            elif x==q or y==q:
                assert len(reps)>=2
            else:
                assert len(reps)==1
            checks+=1
        # Hexagon is short-bad even for composite n. Exhaust count vectors.
        V=((1,0),(0,1),(1,1),(-1,0),(0,-1),(-1,-1))
        for counts in product(range(n),repeat=6):
            if not 0<sum(counts)<=n: continue
            x=sum(k*v[0] for k,v in zip(counts,V))
            y=sum(k*v[1] for k,v in zip(counts,V))
            if x%n==0 and y%n==0:
                assert x==y==0
            checks+=1
    print("Exact small-modulus core and hexagon cases:",checks,"PASS")


def local_polygon_weights():
    # Exhaust all endpoint and midpoint weights on 1/1000 grid restricted to
    # the near-edge equality regime. This exercises the midpoint alternative.
    Q=1000
    eta=10
    count=0
    for mid in range(Q-2*eta,Q+1):
        for a in range(Q+1):
            for b in range(max(0,2*Q-2*eta-mid-a),min(Q,2*Q-mid-a)+1):
                if 2*min(a,b)>Q-mid:
                    continue
                assert min(a,b)<=eta and max(a,b)>=Q-3*eta
                count+=1
    print("Near-equality edge weights:",count,"PASS")


if __name__=="__main__":
    cutoff()
    arithmetic()
    finite_core_checks()
    local_polygon_weights()
