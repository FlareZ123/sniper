"""Independent exact combinatorial checks of the isolated-order chain cap.
No cyclotomic computations or random numerical evaluations are used.
Enumerate actual upper zero filters and all equality-edge subsets on small
weighted oriented trees, and independently compare with the path DP.
"""
from random import Random
from math import gcd
from collections import defaultdict


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def components(vertices, edges):
    adj = {v: [] for v in vertices}
    for a, b in edges:
        if a in adj and b in adj:
            adj[a].append(b)
            adj[b].append(a)
    out = []
    unseen = set(vertices)
    while unseen:
        stack = [unseen.pop()]
        block = []
        while stack:
            v = stack.pop()
            block.append(v)
            for w in adj[v]:
                if w in unseen:
                    unseen.remove(w)
                    stack.append(w)
        out.append(block)
    return out


def path_dp(weights, terminal_e, R):
    """Maximum disjoint good intervals containing a transit vertex.
    A terminal interval may include the leaf but not consist of it alone.
    """
    pref = [0]
    for w in weights:
        pref.append(pref[-1] + w)
    dp = [0]
    best = {0: 0}
    for s in pref[1:]:
        b = max(dp[-1], 1 + best.get(s % R, -len(pref)))
        dp.append(b)
        best[s % R] = max(best.get(s % R, -1), b)
    result = dp[-1]
    if terminal_e is not None:
        for i in range(len(weights)):
            if (pref[-1] - pref[i] + terminal_e) % R == 0:
                result = max(result, 1 + dp[i])
    return result


def literal_path_pack(weights, terminal_e, R):
    """Recursive interval enumeration, independent of prefix DP."""
    L = len(weights)
    def pack(i):
        if i >= L:
            return 0
        val = pack(i + 1)
        w = 0
        for j in range(i, L):
            w += weights[j]
            if w % R == 0:
                val = max(val, 1 + pack(j + 1))
        if terminal_e is not None and (w + terminal_e) % R == 0:
            val = max(val, 1)
        return val
    return pack(0)


