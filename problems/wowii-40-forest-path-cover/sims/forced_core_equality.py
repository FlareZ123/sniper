"""Targeted exact diagnostic for the tight-set deletion/equality argument.
No external libraries. It checks constructive feedback sets, not a census of
Ozols's original graph problem. Run python3 forced_core_equality.py.
"""
from itertools import product, combinations
from random import Random


def forest(n, edges, deleted):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    for a,b in edges:
        if a in deleted or b in deleted:
            continue
        x,y = root(a),root(b)
        if x == y:
            return False
        p[x] = y
    return True


def certificate(rows, kH):
    # X vertices 0..n-1; opposite-side H vertices n..n+kH-1;
    # root index 0. Return a strictly smaller FVS, or equality signature.
    n = len(rows)
    deg = [sum(h in row for row in rows) for h in range(kH)]
    rho = min(1,deg[0]) + sum(min(2,d) for d in deg[1:])
    if rho != 2*n:
        return None
    K = {h for h in range(1,kH) if deg[h]>=2}
    if not K:
        return None
    k = len(K)
    if deg[0] <= 1:
        D = {i for i,row in enumerate(rows) if len(row-K)>=2}
        if k+len(D)<n:
            return D | {n+h for h in K}
        assert k+len(D)==n
        return D | {n+h for h in K-{min(K)}}
    rest = [row-K-{0} for row in rows]
    D = {i for i,row in enumerate(rest) if len(row)>=2}
    assert k+len(D)+1<=n
    if k+len(D)+1<n:
        return D | {n+h for h in K|{0}}
    out = [i for i,row in enumerate(rest) if i not in D and row]
    assert len(out)<=1 and all(len(rest[i])==1 for i in out)
    if not out:
        return D | {n+h for h in (K-{min(K)})|{0}}
    u = out[0]
    missing = K-rows[u]
    if missing:
        return D | {n+h for h in (K-{min(missing)})|{0}}
    # Universal blocker signature. Optional stronger observation: root adjacent.
    if 0 not in rows[u]:
        return D | {n+h for h in K}
    return (u, frozenset(K), frozenset(D), next(iter(rest[u])))


def check(rows, kH):
    ans = certificate(rows,kH)
    if ans is None:
        return 0
    if isinstance(ans,tuple):
        u,K,D,h0=ans
        assert h0 not in K and h0 != 0 and K|{0}<=rows[u]
        assert sum(len(row-K-{0}) for row in rows)==2*len(D)+1
        assert all(len(row-K-{0})==(2 if i in D else int(i==u)) for i,row in enumerate(rows))
        return 2
    n = len(rows)
    assert len(ans)<n
    # H can be ANY forest: after deletion each surviving X has degree <=1,
    # independently of the structure of H. Test exactly that fact and a
    # representative connected H tree with root having a same-side leaf.
    assert all(i in ans or sum(n+h not in ans for h in row)<=1 for i,row in enumerate(rows))
    edges=[(i,n+h) for i,row in enumerate(rows) for h in row]
    edges += [(n+h,n+kH) for h in range(kH)]
    assert forest(n+kH+1,edges,ans)
    return 1


def main():
    c=[0,0,0]
    for n in range(1,4):
        for kH in range(1,5):
            subsets=[{h for h in range(kH) if mask>>h&1} for mask in range(1<<kH)]
            for rows in product(subsets,repeat=n):
                c[check(rows,kH)]+=1
    r=Random(4012)
    d=[0,0,0]
    for _ in range(100000):
        n=r.randrange(1,13); kH=r.randrange(1,17)
        rows=[{h for h in range(kH) if r.random()<r.random()} for i in range(n)]
        d[check(rows,kH)]+=1
    # For every k>=2, construct a tight set with a selected cycle and a
    # universal blocker: K_{k+1,k+1} into shared terminals and root, plus
    # a private neighbor of blocker. This does not claim FVS minimality.
    for k in range(2,25):
        rows=[set(range(k+1)) for _ in range(k)]+[set(range(k+2))]
        assert check(rows,k+2)==2
    print('exhaustive profiles:',sum(c),'not applicable:',c[0], 'explicit smaller FVS:',c[1], 'universal blocker:',c[2])
    print('random profiles:',sum(d),'not applicable:',d[0], 'explicit smaller FVS:',d[1], 'universal blocker:',d[2])
    print('23 constructed blocker families; PASS')

if __name__=='__main__':
    main()
