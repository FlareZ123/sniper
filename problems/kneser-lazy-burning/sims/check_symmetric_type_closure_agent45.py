#!/usr/bin/env python3
"""Independent exact compressed and literal checks of the A45 symmetric-type theorem."""
from itertools import combinations, combinations_with_replacement
from math import gcd


def qsum(S, q):
    bits = 1
    for _ in range(q):
        nxt = 0
        for x in S:
            nxt |= bits << x
        bits = nxt
    return bits


def step(S, r, a, I):
    bits = qsum(S, r-1)
    return S | {t for t in I if a >= t and ((bits >> (a-t)) & 1)}


def active(S, r, a):
    bits = qsum(S, r-1)
    return {t for t in S if a >= t and ((bits >> (a-t)) & 1)}


def progression(T, r, a, I):
    if len(T) <= 1:
        return set(T)
    c = min(T)
    g = 0
    for t in T:
        g = gcd(g, t-c)
    assert (a-r*c) % g == 0
    R = {t for t in I if (t-c) % g == 0}
    return {t for t in R if (r-1)*min(R) <= a-t <= (r-1)*max(R)}


def literal_type_closure(S, r, a, I):
    while True:
        W = step(S, r, a, I)
        if W == S:
            return S
        S = W


def fast_close(S, r, a, I):
    rounds = 0
    prev_core = None
    prev_g = None
    while True:
        W = step(S, r, a, I)
        T = active(W, r, a)
        U = progression(T, r, a, I)
        W |= U
        rounds += 1
        if W == S:
            return W, rounds
        if len(U) >= 2:
            g = gcd(*(x-min(U) for x in U))
            if prev_g is not None:
                assert U != prev_core and prev_g % g == 0 and g < prev_g
            prev_g = g
        prev_core = U
        S = W


