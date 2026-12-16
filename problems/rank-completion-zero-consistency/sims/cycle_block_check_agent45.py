#!/usr/bin/env python3
"""Exact finite diagnostics for the analytic block/purity theorem.
No external libraries. Vertices of a cycle are numbered cyclically.
A,P,S denote active vertices, positive edges, required-pure vertices.
Edge i joins vertex i to i+1. A support mask is 0,1,2 or 3.
"""
from fractions import Fraction as F
from itertools import product
from math import prod


def subsets(mask):
    s=mask
    while True:
        yield s
        if not s: return
        s=(s-1)&mask


def bits(xs):
    return sum(1<<i for i in xs)


def positive_mask(support):
    n=len(support)
    return bits(i for i in range(n) if support[i]&support[(i+1)%n])


def forbidden_positive(n,S):
    C=((1<<n)-1)^S
    return C.bit_count()<=1 or any(C==(1<<i)|(1<<((i+1)%n)) for i in range(n))


def zero_rule(n,A,P,S):
    allv=(1<<n)-1
    if A!=allv: return True
    Z=allv^P
    pure=S|Z|((Z<<1)&allv)|(Z>>(n-1))
    return pure!=allv or Z.bit_count()%2==0


def zero_obstruction_brute(n,S,T):
    for Z in range(1,1<<n):
        if Z.bit_count()%2==0 or n-Z.bit_count()<3: continue
        ok=True
        for i in range(n):
            d=((Z>>i)&1)+((Z>>((i-1)%n))&1)
            if (d==0 and not (S>>i&1)) or (d==2 and not (T>>i&1)):
                ok=False; break
        if ok: return True
    return False


def zero_obstruction_dp(n,S,T):
    for last in (0,1):
        states={(last,0,0)} # previous zero bit, parity, positive-edge count capped at 3
        for i in range(n):
            new=set()
            for prev,par,pos in states:
                for z in (0,1):
                    if i==n-1 and z!=last: continue
                    if prev+z==0 and not(S>>i&1): continue
                    if prev+z==2 and not(T>>i&1): continue
                    new.add((z,par^z,min(3,pos+1-z)))
            states=new
        if (last,1,3) in states: return True
    return False


def exact_factors(support,weights):
    n=len(support); v=[[F(0),F(0)] for _ in range(n)]
    for k in range(2):
        adj=[[] for _ in range(n)]
        for i,w in enumerate(weights):
            j=(i+1)%n; q=support[i]&support[j]
            if (q>>k)&1:
                assert w>0
                x=w/q.bit_count(); adj[i].append((j,x));adj[j].append((i,x))
        for i in range(n):
            if not (support[i]>>k)&1 or v[i][k]: continue
            v[i][k]=F(1); stack=[i]
            while stack:
                u=stack.pop()
                for j,w in adj[u]:
                    x=w/v[u][k]
                    if v[j][k]: assert v[j][k]==x
                    else: v[j][k]=x;stack.append(j)
    for i,w in enumerate(weights):
        j=(i+1)%n
        assert sum(v[i][k]*v[j][k] for k in range(2))==w
        assert bits(k for k in range(2) if v[i][k])==support[i]
    return v


def check_cycle(n):
    allv=(1<<n)-1
    # Independent exhaustive enumeration of all coordinate supports.
    oracle={}; opposite={}
    for q in product(range(4),repeat=n):
        A=bits(i for i,t in enumerate(q) if t)
        P=positive_mask(q)
        pure=bits(i for i,t in enumerate(q) if t in (1,2))
        for S in subsets(pure):
            oracle.setdefault((A,P,S),q)
            if P==allv and 1 in q and 2 in q: opposite.setdefault(S,q)
    checked=constructed=poscases=0
    for A in range(1<<n):
        possible=bits(i for i in range(n) if A>>i&1 and A>>((i+1)%n)&1)
        for P in subsets(possible):
            if A==allv and P.bit_count()==1: continue # impossible signed, all active
            for S in subsets(A):
                if P==allv: continue
                expected=zero_rule(n,A,P,S)
                assert ((A,P,S) in oracle)==expected,(n,A,P,S)
                checked+=1
                if expected and (n<=6 or checked%113==0):
                    weights=[F(1+(7*i+3*A+P)%11,1+(i+S)%7) if P>>i&1 else F(0) for i in range(n)]
                    exact_factors(oracle[A,P,S],weights);constructed+=1
    for S in range(1<<n):
        bad=forbidden_positive(n,S)
        assert (S in opposite)==(not bad),(n,S)
        if not bad:
            exact_factors(opposite[S],[F(i+2,1+(i+S)%3) for i in range(n)]);poscases+=1
        else:
            # In every support compatible with positive data, S has one pure axis,
            # and that axis occurs at every vertex. Its edge contributions coincide
            # with data except possibly on the one edge of the two-vertex complement.
            C=allv^S
            hole=next((i for i in range(n) if C==((1<<i)|(1<<((i+1)%n)))),None)
            w=[F(1)]*n; w[hole if hole is not None else 0]=F(1,2)
            for q in product((1,2,3),repeat=n):
                if any(S>>i&1 and t==3 for i,t in enumerate(q)) or positive_mask(q)!=allv:continue
                pure_axis=q[next(i for i in range(n) if S>>i&1)]
                assert pure_axis in (1,2) and all(t&pure_axis for t in q)
                doubles=[i for i in range(n) if q[i]==q[(i+1)%n]==3]
                assert not doubles or doubles==[hole]
                if doubles:
                    assert w[hole]<1 # alternating product forces contribution 1
                else:
                    assert prod(w[::2])!=prod(w[1::2])
    dpcases=0
    for T in range(1<<n):
        for S in subsets(T):
            assert zero_obstruction_brute(n,S,T)==zero_obstruction_dp(n,S,T),(n,S,T)
            dpcases+=1
    print(f'C{n}: {checked} support tests, {constructed} rational zero/path factorizations, {poscases} positive arbitrary-weight constructions, {dpcases} DP cases PASS')
    return checked,constructed,poscases,dpcases


def check_biclique():
    # The two forbidden local rank-two witnesses, with exact positive products.
    U=[(1,1),(1,0),(0,1)];V=[(1,1),(1,2)]
    M=[[sum(x*y for x,y in zip(u,v)) for v in V] for u in U]
    assert all(x>0 for row in M for x in row)
    assert M[0]==[M[1][j]+M[2][j] for j in range(2)]
    assert M[1][0]*M[2][1]-M[1][1]*M[2][0]!=0
    M=[[1,2],[2,1]]
    assert M[0][0]*M[1][1]<M[0][1]*M[1][0]
    # Cross-check C4 is a biclique: criterion on S,T agrees for all 3^4 pairs.
    n=4;allv=15
    for T in range(16):
        for S in subsets(T):
            biclique_bad=bool(S&5 and S&10)
            cycle_bad=forbidden_positive(n,S) or zero_obstruction_dp(n,S,T)
            assert biclique_bad==cycle_bad,(S,T)
    print('Biclique witnesses and all 81 C4/S,T cross-checks PASS')

if __name__=='__main__':
    check_biclique()
    for n in (4,6,8):check_cycle(n)
