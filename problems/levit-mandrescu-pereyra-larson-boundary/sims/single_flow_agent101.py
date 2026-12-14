"""Independent exact tests for the one-flow Horn characterization.
No external dependencies. Doubled-network flow is integral; store twice the
symmetrized edge masses so all arithmetic is integer. Brute-force all subsets
only for independent diagnostics, not the polynomial algorithm.
"""
from collections import deque
from functools import reduce
from itertools import combinations, product
from random import Random
from operator import or_, and_


def bits(s):
    while s:
        b = s & -s
        yield b.bit_length() - 1
        s ^= b


def neigh(adj, s):
    return reduce(or_, (adj[v] for v in bits(s)), 0)


def one_flow(adj, w):
    n = len(w)
    source, sink = 2*n, 2*n+1
    cap = [[0]*(2*n+2) for _ in range(2*n+2)]
    big = sum(w)+1
    for u in range(n):
        cap[source][u] = cap[u+n][sink] = w[u]
        for v in bits(adj[u]):
            cap[u][v+n] = big
    res = [row[:] for row in cap]
    value = 0
    while True:
        par = [-1]*len(res)
        par[source] = source
        q = deque([source])
        while q and par[sink] < 0:
            u = q.popleft()
            for v, c in enumerate(res[u]):
                if c and par[v] < 0:
                    par[v] = u
                    q.append(v)
        if par[sink] < 0:
            break
        v = sink
        path = []
        while v != source:
            u = par[v]
            path.append((u,v))
            v = u
        k = min(res[u][v] for u,v in path)
        for u,v in path:
            res[u][v] -= k
            res[v][u] += k
        value += k
    support = [0]*n
    slack2 = [2*x for x in w]
    for u in range(n):
        for v in bits(adj[u]):
            if u < v:
                g2 = cap[u][v+n]-res[u][v+n] + cap[v][u+n]-res[v][u+n]
                assert g2 >= 0
                if g2:
                    support[u] |= 1 << v
                    support[v] |= 1 << u
                    slack2[u] -= g2
                    slack2[v] -= g2
    assert min(slack2, default=0) >= 0
    assert sum(slack2) == 2*(sum(w)-value)
    pin = sum(1 << v for v,x in enumerate(slack2) if x)
    imp = [neigh(support, a) for a in adj]
    return sum(w)-value, pin, imp


def closure(imp, x):
    while True:
        y = x | neigh(imp, x)
        if x == y:
            return x
        x = y


def check(adj, w):
    n = len(w)
    full = (1 << n)-1
    positive = sum(1 << v for v,x in enumerate(w) if x)
    independent = lambda s: not (s & neigh(adj,s))
    mass = lambda s: sum(w[v] for v in bits(s))
    indep = [s for s in range(1 << n) if independent(s)]
    diff = {s: mass(s)-mass(neigh(adj,s)) for s in indep}
    d = max(diff.values())
    fam = {s for s in indep if diff[s] == d}
    maxmass = max(map(mass,fam))
    optcrit = {s for s in fam if mass(s)==maxmass}
    maxima = {s for s in indep if mass(s)==max(map(mass,indep))}
    kernel = reduce(and_,fam,full)
    diadem = reduce(or_,fam,0)
    nucleus = reduce(and_,optcrit,full)
    core = reduce(and_,maxima,full)
    corona = reduce(or_,maxima,0)
    dd,pin,imp = one_flow(adj,w)
    assert d==dd
    assert fam == {s for s in indep if pin & s == pin and closure(imp,s)==s}
    assert kernel == closure(imp,pin)
    assert diadem == sum(1 << v for v in range(n) if independent(closure(imp,pin | (1 << v))))
    for s in fam:
        for t in fam:
            assert s | (t & ~neigh(adj,s)) in fam
    # Positive support is essential for canonical closed neighborhood and nucleus.
    D = diadem & positive
    assert nucleus == D & ~neigh(adj,D)
    projected = {s & positive for s in fam}
    projected_opt = {s & positive for s in optcrit}
    maximal = {s for s in projected if not any(s != t and s & t == s for t in projected)}
    assert projected_opt == maximal
    L = (D | neigh(adj,D)) & positive
    for s in maximal:
        assert (s | neigh(adj,s)) & positive == L
    R = positive & ~L
    boundary = L & neigh(adj,R)
    res_indep = [s for s in indep if not (s & ~R)]
    res_alpha = max(map(mass,res_indep))
    res_core = reduce(and_,(s for s in res_indep if mass(s)==res_alpha),R)
    assert all(mass(s)-mass(neigh(adj,s)&R)<0 for s in res_indep if s)
    assert (core == nucleus) == (res_core == 0 and not (boundary & corona))
    return len(indep),len(fam)


def graph(n, mask):
    a = [0]*n
    for i,(u,v) in enumerate(combinations(range(n),2)):
        if mask >> i & 1:
            a[u] |= 1 << v
            a[v] |= 1 << u
    return a


def main():
    cases = sets = critical = 0
    def run(a,w):
        nonlocal cases,sets,critical
        x,y = check(a,w)
        cases += 1
        sets += x
        critical += y
    for n in range(5):
        for mask in range(1 << (n*(n-1)//2)):
            a = graph(n,mask)
            for w in product(range(3),repeat=n):
                run(a,w)
    for n in [5,6]:
        for mask in range(1 << (n*(n-1)//2)):
            run(graph(n,mask),[1]*n)
    rng = Random(101)
    for n in range(5,11):
        for _ in range(500):
            run(graph(n,rng.getrandbits(n*(n-1)//2)),[rng.randrange(8) for v in range(n)])
    print(f'PASS {cases} graphs/weights; {sets} independent sets; {critical} critical sets; seed=101')

if __name__ == '__main__':
    main()
