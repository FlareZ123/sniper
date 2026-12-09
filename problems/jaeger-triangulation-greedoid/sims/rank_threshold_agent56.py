"""Independent Q8.12 replay and theta/cactus census. Python 3, stdlib only."""
from itertools import combinations, combinations_with_replacement, product, permutations

def spanning_complements(E):
    n = 1 + max(max(e) for e in E)
    m = len(E)
    result = []
    for omit in combinations(range(m), m - n + 1):
        omit = frozenset(omit)
        seen = {0}
        while True:
            bigger = seen | {v for i, (u, v) in enumerate(E) if i not in omit and u in seen}
            bigger |= {u for i, (u, v) in enumerate(E) if i not in omit and v in seen}
            if bigger == seen:
                break
            seen = bigger
        if len(seen) == n:
            result.append(omit)
    return result

def tours(E, R, base, complements):
    nxt = {(v, e): r[(k + 1) % len(r)] for v, r in enumerate(R) for k, e in enumerate(r)}
    J = []
    for omit in complements:
        v, e = base
        seen = {}
        for k in range(2 * len(E)):
            assert (v, e) not in seen
            seen[v, e] = k
            if e not in omit:
                v = E[e][0] + E[e][1] - v
            e = nxt[v, e]
        assert (v, e) == base
        if all(seen[E[i][0], i] < seen[E[i][1], i] for i in omit):
            J.append(omit)
    return J

def greed_rank2(J):
    S = set().union(*J)
    N = {s: {t for t in S if frozenset((s, t)) in J} for s in S}
    good = {s for s in S if all(b & N[s] for b in J)}
    return all(b & good for b in J), good

def compatible(E, b, c):
    # A noncommon arc on a directed cycle gives a nonface intersection.
    # Common arcs can be traversed in either direction.
    if b == c:
        return True
    adj = [set() for _ in range(1 + max(max(e) for e in E))]
    for i, (u, v) in enumerate(E):
        if i not in b:
            adj[u].add(v)
        if i not in c:
            adj[v].add(u)
    for i in b ^ c:
        u, v = E[i]
        if i in b:
            u, v = v, u
        seen = {v}
        stack = [v]
        while stack:
            for w in adj[stack.pop()] - seen:
                seen.add(w)
                stack.append(w)
        if u in seen:
            return False
    return True

def forward_no_greedoid(B):
    # First remove any pair that cannot augment to a base from every
    # prescribed base. Enumerate only remaining pairs and singletons.
    S = set().union(*B)
    pairs = [frozenset(p) for p in combinations(S, 2)]
    pairs = [p for p in pairs if all(any(p | {e} in B for e in b-p) for b in B)]
    low = [frozenset({s}) for s in S] + pairs
    passing = 0
    for mask in range(1 << len(low)):
        F = {frozenset(), *B, *(s for i, s in enumerate(low) if (mask >> i) & 1)}
        if all(not y or any(y - {e} in F for e in y) for y in F) and all(
            len(x) <= len(y) or any(y | {e} in F for e in x-y) for x in F for y in F
        ):
            passing += 1
    assert len(pairs) == 5 and passing == 0
    return len(low), passing

def witnesses():
    E = [(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4)]
    R = [(0,1,2),(3,4,5),(6,7),(6,3,0),(4,7,1),(2,5)]
    C = spanning_complements(E)
    J = tours(E,R,(4,1),C)
    assert len(C) == 36 and set(J) == {frozenset(map(int,s)) for s in ('347','247','034','027','023')}
    assert all(compatible(E,b,c) for b,c in combinations(J,2))
    assert forward_no_greedoid(J) == (10,0)
    print('forward PASS: 36 trees, 5 Jaeger, 10 compatible pairs, 1024 pruned feasible families')
    E = [(2,0),(1,2),(3,0),(1,3),(4,0),(5,4),(6,5),(7,6),(7,8),(8,1)]
    R = [(0,2,4),(1,3,9),(0,1),(2,3),(4,5),(5,6),(6,7),(7,8),(8,9)]
    C = spanning_complements(E)
    J = tours(E,R,(8,9),C)
    assert len(C) == 28 and set(J) == {frozenset(map(int,s)) for s in ('02','03','08','12','13','18','29','39')}
    assert greed_rank2(J) == (True,{0,1,2,3})
    assert not compatible(E,frozenset({3,9}),frozenset({1,8}))
    print('reverse PASS: 28 trees, 8 Jaeger, feasible singletons 0,1,2,3, nonface pair')

