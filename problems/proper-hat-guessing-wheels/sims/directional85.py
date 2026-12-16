from itertools import combinations, product
Q = set(range(8))

def comps(f, D):
    s = set(D)
    out = []
    while s:
        v = s.pop()
        c = {v}
        old = set()
        while c != old:
            old = set(c)
            c.update(f[x] for x in list(c))
            c.update(x for x in D if f[x] in c)
        if not c <= set(D):
            return []
        s -= c
        out.append(c)
    return out

def complement(h, k, f):
    D = Q - {h, k}
    if any(f[x] not in D - {x} for x in D):
        return None
    cc = comps(f, D)
    if sorted(map(len, cc)) != [3, 3]:
        return None
    g = [-1]*8
    for C in cc:
        for a in C:
            g[a] = next(iter(C - {a, f[a]}))
    return g

def roots(h, N):
    B = Q - {h} - N
    if len(N) == 1:
        k, = N
        D = sorted(B)
        for S in combinations(D, 3):
            if D[0] not in S:
                continue
            T = set(D) - set(S)
            S = set(S)
            for outputs in product(*(sorted((S if a in S else T)-{a}) for a in D)):
                g = [-1]*8
                for a,x in zip(D, outputs):
                    g[a] = x
                g[k] = min(B)
                yield g
    elif len(N) == 2:
        for P0 in combinations(sorted(B), 2):
            P = set(P0)
            T = B-P
            for outputs in product(*(sorted(T-{a}) for a in sorted(T)), sorted(P), sorted(P)):
                g = [-1]*8
                p,q = P0
                g[p] = q
                g[q] = p
                for a,x in zip(sorted(T)+sorted(N), outputs):
                    g[a] = x
                yield g
    else:
        raise ValueError(N)

def solve(n, cycle):
    E = [(i,i+1) for i in range(n-1)] + ([(n-1,0)] if cycle else [])
    Ns = [set() for _ in range(n)]
    for h,k in E:
        Ns[h].add(k)
        Ns[k].add(h)
    visited = rootct = leaves = 0
    table = []
    def dfs(h):
        nonlocal visited, leaves
        visited += 1
        if h == n:
            leaves += 1
            if cycle:
                t = complement(n-1,0,table[-1])
                return t is not None and all(t[a] == table[0][a] for a in Q-{n-1,0})
            return True
        h0 = h-1
        t = complement(h0,h,table[-1])
        if t is None:
            return False
        B = Q-{h}-Ns[h]
        if any(t[a] not in B for a in Q-{h0,h}):
            return False
        for x in sorted(B):
            t[h0] = x
            table.append(t.copy())
            if dfs(h+1):
                return True
            table.pop()
        return False
    for g in roots(0,Ns[0]):
        rootct += 1
        table = [g]
        if dfs(1):
            for h,f in enumerate(table):
                assert all(f[a] in Q-{h,a} for a in Q-{h})
            for h,k in E:
                t = complement(h,k,table[h])
                assert t is not None and all(t[a] == table[k][a] for a in Q-{h,k})
            return True, rootct, visited, leaves, table
    return False, rootct, visited, leaves, None

if __name__ == '__main__':
    for c in (False,True):
        for n in range(4 if c else 2,9):
            z = solve(n,c)
            assert z[0] == (not c or n == 4)
            if c and n >= 5:
                assert z[1:4] == {5:(320,1360,80),6:(320,1840,160),7:(320,1800,80),8:(320,1680,0)}[n]
            print('C' if c else 'P',n,z[:4],z[-1])
