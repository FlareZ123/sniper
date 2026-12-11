#!/usr/bin/env python3
"""Exact small-instance regression for the parsimonious opposition reduction.
No external dependencies. The general proof is in im-results/complete-agent42.md.
"""
from itertools import product, combinations


def bitwords(k):
    return list(product(range(2), repeat=k))


def edge(v, w):
    return frozenset((v, w))


def core(n, clauses):
    colors = [[('T', a) for a in range(2)]]
    colors += [[('X', i, a, b) for a, b in bitwords(2)] for i in range(n)]
    colors += [[('C', j, c) for c in bitwords(len(cl))] for j, cl in enumerate(clauses)]
    E = {edge(('T', a), ('X', i, a, b)) for i in range(n) for a, b in bitwords(2)}
    for j, cl in enumerate(clauses):
        for c in bitwords(len(cl)):
            for r, (i, neg) in enumerate(cl):
                for a in range(2):
                    E.add(edge(('C', j, c), ('X', i, a, c[r] ^ (neg*a))))
    return colors, E


def adjacency(V, E):
    A = {v: set() for v in V}
    for v, w in E:
        A[v].add(w); A[w].add(v)
    return A


def is_automorphism(P, A):
    return set(P) == set(A) == set(P.values()) and all({P[w] for w in A[v]} == A[P[v]] for v in A)


def is_opposition(P, A):
    return bool(P) and is_automorphism(P, A) and all(P[P[v]] == v and P[v] != v and P[v] not in A[v] for v in A)


def core_automorphisms(n, clauses):
    """Exhaust all possibilities for T/X colors, then determine C by signatures.
    Does not assume the simultaneous-delta conclusion of the proof.
    """
    colors, E = core(n, clauses)
    V = sum(colors, []); A = adjacency(V, E)
    signatures = {frozenset(A[v]): v for col in colors[n+1:] for v in col}
    # Distinct clauses can have identical neighbor sets. Keep clause color in key.
    signatures = {(v[1], frozenset(A[v])): v for col in colors[n+1:] for v in col}
    assert len(signatures) == sum(map(len, colors[n+1:]))
    for t in range(2):
        for delta in bitwords(2*n):
            P = {('T', a): ('T', a^t) for a in range(2)}
            P.update({('X', i, a, b): ('X', i, a^t, b^delta[2*i+a]) for i in range(n) for a,b in bitwords(2)})
            for col in colors[n+1:]:
                for v in col:
                    w = signatures.get((v[1], frozenset(P[x] for x in A[v])))
                    if w is None: break
                    P[v] = w
                else: continue
                break
            else:
                assert is_automorphism(P, A)
                yield P, is_opposition(P, A)


def inflate(colors, E, g=5):
    """Return actual uncolored graph and path metadata (for extension test)."""
    V = sum(colors, []); hmap = {v:h for h,col in enumerate(colors) for v in col}
    L = g if g % 2 else g+1
    B = set(V); F = set(); edgepaths = {}; tags = {}
    def path(u, v, length, key):
        p = [u] + [('internal', key, i) for i in range(1, length)] + [v]
        B.update(p); F.update(edge(x,y) for x,y in zip(p,p[1:])); return p
    for e in E:
        u,v = sorted(e); edgepaths[e] = path(u,v,L,('edge',u,v))
    for v in V:
        z = ('branch',v); B.add(z)
        tags[v] = [path(v,z,l,('tag',v,i)) for i,l in enumerate((2*g,2*g+2,2*g+4+2*hmap[v]))]
    return adjacency(B,F), edgepaths, tags


def extension(P, paths, tags):
    Q = dict(P)
    for e,p in paths.items():
        q = paths[edge(P[p[0]],P[p[-1]])]
        if q[0] != P[p[0]]: q = q[::-1]
        assert q[-1] == P[p[-1]] and len(p) == len(q)
        Q.update(zip(p,q))
    for v,tag in tags.items():
        for p,q in zip(tag,tags[P[v]]):
            assert len(p) == len(q)
            Q.update(zip(p,q))
    return Q


def check(n, clauses, inflate_check=True):
    assert set(range(n)) == {i for cl in clauses for i,neg in cl}
    assert all(1 <= len(cl) <= 3 and len(set(i for i,neg in cl)) == len(cl) for cl in clauses)
    sat = sum(all(any(x[i]^neg for i,neg in cl) for cl in clauses) for x in bitwords(n))
    perms = list(core_automorphisms(n,clauses))
    assert len(perms) == 2**(n+1)
    assert sum(opp for P,opp in perms) == sat
    if inflate_check:
        A, paths,tags = inflate(*core(n,clauses))
        assert min(map(len,A.values())) >= 2
        assert sum(len(ns) for ns in A.values())//2 >= len(A)
        for P,opp in perms:
            Q = extension(P,paths,tags)
            assert is_automorphism(Q,A)
            assert is_opposition(Q,A) == opp
        for u in A:
            closed = A[u]|{u}
            assert all(A[w]-closed for w in A if w != u)
    return sat


def main():
    cases = 0
    for n in (1,2,3):
        # Every nonempty clause, and unordered pairs of clauses, using all n variables.
        clauses = [tuple(zip(ii,ss)) for k in range(1,n+1) for ii in combinations(range(n),k) for ss in bitwords(k)]
        for F in [(cl,) for cl in clauses]+list(combinations(clauses,2)):
            if {i for cl in F for i,_ in cl} != set(range(n)): continue
            check(n,F,inflate_check=False); cases+=1
    examples = [(1,[((0,0),)]),(1,[((0,0),),((0,1),)]),(2,[((0,0),(1,1))]),(3,[((0,0),(1,0),(2,1)),((0,1),),((1,1),(2,0))])]
    for n,F in examples: check(n,F)
    print(f'PASS: {cases} normalized formulas, all colored automorphisms; {len(examples)} inflated uncolored graphs, all induced maps and neighborhood robustness')


if __name__ == '__main__': main()
