"""Deterministic incidence-coordinate recognition of total-uniform graphs.

Proof and complexity: ../im-results/quadratic-recognition-agent37.md.
Input is an adjacency matrix of a nonempty finite simple graph. Return the
common total length, or None. Standard-library reference implementation.
"""
from itertools import combinations

class Reject(Exception):
    pass

def require(test):
    if not test:
        raise Reject

def only(items):
    it = iter(items)
    x = next(it, None)
    require(x is not None and next(it, None) is None)
    return x

def put(mapping, key, value):
    require(key not in mapping or mapping[key] == value)
    mapping[key] = value

def plane_test(M, q):
    n = len(M)
    for transposed in (False, True):
        seen = [bytearray(n) for _ in range(n)]
        for h in range(n):
            pts = [p for p in range(n) if (M[h][p] if transposed else M[p][h])]
            require(len(pts) == q+1)
            for i, j in combinations(pts, 2):
                require(not seen[i][j])
                seen[i][j] = 1
        # Number of visited pairs = n*q*(q+1)/2 = n*(n-1)/2.

def field_test(add, mul):
    q = len(add)
    for a in range(q):
        require(add[a][0] == a and mul[a][1] == a and mul[a][0] == 0)
        require(sorted(add[a]) == list(range(q)))
        if a:
            require(sorted(mul[a]) == list(range(q)))
        for b in range(q):
            require(add[a][b] == add[b][a] and mul[a][b] == mul[b][a])
            for c in range(q):
                require(add[add[a][b]][c] == add[a][add[b][c]])
                require(mul[mul[a][b]][c] == mul[a][mul[b][c]])
                require(mul[a][add[b][c]] == add[mul[a][b]][mul[a][c]])

def geometry(M):
    """Return rank of a point-hyperplane geometry, raising Reject otherwise."""
    n = len(M)
    require(n >= 3 and all(len(row) == n for row in M))
    h = sum(M[0])
    require(0 < h < n and all(sum(row) == h for row in M))
    require(all(sum(M[p][j] for p in range(n)) == h for j in range(n)))
    if h == 1:                       # any finite irreducible rank-two line
        return 2
    q, rem = divmod(n-1, h)
    require(not rem and q >= 2)
    size, s = 1, 1
    while size < n:
        size = 1 + q*size
        s += 1
    require(size == n and s >= 3)
    if s == 3:
        plane_test(M, q)
        return 3

    # Coordinate hyperplanes: their independent defining forms are a basis.
    remaining, H = list(range(n)), []
    while remaining:
        require(len(H) < s)
        j = next(j for j in range(n) if not M[remaining[0]][j])
        H.append(j)
        remaining = [p for p in remaining if M[p][j]]
    require(len(H) == s)
    support = [sum((1 << i) for i in range(s) if not M[p][H[i]]) for p in range(n)]
    require(all(support))
    E = [only(p for p in range(n) if support[p] == 1 << i) for i in range(s)]
    f = next((p for p in range(n) if support[p] == (1 << s)-1), None)
    require(f is not None)
    hsupp = [sum(1 << i for i in range(s) if not M[E[i]][j]) for j in range(n)]
    require(all(hsupp))
    pairs = list(combinations(range(s), 2))
    pencils, raw, label = {}, {}, {}
    for i, j in pairs:
        P = [u for u in range(n) if not hsupp[u] & ~((1 << i) | (1 << j))]
        require(len(P) == q+1 and H[i] in P and H[j] in P)
        pencils[i,j] = P
        R = [None]*n
        for p in range(n):
            if support[p] & (1 << i):
                u = only(u for u in P if u != H[i] and M[p][u])
                require((u == H[j]) == (not support[p] & (1 << j)))
                R[p] = u
        raw[i,j] = R
    def check_labels(i, j, L):
        require(len(L) == q and sorted(L.values()) == list(range(q)))
        require(L.get(H[j]) == 0 and H[i] not in L)
        label[i,j] = L

    # Arbitrary field symbols on the first coordinate line. The frame f
    # specifies 1; diagonal hyperplanes transport the symbols to other axes.
    one = raw[0,1][f]
    require(one != H[1])
    L = {H[1]: 0, one: 1}
    for u in pencils[0,1]:
        if u != H[0] and u not in L:
            L[u] = len(L)
    check_labels(0, 1, L)
    affine = [p for p in range(n) if support[p] & 1]
    for j in range(2, s):
        D = raw[1,j][f]
        L = {}
        for p in affine:
            if M[p][D]:
                put(L, raw[0,j][p], label[0,1][raw[0,1][p]])
        check_labels(0, j, L)
    for i, j in pairs:
        if i == 0:
            continue
        L = {}
        for p in affine:
            if label[0,i][raw[0,i][p]] == 1:
                put(L, raw[i,j][p], label[0,j][raw[0,j][p]])
        check_labels(i, j, L)

    # Normalized vectors with first nonzero coordinate 1, ranked in base q.
    offset = [0]*s
    for i in range(1, s):
        offset[i] = offset[i-1] + q**(s-i)
    def index(v):
        i = next(i for i, a in enumerate(v) if a)
        require(v[i] == 1)
        z = 0
        for a in v[i+1:]:
            z = q*z+a
        return offset[i]+z
    by_index = [None]*n
    for p in range(n):
        i = (support[p] & -support[p]).bit_length()-1
        v = [0]*s
        v[i] = 1
        for j in range(i+1, s):
            v[j] = label[i,j][raw[i,j][p]]
        u = index(v)
        require(by_index[u] is None)
        by_index[u] = p
    require(all(p is not None for p in by_index))
    def point(v):
        return by_index[index(v)]
    def affine2(a, b):
        return point([1,a,b]+[0]*(s-3))

    # Read multiplication from rays through (0,0), and addition from
    # parallel lines of slope one in the same affine coordinate plane.
    mul = [[None]*q for _ in range(q)]
    mul[0] = [0]*q
    for a in range(1, q):
        for b in range(q):
            p = affine2(a,b)
            t = label[1,2][raw[1,2][p]]
            require(mul[a][t] in (None,b))
            mul[a][t] = b
    infinity = point([0,1,1]+[0]*(s-3))
    parallel = [u for u in range(n) if u != H[0] and M[infinity][u]
                and all(M[E[i]][u] for i in range(3,s))]
    require(len(parallel) == q)
    intercept = {u: only(c for c in range(q) if M[affine2(0,c)][u]) for u in parallel}
    require(sorted(intercept.values()) == list(range(q)))
    add = [[None]*q for _ in range(q)]
    for a in range(q):
        for b in range(q):
            u = only(u for u in parallel if M[affine2(a,b)][u])
            c = intercept[u]
            require(add[a][c] in (None,b))
            add[a][c] = b
    require(all(a is not None for table in (add,mul) for row in table for a in row))
    field_test(add, mul)
    neg = [row.index(0) for row in add]
    inv = [None]+[row.index(1) for row in mul[1:]]

    # Recover normalized coefficient vectors of all hyperplanes. Check every
    # incidence using a q-ary prefix tree (constant amortized work per leaf).
    # Precompute the coordinate-line points used for each coefficient.
    axis_line = {}
    for i,j in pairs:
        L = []
        for t in range(1,q):
            v = [0]*s
            v[i],v[j] = 1,t
            L.append((t,point(v)))
        axis_line[i,j] = L
    seen = bytearray(n)
    for u in range(n):
        i = (hsupp[u] & -hsupp[u]).bit_length()-1
        a = [0]*s
        a[i] = 1
        for j in range(i+1,s):
            if hsupp[u] & (1 << j):
                t = only(t for t,p in axis_line[i,j] if M[p][u])
                a[j] = neg[inv[t]]
        idx = index(a)
        require(not seen[idx])
        seen[idx] = 1
        def visit(j, z, value, start):
            if j == s:
                require(bool(M[by_index[start+z]][u]) == (value == 0))
                return
            for b in range(q):
                visit(j+1, q*z+b, add[value][mul[a[j]][b]], start)
        for j in range(s):
            visit(j+1, 0, a[j], offset[j])
    return s