def check_scalar():
    cases = stable = active_nontriv = max_stages = 0
    for r in range(3,8):
        for k in range(1,11):
            for a in range(1,r*k//2+1):
                I = set(range(max(0,a-(r-1)*k), min(k,a)+1))
                # Reflection across the two ground classes gives the other a.
                vals = sorted(I)
                for mask in range(1 << len(vals)):
                    S = {v for i,v in enumerate(vals) if mask >> i & 1}
                    F = literal_type_closure(S, r, a, I)
                    T = active(F, r, a)
                    assert T == progression(T, r, a, I)
                    assert F == S | T
                    assert (F == I) == (T == I)
                    predicted, stages = fast_close(S, r, a, I)
                    assert predicted == F
                    assert stages <= 3+(k.bit_length()-1)
                    cases += 1
                    stable += (S == F)
                    active_nontriv += (len(T) >= 2)
                    max_stages = max(max_stages, stages)
    print('scalar exhaustive',cases,'stable',stable,'nontrivial active cores',active_nontriv,'max macro stages',max_stages)


def allowed(k):
    return {(0,0,k),(0,k,0),(k-1,0,1),(1,k-1,0),(k-2,1,1)}


def check_multiclass():
    cases = tuples = 0
    for r in range(3,13):
        for k in range(4,31):
            a = (k-1,k,(r-2)*k+1)
            S = allowed(k)
            target = set()
            for P in combinations_with_replacement(sorted(S),r-1):
                t = tuple(a[i]-sum(p[i] for p in P) for i in range(3))
                if min(t) >= 0:
                    assert sum(t)==k and t in S
                    target.add(t)
                tuples += 1
            assert target == S # every type participates in a partition
            assert (0,1,k-1) not in S
            # Explicit integral span: kD-(k-1)B-C=(1,0); B-D+(1,0)=(0,1).
            B,C,D = (0,k),(k-1,0),(1,k-1)
            e = tuple(k*D[i]-(k-1)*B[i]-C[i] for i in range(2))
            assert e == (1,0)
            assert tuple(B[i]-D[i]+e[i] for i in range(2)) == (0,1)
            cases += 1
    print('three-cell family',cases,'parameter cases',tuples,'complete type tuples')


def partitions(mask,k):
    if not mask:
        yield ()
        return
    p = mask & -mask
    vals = [1<<i for i in range(mask.bit_length()) if (mask>>i)&1 and (1<<i)!=p]
    for C in combinations(vals,k-1):
        z = p | sum(C)
        for Q in partitions(mask^z,k):
            yield (z,)+Q


def check_literal():
    r,k=3,4
    n=r*k
    X=(1<<(k-1))-1
    Y=((1<<k)-1)<<(k-1)
    full=(1<<n)-1
    Z=full^X^Y
    I={sum(1<<i for i in C) for C in combinations(range(n),k)}
    S={A for A in I if tuple((A&c).bit_count() for c in (X,Y,Z)) in allowed(k)}
    burned=set(S)
    witnesses=set()
    count=0
    for P in partitions(full,k):
        count += 1
        misses=[p for p in P if p not in S]
        if len(misses)==1:
            burned.add(misses[0])
        if not misses:
            witnesses.update(P)
    assert burned == S == witnesses and S != I
    print('literal r=3 k=4:',len(S),'seeds of',len(I),'vertices;',count,'partitions; all seeds active and no new forced vertex')

def tree_edges(inside,outside):
    inside,outside=sorted(inside),sorted(outside)
    assert inside and outside
    return [(inside[0],v) for v in outside]+[(u,outside[0]) for u in inside[1:]]


def basis_seeds(r,b,k):
    q=r-1
    a=q*b+1
    assert b>=3 and a<=k<a+b
    n=r*k
    X=set(range(a)); Y=set(range(a,a+b)); Z=set(range(a+b,n))
    P=set(sorted(Z)[:k-b]); remainder=sorted(Z-P)
    AA=[set(remainder[i*k:(i+1)*k]) for i in range(r-2)]
    B=Y|P
    D={min(X)}|(Y-{max(Y)})|P
    centers=sorted(P)[:r-2]
    available=[sorted(A) for A in AA]
    stars=[]; used=set(centers)
    for j,p in enumerate(centers):
        leaves=[]
        for i in range(r-2):
            c=1+(i==j)
            leaves+=available[i][:c]
            available[i]=available[i][c:]
        assert len(leaves)==q
        used.update(leaves)
        stars.extend((p,v) for v in leaves)
    remaining=Z-used
    zstar=min(remaining-P)
    links=[(p,zstar) for p in centers]
    T=tree_edges(D&X,X-D)+tree_edges(D&Y,Y-D)+stars+tree_edges(P&remaining,remaining-P)+links
    assert len(T)==n-3 and len(set(T))==n-3
    S=[B,D]+[(D-{u})|{v} for u,v in T if (u,v) not in links]+AA
    assert len(S)==n-1==len({frozenset(A) for A in S})
    types={(0,0,k),(0,b,k-b),(a,0,k-a),(1,b-1,k-b),(a-1,1,k-a)}
    assert all(tuple(len(A&C) for C in (X,Y,Z)) in types for A in S)
    pack=[B]+AA
    assert len(pack)==q and len(set().union(*pack))==q*k
    assert set(range(n))-set().union(*pack) not in S
    return S


def det_bareiss(M):
    M=[list(row) for row in M]
    n=len(M); sign=1; prev=1
    for i in range(n-1):
        if not M[i][i]:
            j=next((j for j in range(i+1,n) if M[j][i]),None)
            if j is None:return 0
            M[i],M[j]=M[j],M[i]; sign=-sign
        p=M[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                num=M[j][k]*p-M[j][i]*M[i][k]
                assert num%prev==0
                M[j][k]=num//prev
            M[j][i]=0
        prev=p
    return sign*M[-1][-1]


def check_minimum_basis():
    cases=0; max_n=0
    for r in range(3,7):
        for b in range(3,6):
            a=(r-1)*b+1
            for k in sorted({a,a+b-1}):
                S=basis_seeds(r,b,k)
                n=r*k
                M=[[r*int(v in A)-1 for A in S] for v in range(n-1)]
                assert abs(det_bareiss(M))==r**(n-2)
                cases+=1; max_n=max(max_n,n)
    print('minimum seed bases',cases,'exact integer determinants, max ground order',max_n)


if __name__ == '__main__':
    check_scalar()
    check_multiclass()
    check_literal()
    check_minimum_basis()
