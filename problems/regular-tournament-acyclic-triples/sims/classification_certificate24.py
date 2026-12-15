#!/usr/bin/env python3
"""Exact local-configuration certificates for the regular-tournament theorem.

No numerical solver, external packages, random sampling or bound on n is used.
The manuscript uses these paths plus analytic degree arguments.
Run: python classification_certificate.py
"""
from itertools import combinations

BASE_PAIRS = tuple(combinations(range(4), 2))


def tournament(base, types=(), edge45=False):
    n = 4 + len(types)
    g = [[False]*n for _ in range(n)]
    def set_edge(i, j, v):
        g[i][j] = bool(v)
        g[j][i] = not v
    for k, (i, j) in enumerate(BASE_PAIRS):
        set_edge(i, j, (base >> k) & 1)
    for j, t in enumerate(types, 4):
        for i in range(4):
            set_edge(i, j, (t >> i) & 1)
    if n == 6:
        set_edge(4, 5, edge45)
    return g


def transitive(g, s):
    return len(s) == 3 and len(set(s)) == 3 and any(
        all(g[a][b] for b in s if b != a) for a in s)


def check_path(base, types, path, edge45=False):
    g = tournament(base, types, edge45)
    states = [tuple(map(int, x)) for x in path.split()]
    assert states[0] == (0, 1, 3) and states[-1] == (0, 1, 2)
    assert len(states)-1 <= 6
    for s in states:
        assert all(0 <= v < len(g) for v in s)
        assert transitive(g, s), (base, types, s)
    for s,t in zip(states, states[1:]):
        r = set(s)-set(t); a = set(t)-set(s)
        assert len(r) == len(a) == 1 and g[next(iter(r))][next(iter(a))], (base, types, s, t)

# Immediate returns in the base tournament.
BASE = {
    35:'013 123 012', 47:'013 023 012',
}
# All other valid bases. Rows give exactly the excluded external types needed
# for the degree argument (the 43 row excludes every type outside its list).
ONE = {
    33:{8:'013 014 012',9:'013 014 012',10:'013 034 023 012',11:'013 014 012'},
    63:{8:'013 014 012',9:'013 014 012',10:'013 123 124 012',11:'013 014 012'},
    37:{2:'013 034 023 012',3:'013 034 014 012',11:'013 014 012'},
    39:{2:'013 034 023 012',6:'013 123 234 124 012',14:'013 123 124 012'},
    53:{8:'013 014 012',9:'013 014 012',11:'013 014 012'},
    55:{8:'013 014 012',12:'013 123 124 012',14:'013 123 124 012'},
    43:{1:'013 134 014 012',2:'013 034 234 124 012',5:'013 134 234 024 012',6:'013 034 234 124 012',8:'013 014 012',9:'013 014 012',11:'013 014 012',13:'013 014 024 012',14:'013 034 234 124 012'},
}
# For base 43, an edge from a vertex of type b to one of type c is forced
# when no return path of length <=6 exists. These paths certify a return
# if the opposite edge (vertex 5 -> vertex 4) is present.
TWO = {
    (0,10):'013 035 034 014 012',
    (0,12):'013 015 014 012',
    (0,15):'013 015 014 012',
    (10,15):'013 015 125 124 012',
    (3,15):'013 015 014 012',
    (10,3):'013 034 345 145 015 012',
    (10,7):'013 034 345 145 125 124 012',
    (4,10):'013 035 034 234 245 125 012',
    (12,10):'013 035 045 245 125 012',
}


def main():
    valid = set()
    for base in range(64):
        g=tournament(base)
        if g[0][1] and g[2][3] and transitive(g,(0,1,2)) and transitive(g,(0,1,3)):
            valid.add(base)
    assert valid == set(BASE)|set(ONE)
    for b,p in BASE.items():check_path(b,(),p)
    for b,rows in ONE.items():
        for t,p in rows.items():check_path(b,(t,),p)
    for (b,c),p in TWO.items():check_path(43,(b,c),p,False)
    # Check that all degree-difference arguments use exactly the stated
    # positive-contribution types. The needed difference is internal degrees.
    for base,i,j,delta,allowed in [
        (33,2,3,1,set()),(63,2,3,1,set()),
        (37,2,1,3,{10}),(39,0,1,3,{10}),
        (53,2,3,3,{10}),(55,0,3,3,{10}),
    ]:
        g=tournament(base)
        assert sum(g[i])-sum(g[j]) == delta
        positive = {t for t in range(16) if ((t>>j)&1)>((t>>i)&1)}
        assert positive-set(ONE[base]) == allowed
    assert set(range(16))-set(ONE[43]) == {0,3,4,7,10,12,15}
    # Cross cases are exactly two fixed pairs with a common A -> B direction.
    for base in (37,39,53,55):
        g=tournament(base)
        assert all(g[i][j] for i in (0,2) for j in (1,3))
    # Explicit exception: C3[C3]. Compute its six occupancy SCCs directly,
    # not by relying on any regular-tournament census.
    def edge(a,b):
        return (b%3-a%3)%3 == 1 if a//3==b//3 else (b//3-a//3)%3 == 1
    g=[[a!=b and edge(a,b) for b in range(9)]for a in range(9)]
    assert all(sum(r)==4 for r in g)
    triples=[s for s in combinations(range(9),3) if transitive(g,s)]
    def occ(s):return tuple(sum(v//3==i for v in s) for i in range(3))
    assert len(triples)==54 and len({occ(s) for s in triples})==6
    def reach(s):
        seen={s};q=[s]
        for t in q:
            for i in t:
                for j in range(9):
                    if j not in t and g[i][j]:
                        u=tuple(sorted((set(t)-{i})|{j}))
                        if u not in seen and transitive(g,u):seen.add(u);q.append(u)
        return seen
    reached={s:reach(s)for s in triples}
    for s in triples:
        assert {t for t in reached[s] if s in reached[t]}=={t for t in triples if occ(t)==occ(s)}
    print(f'PASS {len(BASE)+sum(map(len,ONE.values()))+len(TWO)} exact local return paths; nine valid bases; six exception SCCs of size 9')

if __name__=='__main__':main()