def recognize(A):
    """Exact rank or None; deterministic O(n^2) word operations."""
    try:
        n = len(A)
        require(n > 0 and all(len(row) == n and any(row) for row in A))
        require(all(not A[i][i] and all(A[i][j] == A[j][i] for j in range(i)) for i in range(n)))
        # Radix-sort binary rows in O(n^2) worst-case time (no hashing).
        order = list(range(n))
        for j in range(n-1,-1,-1):
            order = [i for i in order if not A[i][j]]+[i for i in order if A[i][j]]
        reps = [i for k,i in enumerate(order) if k == 0 or A[i] != A[order[k-1]]]
        Q = [bytearray(bool(A[i][j]) for j in reps) for i in reps]
        unseen = set(range(len(Q)))
        rank = 0
        while unseen:
            v = min(unseen)
            unseen.remove(v)
            comp, color, bip = [v], {v:0}, True
            for i in comp:
                for j,b in enumerate(Q[i]):
                    if b:
                        if j not in color:
                            comp.append(j)
                            color[j] = 1-color[i]
                            unseen.remove(j)
                        elif color[i] == color[j]:
                            bip = False
            if all(Q[i][j] for i,j in combinations(comp,2)):
                rank += 2
            elif bip:
                P = [i for i in comp if color[i] == 0]
                H = [i for i in comp if color[i] == 1]
                require(len(P) == len(H))
                rank += 2*geometry([bytearray(1-Q[i][j] for j in H) for i in P])
            else:
                s = geometry([bytearray(1-Q[i][j] for j in comp) for i in comp])
                require(s >= 4 and s%2 == 0)
                rank += s
        return rank
    except Reject:
        return None

def recognize_open(A):
    """Ordinary-open uniform rank, or None, on isolate-free simple graphs."""
    rank = recognize(A)
    if rank is None:
        return None
    n = len(A)
    order = list(range(n))
    for j in range(n-1,-1,-1):
        order = [i for i in order if not A[i][j]]+[i for i in order if A[i][j]]
    for k,i in enumerate(order):
        if not ((k and A[i] == A[order[k-1]]) or
                (k+1 < n and A[i] == A[order[k+1]])):
            return None
    return rank

if __name__ == '__main__':
    # Standalone smoke test; larger independent regression in the companion.
    assert recognize([bytearray([0,1]),bytearray([1,0])]) == 2
    print('PASS smoke')
