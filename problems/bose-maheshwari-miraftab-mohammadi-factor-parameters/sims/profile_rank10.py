"""Exact small-order regression for the rank-bounded factor profile theorem.

The production FPT algorithm uses fixed-dimensional ILP; this regression
enumerates bounded profile multiplicities, avoiding external solver tolerances.
"""
from itertools import combinations, combinations_with_replacement, product
from functools import lru_cache
from random import Random
from fractions import Fraction


def graphs(n):
    edges = list(combinations(range(n), 2))
    for mask in range(1 << len(edges)):
        adj = [0]*n
        for i, (u, v) in enumerate(edges):
            if mask >> i & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        yield tuple(adj)


def neighbors(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit


def literal_product(B, C):
    """Return binary product adjacency if graphical, otherwise None."""
    out = []
    for i, row in enumerate(B):
        x = 0
        for w in neighbors(row):
            if x & C[w]:
                return None
            x |= C[w]
        if x >> i & 1:
            return None
        out.append(x)
    if any((out[i] >> j & 1) != (out[j] >> i & 1)
           for i in range(len(B)) for j in range(i)):
        return None
    return tuple(out)


def row_types(A):
    d = {}
    for i, row in enumerate(A):
        d.setdefault(row, []).append(i)
    parts = list(d.values())
    t = [0]*len(A)
    for k, part in enumerate(parts):
        for v in part:
            t[v] = k
    Q = tuple(sum((1 << j) for j, p in enumerate(parts) if A[part[0]] >> p[0] & 1)
              for part in parts)
    return parts, t, Q


@lru_cache(maxsize=None)
def rational_rank(A):
    n = len(A)
    M = [[Fraction(row >> j & 1) for j in range(n)] for row in A]
    r = 0
    for j in range(n):
        p = next((p for p in range(r, n) if M[p][j]), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        for i in range(r+1, n):
            if M[i][j]:
                f = M[i][j] / M[r][j]
                for k in range(j, n):
                    M[i][k] -= f*M[r][k]
        r += 1
    return r


def induced(A, vertices):
    return tuple(sum(1 << j for j, v in enumerate(vertices) if A[u] >> v & 1)
                 for u in vertices)


def construct_for_types(G, Q, tau, sizes):
    """One fixed quotient, map to target types, and positive class sizes.
    Return a factor pair or None by exact enumeration of per-vertex profiles.
    This is just the small-order oracle for the ILP constraints.
    """
    q = len(Q)
    T, _, A = row_types(G)
    if any(not row for row in Q):
        return None
    if any(sum(sizes[j] for j in range(q) if tau[j] == t) != len(part)
           for t, part in enumerate(T)):
        return None
    if min(sizes) < 1:
        return None
    pools = [list(part) for part in T]
    parts = []
    for j, size in enumerate(sizes):
        parts.append(pools[tau[j]][:size])
        del pools[tau[j]][:size]
    # Profile masks of types containing a unique C-neighbor.
    allowed = []
    for j in range(q):
        allowed.append([mask for mask in range(1 << q)
                        if all((Q[i] & mask).bit_count() == (A[tau[i]] >> tau[j] & 1)
                               for i in range(q))])
    if any(not a for a in allowed):
        return None
    for profiles in product(*(a for j in range(q) for a in [allowed[j]]*sizes[j])):
        selected = [[[] for _ in range(q)] for _ in range(q)]
        k = 0
        for j in range(q):
            for v in parts[j]:
                for h in neighbors(profiles[k]):
                    selected[j][h].append(v)
                k += 1
        if any(len(selected[j][j]) % 2 for j in range(q)):
            continue
        if any(len(selected[j][h]) != len(selected[h][j])
               for j in range(q) for h in range(j)):
            continue
        B = [0]*len(G)
        C = [0]*len(G)
        for j in range(q):
            row = sum(1 << v for h in neighbors(Q[j]) for v in parts[h])
            for v in parts[j]:
                B[v] = row
            xs = selected[j][j]
            for u, v in zip(xs[::2], xs[1::2]):
                C[u] |= 1 << v
                C[v] |= 1 << u
            for h in range(j):
                for u, v in zip(selected[j][h], selected[h][j]):
                    C[u] |= 1 << v
                    C[v] |= 1 << u
        B, C = tuple(B), tuple(C)
        assert literal_product(B, C) == G
        assert rational_rank(B) == rational_rank(Q)
        return B, C
    return None


def fixed_B_profiles(B, G):
    """Specified-B case, including isolated target vertices."""
    n = len(G)
    active = [i for i in range(n) if G[i]]
    if not active:
        return (0,)*n
    support = sum(1 << i for i in active)
    if any(not B[i] or B[i] & ~support for i in active):
        return None
    B0, G0 = induced(B, active), induced(G, active)
    parts, _, Q = row_types(B0)
    T, tt, _ = row_types(G0)
    if any(len({tt[v] for v in part}) != 1 for part in parts):
        return None
    tau = [tt[part[0]] for part in parts]
    result = construct_for_types(G0, Q, tau, [len(part) for part in parts])
    if result is None:
        return None
    B1, C1 = result
    # The type solver may permute vertices within target twin classes.
    # Undo its canonical repartition to obtain a completion of the given B.
    newparts = [[] for _ in parts]
    pool = [list(part) for part in T]
    for j, part in enumerate(parts):
        newparts[j] = pool[tau[j]][:len(part)]
        del pool[tau[j]][:len(part)]
    perm = {u: v for j in range(len(parts)) for u, v in zip(newparts[j], parts[j])}
    C = [0]*n
    for u, row in enumerate(C1):
        C[active[perm[u]]] = sum(1 << active[perm[v]] for v in neighbors(row))
    C = tuple(C)
    assert literal_product(B, C) == G
    return C


def compositions(total, k):
    if k == 1:
        if total >= 1:
            yield (total,)
        return
    for a in range(1, total-k+2):
        for tail in compositions(total-a, k-1):
            yield (a,) + tail


def bounded_rank_factor(G, k):
    """Literal quotient enumeration and profile-count oracle on small n."""
    n = len(G)
    active = [i for i, row in enumerate(G) if row]
    if not active:
        return True
    G = induced(G, active)
    T, _, _ = row_types(G)
    t = len(T)
    if rational_rank(G) > k:
        return False
    for q in range(t, min(len(G), 1 << k)+1):
        for Q in graphs(q):
            if any(not row for row in Q) or len(set(Q)) != q or rational_rank(Q) > k:
                continue
            for tau in combinations_with_replacement(range(t), q):
                if len(set(tau)) != t:
                    continue
                lists = [[j for j in range(q) if tau[j] == a] for a in range(t)]
                if any(len(lst) > len(T[a]) for a, lst in enumerate(lists)):
                    continue
                for sizes0 in product(*(list(compositions(len(T[a]),len(lst))) for a,lst in enumerate(lists))):
                    sizes = [0]*q
                    for lst, nums in zip(lists, sizes0):
                        for j, sz in zip(lst, nums):
                            sizes[j] = sz
                    if construct_for_types(G,Q,tau,sizes) is not None:
                        return True
    return False


def bounded_two_ranks(G, kB, kC):
    """Independent exact enumeration of intersection-count ILPs for n <= 4."""
    active = [i for i,row in enumerate(G) if row]
    if not active:
        return True
    G = induced(G, active)
    T, _, A = row_types(G)
    n, t = len(G), len(T)
    if rational_rank(G) > min(kB,kC):
        return False
    def quotients(k):
        for q in range(t,min(n,1<<k)+1):
            for Q in graphs(q):
                if any(not row for row in Q) or len(set(Q)) != q or rational_rank(Q)>k:
                    continue
                for tau in combinations_with_replacement(range(t),q):
                    if len(set(tau)) == t:
                        yield Q,tau
    first,second = list(quotients(kB)),list(quotients(kC))
    for Q,tau in first:
        for R,sigma in second:
            q,r=len(Q),len(R)
            # Assign each actual vertex a pair of quotient labels.
            options = [[(i,j) for i in range(q) for j in range(r)
                        if tau[i]==a==sigma[j]] for a,part in enumerate(T) for _ in part]
            for assignment in product(*options):
                if len({i for i,j in assignment})!=q or len({j for i,j in assignment})!=r:
                    continue
                N=[[0]*r for _ in range(q)]
                for i,j in assignment:
                    N[i][j]+=1
                if not all(sum(N[b][c] for b in neighbors(Q[i]) for c in neighbors(R[j]))
                           == (A[tau[i]]>>sigma[j]&1)
                           for i in range(q) for j in range(r)):
                    continue
                vertices=[v for part in T for v in part]
                B=[0]*n; C=[0]*n
                for u,(i,j) in zip(vertices,assignment):
                    B[u]=sum(1<<v for v,(b,c) in zip(vertices,assignment) if Q[i]>>b&1)
                    C[u]=sum(1<<v for v,(b,c) in zip(vertices,assignment) if R[j]>>c&1)
                assert literal_product(B,C)==G
                assert rational_rank(tuple(B))<=kB and rational_rank(tuple(C))<=kC
                return True
    return False


def main():
    checks = rank_checks = two_rank_checks = 0
    for n in range(1,5):
        gs = list(graphs(n))
        minrank = {G: n+1 for G in gs}
        ranks = {G: set() for G in gs}
        for B in gs:
            rb = rational_rank(B)
            reachable=set()
            for C in gs:
                G=literal_product(B,C)
                reachable.add(G)
                if G is not None:
                    ranks[G].add((rb,rational_rank(C)))
            for G in gs:
                truth = G in reachable
                assert (fixed_B_profiles(B,G) is not None) == truth, (B,G)
                if truth:
                    minrank[G] = min(minrank[G], rb)
                checks += 1
        for G in gs:
            for k in range(n+1):
                assert bounded_rank_factor(G,k) == (minrank[G] <= k), (G,k,minrank[G])
                rank_checks += 1
            for kB in range(n+1):
                for kC in range(kB,n+1):
                    truth=any(a<=kB and b<=kC for a,b in ranks[G])
                    assert bounded_two_ranks(G,kB,kC)==truth, (G,kB,kC)
                    two_rank_checks+=1
    rng = Random(6010)
    gs = list(graphs(5))
    for B in rng.sample(gs,64):
        reachable = {literal_product(B,C) for C in gs}
        for G in gs:
            assert (fixed_B_profiles(B,G) is not None) == (G in reachable), (B,G)
            checks += 1
    # Genuine low-rank B with arbitrarily many twins, and non-low-rank C.
    for m in (2,4,8):
        G = tuple([sum(1<<j for j in range(m,2*m))]*m + [(1<<m)-1]*m)
        Q = (2,1)
        assert construct_for_types(G,Q,(0,1),(m,m)) is not None
    print('fixed B profile comparisons:',checks)
    print('rank-bounded quotient comparisons:',rank_checks)
    print('two-rank intersection comparisons:',two_rank_checks)
    print('PASS')

if __name__ == '__main__':
    main()