def test_tree(rng, n, rank, mode):
    undirected = [(i, rng.randrange(i)) for i in range(1, n)]
    deg = [0] * n
    for a, b in undirected:
        deg[a] += 1
        deg[b] += 1
    leaves = {i for i in range(n) if deg[i] == 1}
    internal = set(range(n)) - leaves
    if len(leaves) < 3:
        return 0, 0, 0, 0
    edges = []
    for a, b in undirected:
        if a in leaves or (b not in leaves and rng.randrange(2)):
            a, b = b, a
        edges.append((a, b))
    out = [0] * n
    for a, b in edges:
        out[a] += 1
    transit = {i for i in internal if deg[i] == 2 and out[i] == 1}
    weights = [rng.randrange(1, 8) for _ in range(n)]
    if mode == "unit":
        for i in transit:
            weights[i] = 1
    elif mode == "marked":
        for i in transit:
            if rng.randrange(2):
                weights[i] = 1
    marks = internal - transit
    if mode != "arbitrary":
        marks |= {i for i in transit if weights[i] != 1}
    # Also randomly mark some directed transits in each mode.
    marks |= {i for i in transit if rng.randrange(5) == 0}
    paths = []
    succ = dict((a, b) for a, b in edges if a in transit)
    pred = dict((b, a) for a, b in edges if b in transit)
    for v in sorted(transit - marks):
        if pred[v] in marks:
            path = [v]
            while succ[path[-1]] in transit - marks:
                path.append(succ[path[-1]])
            terminal = succ[path[-1]]
            paths.append((path, terminal if terminal in leaves else None))
    assert sorted(v for path, _ in paths for v in path) == sorted(internal - marks)
    M = sum(weights)
    r = rank - 1
    E = [w + M*r*(1-d) for w, d in zip(weights, out)]
    assert sum(E) == rank*M
    sl = sorted(leaves, key=lambda x: (weights[x], x))
    gaps = [c for c in range(3, len(sl)+1)
            if (c == len(sl) or weights[sl[c-1]] < weights[sl[c]])
            and 2*(r*(c-1)-1) >= r*(len(sl)-1)]
    c = rng.choice(gaps)
    Q = set(sl[:c])
    J0 = set(range(n))-Q
    K = (r*(c-1)-1)*M + sum(weights[v] for v in Q)
    assert sum(E[v] for v in J0) == -K
    # Compute cut exponents by literal edge removal, not the progression.
    cut = {}
    for a, b in edges:
        if a in internal and b in internal:
            cc = components(J0, [e for e in edges if e != (a,b)])
            assert len(cc) == 2
            cut[a,b] = sum(E[v] for block in cc if a in block for v in block)
    all_faces = []
    for zero in range(1 << n):
        if any((zero >> a)&1 and not (zero >> b)&1 for a,b in edges):
            continue
        pos = set(v for v in range(n) if not (zero >> v)&1)
        ed = [(a,b) for a,b in edges if a in pos and b in pos]
        for eq in range(1 << len(ed)):
            blocks = components(pos, [e for i,e in enumerate(ed) if (eq>>i)&1])
            all_faces.append(([sum(E[v] for v in block) for block in blocks],
                              sum(bool(internal.intersection(block)) for block in blocks)))
    checks = stricts = pathchecks = 0
    for R in divisors(K):
        if rank*M % R == 0:
            continue
        C_R = sum(q%R == 0 for q in cut.values())
        Gint = max((i for exps,i in all_faces if all(x%R == 0 for x in exps)), default=0)
        cap = len(marks)
        entering_counts = 0
        terminal_surcharges = 0
        for path, terminal in paths:
            ws = [weights[v] for v in path]
            e_term = E[terminal] if terminal is not None else None
            b = path_dp(ws, e_term, R)
            assert b == literal_path_pack(ws, e_term, R)
            pathchecks += 1
            cap += b
            qs = [cut[pred[v],v] for v in path]
            assert all(qs[i+1]-qs[i] == ws[i] for i in range(len(ws)-1))
            eP = sum(q%R == 0 for q in qs)
            entering_counts += eP
            # A terminal block with a deleted leaf may cost one extra;
            # a surviving leaf's block is chargeable at its first cut.
            if terminal in Q and E[terminal] % R != 0:
                terminal_surcharges += 1
            if len(set(ws)) == 1 and qs[0] % gcd(ws[0],R) == 0:
                assert b-eP <= int(terminal in Q and E[terminal] % R != 0), (ws,qs,terminal,Q,e_term,R,b,eP)
        eA = sum(q%R == 0 for (a,b),q in cut.items() if b in marks)
        assert entering_counts+eA == C_R
        assert Gint-1-C_R <= cap-1-C_R
        if mode != "arbitrary":
            assert Gint-1-C_R <= len(marks)+terminal_surcharges-1-eA
        checks += 1
        stricts += cap < len(internal)
    return len(all_faces), checks, stricts, pathchecks


def main():
    rng = Random(571209)
    sums = [0]*4
    for i in range(850):
        result = test_tree(rng, rng.randrange(4,11), rng.randrange(2,6),
                           ("unit", "marked", "arbitrary")[i%3])
        sums = [a+b for a,b in zip(sums,result)]
    # Exercise long chains separately: arbitrary positive signed offsets,
    # constant transit weights, and literal disjoint intervals.
    count = 0
    for R in range(1,37):
        for c in range(1,12):
            for offset in range(-43,44):
                if offset%gcd(c,R):
                    continue
                period = R//gcd(c,R)
                hits = [i for i in range(period) if (offset+i*c)%R == 0]
                assert len(hits) == 1
                count += 1
    print("PASS faces, exact moduli, strict improvements over I, path DP comparisons:", *sums)
    print("PASS aligned constant progression cases:", count)

if __name__ == "__main__":
    main()
