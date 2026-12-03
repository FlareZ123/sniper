"""Supplementary exact check of the nested AP construction."""
from itertools import combinations
cases = edges = 0
for n in range(2, 17):
    for t in range(3, 61):
        D = 2 ** (n - 1)
        A = [{D*i for i in range(-1, t-1)}]
        A += [{2**j * (2*i-1) for i in range(t)}
              for j in range(n-2, -1, -1)]
        assert len(set.union(*A)) == n*t
        P = {x+y for a in A for x, y in combinations(a, 2)}
        assert len(P) == n*(t-2)+2
        cases += 1
        edges += n*t*(t-1)//2
print(f"PASS {cases} constructions; {edges} edge sums")
