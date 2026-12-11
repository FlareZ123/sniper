#!/usr/bin/env python3
"""Independent exact checks of a three-add/two-delete ordered-graph family.

The prefix DP uses an increasing-chain recurrence on each bipartite cut;
there is no MILP solver or floating-point arithmetic.  Literal matching
enumeration is a separate implementation used on small parameters.
"""
from itertools import combinations
from random import Random


def construction(r):
    assert r >= 3
    n = 4*r-1
    tokens = set(range(r+1, 3*r, 2))
    core = set(range(r+1, 3*r))
    base = {(i,j) for i in range(1,n+1) for j in range(i+1,n+1)
            if i in tokens or j in tokens or (i in core and j in core)
            or j-i >= n-r}
    plus = {(1,3*r-2), (2,3*r), (r+2,3*r+1)}
    minus = {(r+1,3*r), (r+3,3*r+2)}
    assert len(plus)==3 and len(minus)==2 and not plus&base and minus<=base
    return n, (base-minus)|plus


def longest_snn(n, E):
    # f[v] is the largest SNN in the prefix ending at v.  On reaching
    # cut c, f[0],...,f[c] are exact.  A crossing block straddling c is
    # an increasing chain of edges in [1,c] x [c+1,n].  The zeroth
    # column for row i is f[i], permitting arbitrary preceding blocks.
    f = [0]*(n+1)
    for c in range(1,n):
        f[c] = max(f[c],f[c-1])
        prev = [0]*(n-c+1)
        for i in range(1,c+1):
            cur = [f[i]]+[0]*(n-c)
            for t in range(1,n-c+1):
                j=c+t
                cur[t] = max(prev[t],cur[t-1],prev[t-1]+((i,j) in E))
            prev = cur
        for t in range(1,n-c+1):
            f[c+t] = max(f[c+t],prev[t])
    return max(f[n],f[n-1])


def patterns(k):
    if k==0:
        yield ()
        return
    for a in range(1,k+1):
        for rest in patterns(k-a):
            yield tuple((i,a+i) for i in range(a))+tuple((x+2*a,y+2*a) for x,y in rest)


def literal(n,E,k):
    count=0
    for S in combinations(range(1,n+1),2*k):
        for p in patterns(k):
            count+=1
            if all((S[i],S[j]) in E for i,j in p):
                return True,count
    return False,count


def main():
    # Cross-check the recurrence on unrelated random graphs against the
    # literal endpoint-subset/composition enumeration.
    rnd=Random(6612)
    trials=0
    for n in range(2,11):
        for _ in range(35):
            p=rnd.random()
            E={e for e in combinations(range(1,n+1),2) if rnd.random()<p}
            answer=max(k for k in range(n//2+1) if literal(n,E,k)[0])
            assert answer==longest_snn(n,E),(n,answer,longest_snn(n,E))
            trials+=1
    count=0
    for r in range(3,6):
        n,E=construction(r)
        good,tested=literal(n,E,r+1)
        assert not good
        count+=tested
        print('literal',r,n,len(E),tested)
    for r in range(3,51):
        n,E=construction(r)
        assert len(E)==r*n+(r-1)*(r-2)//2+1
        assert longest_snn(n,E)==r,(r,longest_snn(n,E))
    print('PASS',trials,'random graphs;',count,'literal forbidden patterns; 48 DP profiles through r=50')

if __name__=='__main__':
    main()
