"""Exact rational diagnostics for forest-truncated hazards and augmentation.
No external dependencies. The analytic manuscript proves the general theorem.
"""
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
from random import Random
import math


def subsets(a):
    a = tuple(a)
    for k in range(len(a)+1):
        yield from combinations(a,k)


def union(sets):
    return frozenset().union(*sets)


def connected(G, C):
    if not C:
        return False
    seen = {C[0]}
    while True:
        old = len(seen)
        seen |= {j for j in C if any(G[j] & G[i] for i in seen)}
        if len(seen) == old:
            return len(seen) == len(C)


def tree(G, C):
    return connected(G,C) and sum(len(G[i]) for i in C) == len(C) + len(union(G[i] for i in C)) - 1


def masses(n,p):
    return [(frozenset(c), p**len(c)*(1-p)**(n-len(c))) for c in subsets(range(n))]


def bounds(G,R,p,t,labels):
    """Return exact alternating tree polynomial, original-tree sums L,B."""
    L = Counter(); B = Counter(); ell = Q(0)
    for C in subsets(labels):
        j = len(C)
        if not (1 <= j <= t+1 and tree(G,C)):
            continue
        U = union(R[i] for i in C)
        w = p**len(U)
        L[j] += w
        if j <= t:
            if connected(R,C):
                ell += (-1)**j*w
            V = union(G[i] for i in C)
            for f in labels:
                if f not in C and len(V & G[f]) >= 2:
                    B[j] += p**len(U | R[f])
    return ell,L,B


def hazard_error(L,B,p,t):
    return 2*(t+1)*L[t+1]+(2+p)*sum(B.values())+p*sum(j*L[j] for j in range(2,t+2))


def checks(G,R,p,t):
    labels = tuple(range(len(G)))
    n = 1+max(union(G))
    M = masses(n,p)
    occ = [(frozenset(i for i in labels if R[i] <= A),w) for A,w in M]
    H = Q(0); prev = Q(1)
    for i in labels:
        after = sum(w for S,w in occ if not any(j<=i for j in S))
        H += (prev-after)/prev
        prev = after
    ell,L,B = bounds(G,R,p,t,labels)
    E = hazard_error(L,B,p,t)
    assert abs(H+ell)<=E,(G,R,p,t,H,ell,E)
    # The log remainder is bounded separately. Check a numerical sanity
    # version only (the primary hazard check above is exact).
    assert abs(math.log(float(prev))-float(ell)) <= float(E+2*p*L[1])+1e-12
    # Audit traversal uniqueness and boundary multiplicities exactly.
    visits=Counter(); den=Counter(); bdry=Counter()
    def walk(C,D):
        C=tuple(sorted(C)); visits[C]+=1
        V=union(R[i] for i in C)
        N=tuple(j for j in D if R[j]&V); F=tuple(j for j in D if j not in N)
        for f in N: den[C,f]+=1
        for J in subsets(N):
            T=tuple(sorted(C+J))
            if len(T)>t or not tree(G,T): continue
            for f in N:
                if f not in J and (len(T)==t or not tree(G,tuple(sorted(T+(f,))))):
                    bdry[T,f]+=1
            if J: walk(T,F)
    for e in labels: walk((e,),tuple(range(e)))
    expected={C for C in subsets(labels) if 1<=len(C)<=t and tree(G,C) and connected(R,C)}
    assert set(visits)==expected and all(v==1 for v in visits.values())
    assert all(v<=1 for v in den.values()) and all(v<=2 for v in bdry.values())
    # Pointwise downset pairing; any active subfamily of the neighbors.
    for C in expected:
        V=union(R[i] for i in C)
        N=tuple(j for j in labels if j not in C and R[j]&V)
        for A in subsets(N):
            allowed=[J for J in subsets(A) if len(C)+len(J)<=t and tree(G,tuple(sorted(C+J)))]
            val=sum((-1)**len(J) for J in allowed)
            if not A: assert val==1; continue
            f=A[0]
            edge=sum(f not in J and tuple(sorted(J+(f,))) not in allowed for J in allowed)
            assert abs(val)<=edge
    # Exact expected residual bounds under the true selected-label law.
    pbar=2*p-p*p
    _,La,Ba=bounds(G,G,pbar,t,labels)
    expected_L=Counter(); expected_B=Counter()
    for A,prob in M:
        S=tuple(i for i in labels if G[i]<=A)
        U=union(G[i] for i in S)
        residual=[G[i]-U for i in labels]
        outside=tuple(i for i in labels if i not in S)
        assert all(residual[i] for i in outside)
        _,Ls,Bs=bounds(G,residual,p,t,outside)
        for j,v in Ls.items(): expected_L[j]+=prob*v
        for j,v in Bs.items(): expected_B[j]+=prob*v
    assert all(v<=La[j] for j,v in expected_L.items())
    assert all(v<=Ba[j] for j,v in expected_B.items())
    # Independent two-sample augmentation, exactly on every site subset.
    for C in subsets(range(n)):
        C=frozenset(C)
        assert sum(prob*p**len(C-A) for A,prob in M)==pbar**len(C)


def main():
    rng=Random(8020261215)
    families=[
        [frozenset(x) for x in z] for z in [
          ((0,1,2),(2,3,4),(4,5,6),(0,5,6)),
          ((0,1,2),(0,1,2),(0,1,3)),
          ((0,1),(1,2),(2,3),(3,0)),
          ((0,),(0,),(1,)),
          ((0,1,2),(2,3,4),(2,5,6),(0,3,5)),
        ]]
    for _ in range(65):
        n=rng.randrange(3,8); h=rng.randrange(1,min(4,n)+1)
        families.append([frozenset(rng.sample(range(n),h)) for j in range(rng.randrange(1,7))])
    count=0
    for G in families:
        for p in (Q(1,5),Q(1,3),Q(1,2)):
            for t in (1,2,len(G)):
                R=[frozenset(rng.sample(sorted(s),rng.randrange(1,len(s)+1))) for s in G]
                checks(G,R,p,t); count+=1
    print(f'PASS: {count} exact hazard / traversal / downset / augmentation cases')

if __name__=='__main__': main()
