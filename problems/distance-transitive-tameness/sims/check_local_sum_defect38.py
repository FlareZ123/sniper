"""Exhaustive exact checks for local sum-avoidance matching deficit."""
from itertools import product
from check_balanced_cliques38 import matching

def run(moduli):
    G = list(product(*(range(p) for p in moduli)))
    n = len(G)
    add = lambda a,b: tuple((x+y)%p for x,y,p in zip(a,b,moduli))
    subsets = [{G[i] for i in range(n) if (mask>>i)&1}
               for mask in range(1,1<<n) if mask&1]
    subgroups = [H for H in subsets if all(add(x,y) in H for x in H for y in H)]
    nonzero = G[1:]
    bad = cases = 0
    for mask in range(1, 1<<len(nonzero)):
        B = {nonzero[i] for i in range(len(nonzero)) if mask>>i&1}
        A = set(nonzero)-B
        adj = {x:{y for y in A if add(x,y) in B} for x in A}
        delta = len(A)-matching(sorted(A), sorted(A), adj)
        formula = max(len(H)-1+len(B)-len({add(b,h) for b in B for h in H})
                      for H in subgroups if not (H&B))
        assert formula==delta, (moduli,B,delta,formula)
        bad += delta>0
        cases += 1
    return cases,bad

if __name__=='__main__':
    out = [run(m) for m in ((3,), (5,), (7,), (9,), (2,2), (2,3), (2,2,2), (3,3), (2,4), (2,5))]
    print('PASS:', sum(x[0] for x in out),'nonempty B subsets;',sum(x[1] for x in out),'positive local deficits')
