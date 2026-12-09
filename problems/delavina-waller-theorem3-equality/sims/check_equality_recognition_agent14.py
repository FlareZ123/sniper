"""Diagnostic only; the reduction proof is independent of enumeration."""
from itertools import product

def test(n, clauses):
    groups = [(0, 1)] + [tuple(range(2+2*i, 4+2*i)) for i in range(n)]
    start = 2+2*n
    groups += [tuple(range(start+3*j, start+3*j+3)) for j in range(len(clauses))]
    # Each tuple is a neighborhood of a distinct A vertex.
    types = [(v,) for g in groups for v in g]
    types += groups[1:]
    for i in range(n):
        types += [(0, v) for v in groups[i+1]]
    for j, clause in enumerate(clauses):
        for t, lit in enumerate(clause):
            v = groups[n+1+j][t]
            types += [(1, v), (v, groups[abs(lit)][int(lit < 0)])]
    states = [[s for s in product((0,1,2), repeat=len(g))
               if s.count(1)<=1 and s.count(2)<=1] for g in groups]
    best = 0
    for colors in product(*states):
        z = sum(colors, ())
        score = sum(c != 0 for c in z)-len(groups)-sum(
            {z[v] for v in t}>={1,2} for t in types)
        best = max(best, score)
    sat = any(all(any(bool(x[abs(l)-1])==(l>0) for l in c)
                  for c in clauses) for x in product((0,1), repeat=n))
    assert best == sat, (n, clauses, best, sat)
    assert len(types) == 2 + 5*n + 10*len(clauses)
    return len(types), len(groups), best

if __name__ == "__main__":
    for n, cs in [(1, [(1,1,1)]),
                  (1, [(1,1,1),(-1,-1,-1)]),
                  (2, [(1,-1,2),(-2,-2,-2)])]:
        print(n, len(cs), *test(n, cs))
