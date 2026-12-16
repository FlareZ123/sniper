"""Exact degree-20 real-fibre obstruction for reciprocal Beatty maps.

Python 3 standard library only.  The manuscript proves why projector
preservation, ternary valuation supports and real-inertia paths are necessary.
This program enumerates ALL signed projector automorphisms, all admissible
common-value seams, and ALL closed real paths within Riemann--Hurwitz budget
up to conjugation and reversal.  No floating point, heuristic or group library.
"""
from collections import Counter
from itertools import product

N = 5
D = 10
DEG = 2 * D
ID = tuple(range(DEG))
BUDGET = 2 * DEG - 2


def conv(c, x):
    return tuple(sum(c[(i-j) % N] * x[j] for j in range(N)) for i in range(N))


def projector(a, b, d):
    """Block-circulant integer matrix: columns at index 0 in A,A; B,A; B,B."""
    return tuple(tuple(
        a[(i-j) % N] if i < N and j < N else
        b[(i-j) % N] if i >= N and j < N else
        b[(j-i) % N] if i < N <= j else d[(i-j) % N]
        for j in range(D)) for i in range(D))


# c, balanced domain?, denominator, three generating columns of projector
CASES = [
    ((1,-1,0,0,-1), True, 15, (6,1,-4,-4,1), (4,-1,-1,-1,-1), (6,-4,1,1,-4)),
    ((2,0,0,2,-1), True, 10, (4,1,-3,-3,1), (1,-1,-1,1,0), (4,-3,1,1,-3)),
    ((-1,-1,0,1,1), False, 4, (2,0,1,1,0), (-1,0,0,0,1), (2,0,-1,-1,0)),
    ((-1,-1,1,0,1), False, 6, (2,1,1,1,1), (-1,-1,1,0,1), (4,-1,-1,-1,-1)),
]


def matvec(P, v):
    return tuple(sum(a*b for a,b in zip(row,v)) for row in P)


def certify_projector(c, bal, den, P):
    cols = list(zip(*P))
    assert cols == list(P), 'not symmetric'
    assert all(matvec(P, v) == tuple(den*x for x in v) for v in cols)
    assert sum(P[i][i] for i in range(D)) == den * (4 if bal else 5)
    for i in range(4 if bal else 5):
        x = tuple(int(j==i)-int(bal and j==4) for j in range(N))
        v = x + conv(c,x)
        assert matvec(P,v) == tuple(den*t for t in v)