def theta(ls):
    n = 2
    undir = []
    blocks = []
    for l in ls:
        path = [0, *range(n, n+l-1), 1]
        n += l-1
        blocks.append(list(range(len(undir), len(undir)+l)))
        undir.extend(zip(path,path[1:]))
    complements = [frozenset((a,b)) for x,y in combinations(blocks,2) for a in x for b in y]
    return n, undir, complements

def census():
    expected = {5:(0,0,0,0),6:(12,0,0,468),7:(96,0,0,912),8:(232,0,0,1816),9:(1216,0,0,7136),10:(2836,140,0,14144)}
    for m in range(5,11):
        counts = [0,0,0,0]
        for ls in combinations_with_replacement(range(1,m),3):
            if sum(ls)!=m or ls.count(1)>1 or len({l%2 for l in ls})>1:
                continue
            n,undir,C = theta(ls)
            assert set(C) == set(spanning_complements(undir))
            opts = [[s for s in product((1,-1),repeat=l)] for l in ls]
            for signs in product(*opts):
                if len({sum(s) for s in signs})!=1:
                    continue
                E = [e if s==1 else e[::-1] for e,s in zip(undir,sum(signs,()))]
                R = [tuple(i for i,e in enumerate(E) if v in e) for v in range(n)]
                for a,b in product((0,1),repeat=2):
                    R2 = [R[0][::(-1 if a else 1)],R[1][::(-1 if b else 1)],*R[2:]]
                    for v,r in enumerate(R2):
                        for e in r:
                            J = tours(E,R2,(v,e),C)
                            assert J
                            g,_ = greed_rank2(J)
                            t = all(compatible(E,b,c) for b,c in combinations(J,2))
                            counts[2*int(t)+int(g)] += 1
        print(m,tuple(counts))
        assert tuple(counts)==expected[m]

def cactus_census():
    examples = [
        ('figure8',[(0,1),(1,2),(2,3),(3,0),(0,4),(4,5),(5,6),(6,0)],(480,0,0,2976)),
        ('dumbbell',[(0,1),(1,2),(2,3),(3,0),(4,5),(5,6),(6,7),(7,4),(0,4)],(0,0,0,5184))
    ]
    for kind, E, expected in examples:
        n = 1+max(max(e) for e in E)
        C = spanning_complements(E)
        counts = [0]*4
        balanced = [s for s in product((1,-1),repeat=4) if sum(s)==0]
        for s1,s2 in product(balanced,repeat=2):
            for sb in (1,-1) if kind=='dumbbell' else (1,):
                A = [e if s==1 else e[::-1] for e,s in zip(E,s1+s2+(sb,))]
                R = [tuple(i for i,e in enumerate(E) if v in e) for v in range(n)]
                opts = [[(r[0],)+p for p in permutations(r[1:])] for r in R]
                for Q in product(*opts):
                    for v,r in enumerate(Q):
                        for e in r:
                            J=tours(A,Q,(v,e),C)
                            g,_=greed_rank2(J)
                            t=all(compatible(A,b,c) for b,c in combinations(J,2))
                            counts[2*int(t)+int(g)]+=1
        print(kind,tuple(counts))
        assert tuple(counts)==expected

if __name__ == '__main__':
    witnesses()
    census()
    cactus_census()
