"""Independent exact exclusion of K10 in C17^5 and family witness checks."""
from itertools import combinations
from functools import lru_cache


def adjacent(n, r, a, b):
    return a != b and min((a-b) % n, (b-a) % n) <= r


def matching_bound(n, r, S):
    """Maximum matching of connected pairs outside S touching every member."""
    free = ((1 << n) - 1) ^ sum(1 << x for x in S)
    nbr = [0] * n
    for a, b in combinations((x for x in range(n) if x not in S), 2):
        if adjacent(n, r, a, b) and all(adjacent(n,r,a,s) or adjacent(n,r,b,s) for s in S):
            nbr[a] |= 1 << b
            nbr[b] |= 1 << a

    @lru_cache(None)
    def match(F):
        if not F:
            return 0
        bit = F & -F
        a = bit.bit_length() - 1
        R = F ^ bit
        best = match(R)
        V = R & nbr[a]
        while V:
            bit = V & -V
            V ^= bit
            best = max(best, 1 + match(R ^ bit))
        return best
    return match(free)


def exclude_k10():
    n, r, t = 17, 5, 10
    totals = []
    for s in range(2*t-n, t+1):
        count = 0
        maxmatch = -1
        for S in combinations(range(n), s):
            if not all(adjacent(n,r,a,b) for a,b in combinations(S,2)):
                continue
            count += 1
            m = matching_bound(n, r, S)
            assert m < 3*t-2*s-n, (S,m)
            maxmatch = max(maxmatch,m)
        totals.append((s, count, maxmatch))
    assert sum(c for _,c,_ in totals)==442
    print('K10 exclusion by exact matching (s, #cliques, max matching):', totals)


def witness(r, D):
    n = 3*r+2
    D = set(D)
    start = next(a for a in range(n) if not any((a+i)%n in D for i in range(r+1)))
    S = [(start+i)%n for i in range(r+1)]
    f = [x for x in range(1,2*r+2) if (start+r+x)%n not in D]
    L = len(f)
    q,e = divmod(L,3)
    m,z = q+e//2,L-q
    triples = [tuple((start+r+f[j])%n for j in (i,m+i,z+i)) for i in range(q)]
    B = [(x,) for x in S] + triples
    assert len(B)==(5*r+4-len(D))//3
    U = [v for A in B for v in A]
    assert len(U)==len(set(U)) and not D.intersection(U)
    assert all(adjacent(n,r,a,b) and adjacent(n,r,b,c) for a,b,c in triples)
    assert all(any(adjacent(n,r,a,b) for a in A for b in C) for A,C in combinations(B,2))
    return B


if __name__ == '__main__':
    exclude_k10()
    count=0
    # Every deletion pattern up to rotation: no deletion, {0}, and {0,v}.
    for r in range(5,41):
        n=3*r+2
        for D in [(), (0,)] + [(0,v) for v in range(1,n)]:
            witness(r,D)
            count+=1
    print('Family branch witnesses checked:',count)