def automorphisms(P):
    """Backtrack on images of the ten coordinate lines, then all signs.

    At step i require the diagonal and absolute entries against all earlier
    assigned lines to agree.  This is necessary for every signed permutation.
    Having assigned the lines, propagate signs along the graph P_ij!=0.
    There is one free simultaneous sign per connected component.  Thus every
    exact signed symmetry is produced, and no other one is retained.
    """
    out = []
    nodes = range(D)
    diag = tuple(P[i][i] for i in nodes)
    sig = [tuple(sorted(abs(x) for x in row)) for row in P]
    def finish(p):
        signs = [0]*D
        components = []
        for i in nodes:
            if signs[i]: continue
            signs[i] = 1
            comp = [i]
            for j in comp:
                for k in nodes:
                    if not P[j][k]: continue
                    s = signs[j] * (1 if P[j][k] == P[p[j]][p[k]] else -1)
                    if signs[k] and signs[k] != s: return
                    if not signs[k]:
                        signs[k] = s
                        comp.append(k)
            components.append(comp)
        for ss in product((1,-1), repeat=len(components)):
            s = signs[:]
            for comp,t in zip(components,ss):
                for j in comp: s[j] *= t
            assert all(s[i]*s[j]*P[p[i]][p[j]] == P[i][j] for i in nodes for j in nodes)
            out.append(tuple(2*p[j//2] + ((j%2) ^ (s[j//2]<0)) for j in range(DEG)))
    def dfs(p, used):
        i = len(p)
        if i == D:
            finish(p)
            return
        for j in nodes:
            if j in used or diag[i] != diag[j] or sig[i] != sig[j]: continue
            if all(abs(P[i][k]) == abs(P[j][v]) for k,v in enumerate(p)):
                dfs(p+(j,), used | {j})
    dfs((),set())
    assert len(out) == len(set(out)) and ID in out
    return out


def mul(p,q):
    return tuple(p[q[i]] for i in range(DEG))


def inv(p):
    return tuple(p.index(i) for i in range(DEG))


def cycles(p):
    todo = set(range(DEG))
    out = []
    while todo:
        x = min(todo)
        cy = set()
        while x in todo:
            cy.add(x)
            todo.remove(x)
            x = p[x]
        out.append(frozenset(cy))
    return out


def index(p):
    return DEG - len(cycles(p))


def orbit(gens):
    gens = tuple(gens)
    todo = [0]
    seen = {0}
    for x in todo:
        for g in gens:
            y = g[x]
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return seen


def supports(c, bal):
    """Every nonzero ternary vector in V: its first five entries determine it."""
    out = []
    for a in product((-1,0,1), repeat=N):
        if bal and sum(a): continue
        b = conv(c,a)
        if not any(a) or any(abs(x)>1 for x in b): continue
        plus = frozenset(2*i+int(v<0) for i,v in enumerate(a+b) if v)
        if len(plus) >= 3:
            out.append(plus)
    return out


def real_cover_check(case):
    c,bal,den,a,b,d = case
    P = projector(a,b,d)
    certify_projector(c,bal,den,P)
    G = automorphisms(P)
    if len(orbit(G)) != DEG:
        print(c, 'nontransitive full symmetry group', len(G), len(orbit(G)))
        return ('nontransitive',len(G),len(orbit(G)))
    ivs = [g for g in G if mul(g,g)==ID]
    idix = ivs.index(ID)
    m = len(ivs)
    ix = {g:i for i,g in enumerate(ivs)}
    empty = {i for i,g in enumerate(ivs) if all(j!=x for j,x in enumerate(g))}
    allplus = supports(c,bal)
    minus = {p:frozenset(i^1 for i in p) for p in allplus}
    good = {}
    for g in G:
        cy = set(cycles(g))
        pp = [p for p in allplus if p in cy and minus[p] in cy]
        if pp: good[g] = pp
    if not good:
        print(c, 'no permitted inertia in',len(G),'symmetries')
        return ('no-inertia',len(G))
    costs = [[index(mul(g,h)) for h in ivs] for g in ivs]
    pool = set()
    for i,g in enumerate(ivs):
        for j,h in enumerate(ivs[:i]):
            if any(frozenset(g[x] for x in p)==minus[p] for p in good.get(mul(g,h),[])):
                pool.add((j,i))
    # Conjugation of the full signed symmetry group preserves all conditions.
    # Reverse a real path if necessary, so consider one unordered seam per orbit.
    reps = []
    while pool:
        i,j = min(pool)
        reps.append((i,j))
        g,h = ivs[i],ivs[j]
        oo = {tuple(sorted((ix[mul(mul(k,g),inv(k))],ix[mul(mul(k,h),inv(k))]))) for k in G}
        pool -= oo
    def paths(target, budget):
        out = []
        def dfs(p, cost):
            x = p[-1]
            if cost + costs[x][target] > budget: return
            if x == target: out.append((cost,p))
            for y in range(m):
                if y==x: continue # trivial inertia is not a branch value
                w = costs[x][y]
                if cost+w+costs[y][target] <= budget:
                    dfs(p+(y,),cost+w)
        dfs((idix,),0)
        return out
    counts = Counter()
    hits = 0
    for i,j in reps:
        s = costs[i][j]
        L = paths(i,BUDGET-s-costs[j][idix])
        R = paths(j,BUDGET-s-costs[i][idix])
        for a,p in L:
            for b,q in R:
                total = a+s+b
                if total>BUDGET: continue
                path = p+q[::-1]
                if not any(i in empty for i in path): continue
                counts[total] += 1
                if total==BUDGET and len(orbit(ivs[i] for i in path))==DEG:
                    hits += 1
    # A nonreal branch value has a distinct conjugate with equal positive index.
    # If real total is below the genus-zero budget, there must be room for both.
    min_nonreal = min(index(g) for g in G if g!=ID)
    assert not counts or min(counts)+2*min_nonreal > BUDGET
    assert hits==0
    result = ('real-paths',len(G),len(ivs),len(reps),min_nonreal,dict(sorted(counts.items())),hits)
    print(c, result)
    return result


def verify_weight5_lifts():
    """All six (up to sign) K4 three-colour ternary lifts span R^6."""
    edges = [(i,j) for i in range(4) for j in range(i+1,4)]
    rows = {}
    for a in product(range(3),repeat=3):
        u=a+(0,)
        v=tuple((u[i]-u[j]+1)%3-1 for i,j in edges)
        if v.count(0)==1:
            z=v.index(0)
            v=min(v,tuple(-x for x in v))
            assert rows.get(z,v)==v
            rows[z]=v
    assert sorted(rows)==list(range(6))
    # Rank modulo 5 is enough for rational full rank.
    A=[list(rows[z]) for z in range(6)]
    rank=0
    for j in range(6):
        piv=next((i for i in range(rank,6) if A[i][j]%5),None)
        if piv is None:continue
        A[rank],A[piv]=A[piv],A[rank]
        a=pow(A[rank][j]%5,-1,5)
        A[rank]=[x*a%5 for x in A[rank]]
        for i in range(rank+1,6):
            t=A[i][j]
            A[i]=[(a-t*b)%5 for a,b in zip(A[i],A[rank])]
        rank+=1
    assert rank==6
    print('K4 weight-five lift rank:',rank)


if __name__ == '__main__':
    verify_weight5_lifts()
    expected=[('real-paths',240,52,1,6,{34:1,38:2},0),
              ('no-inertia',40),
              ('real-paths',320,72,6,4,{32:1,34:9,36:41,38:97},0),
              ('nontransitive',40,10)]
    got=[real_cover_check(c) for c in CASES]
    assert got==expected,(got,expected)
    print('PASS: all full-real-fibre obstructions')
