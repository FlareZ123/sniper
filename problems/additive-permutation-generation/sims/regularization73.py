"""Finite diagnostics for the regular-completion and weighted-cut lemmas.

No numerical asymptotic or external theorem is inferred from these checks.
Python 3 standard library only. Run: python regularization73.py
"""
from collections import Counter
from itertools import combinations
from random import Random


def verify_linear(edges):
    pairs = set()
    degree = Counter()
    for e in edges:
        assert len(e) == len(set(e)) == 3
        assert [x[0] for x in e] == [0, 1, 2]
        degree.update(e)
        for p in combinations(e, 2):
            assert p not in pairs, p
            pairs.add(p)
    return degree


def complete(s, edges, D, M):
    """Real vertices (part,0,index), dummy vertices (part,1,index)."""
    edges = list(edges)
    original = verify_linear(edges)
    assert all(v <= D for v in original.values())
    delta = D*s-len(edges)
    assert M > 4*D and delta >= 0
    r = (-delta) % M
    assert r <= len(edges)
    edges = edges[:len(edges)-r] if r else edges
    degree = verify_linear(edges)
    ell = (D*s-len(edges))//M
    assert (D*s-len(edges)) % M == 0 and 2*ell <= D
    retained = set(edges)
    for p in range(3):
        q, t = [j for j in range(3) if j != p]
        i = 0
        for x in range(s):
            for _ in range(D-degree[p,0,x]):
                e = [(p,0,x),(q,1,i%M),(t,1,(i+i//M)%M)]
                edges.append(tuple(sorted(e)))
                i += 1
        assert i == ell*M
    ab, ac, bc = [set(range(ell)) for _ in range(3)]
    for _ in range(D-2*ell):
        a = next(a for a in range(M) if a not in ab)
        b = next(b for b in range(M) if b not in ac and (b-a)%M not in bc)
        ab.add(a); ac.add(b); bc.add((b-a)%M)
        edges.extend(((0,1,x),(1,1,(x+a)%M),(2,1,(x+b)%M)) for x in range(M))
    counts = verify_linear(edges)
    assert len(edges) == D*(s+M)
    assert len(counts) == 3*(s+M)
    assert set(counts.values()) == {D}
    assert {e for e in edges if all(v[1]==0 for v in e)} == retained
    return len(edges)


def check_weighted_cuts():
    # The proof allows ANY rung matching, not just this permutation.
    # Here exercise weighted cuts for a nontrivial explicit matching.
    perm = [0, 3, 5, 1, 8, 2, 4, 7, 6]
    es = [(p*9+i,p*9+(i+1)%9,3) for p in range(2) for i in range(9)]
    es += [(i,9+perm[i],2) for i in range(9)]
    n = 0
    for mask in range(1,1<<17):
        cut = sum(w for a,b,w in es if ((mask>>a)^(mask>>b))&1)
        assert cut >= 8
        n += 1
    return n


def main():
    rng = Random(7304100)
    blocks = 0
    for M in range(3,60):
        for i in range(3*M):
            for j in range(i+1,i+M-1):
                assert i%M != j%M
                assert (i+i//M)%M != (j+j//M)%M
                blocks += 1
    cases = 0
    total_edges = 0
    for s in range(4,45):
        for D in range(2, min(s,13)+1):
            for _ in range(3):
                # Modular Latin shifts furnish a simple linear D-regular base.
                orig = [((0,0,x),(1,0,(x+k)%s),(2,0,(x+2*k)%s))
                        for k in range(min(D,(s+1)//2)) for x in range(s)]
                verify_linear(orig)
                es = [e for e in orig if rng.randrange(5) != 0]
                rng.shuffle(es)
                delta = D*s-len(es)
                M = max(4*D+1, (4*delta+D-1)//D)
                if (-delta)%M > len(es):
                    continue
                if 2*((delta+(-delta)%M)//M)>D:
                    continue
                total_edges += complete(s,es,D,M)
                cases += 1
    print('weighted cuts',check_weighted_cuts())
    print('short cyclic block pairs',blocks)
    print('completed hypergraphs',cases,'edges checked',total_edges)
    print('PASS')

if __name__ == '__main__':
    main()
