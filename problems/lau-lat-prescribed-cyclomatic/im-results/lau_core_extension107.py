from collections import deque
from math import gcd
from random import Random


def construct(groups, peripheral, edges, n=None, literal=False):
    hubs = [v for group in groups for v in group]
    h, k = len(hubs), len(groups)
    q = list(map(len, groups))
    H, P = set(hubs), set(peripheral)
    group_id = {v: i for i, group in enumerate(groups) for v in group}
    assert h and all(q) and len(H) == h and H.isdisjoint(P)
    ed = [tuple(sorted(e)) for e in edges]
    assert len(set(ed)) == len(ed)
    assert all(x != y and {x, y} <= H | P and (x in H or y in H) for x, y in ed)
    internal = [e for e in ed if set(e) <= H]
    assert all(group_id[x] != group_id[y] for x, y in internal)
    rows = {p: [e for e in ed if p in e] for p in P}
    assert all(rows.values())
    D = sum(len(row)-1 for row in rows.values())
    B = h + len(internal) + D
    d = gcd(*q)
    el, vl, sums = {}, {}, {}
    small = set(range(1, B))
    if internal:
        m = len(internal)
        for i, e in enumerate(internal[:-1], 1):
            el[e] = i
        el[internal[-1]] = m + (-sum(el.values())-m) % d
        assert sum(el.values()) % d == 0
        small -= set(el.values())
    pool = iter(sorted(small))
    for v in hubs[:-1]:
        vl[v] = next(pool)
    z = B
    for p, row in sorted(rows.items()):
        if len(row) == 1:
            continue
        el[row[0]] = z
        for e in row[1:]:
            el[e] = next(pool)
        z = sum(el[e] for e in row)
        sums[p] = z
    vl[hubs[-1]] = z
    assert next(pool, None) is None
    K = 2*d*((z + sum(len(row)==1 for row in rows.values()) + 2*d-1)//(2*d))
    free = iter(sorted(set(range(B+1, K+1)) - set(sums.values())))
    for p, row in sorted(rows.items()):
        if len(row)==1:
            sums[p] = el[row[0]] = next(free)
    W = {v: vl[v] + sum(el[e] for e in el if v in e) for v in H}
    deg = {v: sum(v in e for e in ed) for v in H}
    # New leaves are stored only during literal tests.
    nxt = max(H | P)+1
    def add(v, a):
        nonlocal nxt
        W[v] += a
        deg[v] += 1
        if literal:
            el[(v,nxt)] = sums[nxt] = a
            nxt += 1
    for a in free:
        add(hubs[0], a)
    assert sum(W.values()) % d == 0
    def block(order, donor=None, recipient=None):
        nonlocal K
        order = list(order)
        if donor is not None:
            order = [recipient,donor] + [v for v in order if v not in (recipient,donor)]
        m = len(order)
        for j,v in enumerate(order, 1):
            low = K+j
            if donor is not None and j <= 2:
                low = K+3-j
            add(v,low)
            add(v,K+2*m+1-j)
        K += 2*m
    # Bounded residue correction: last class is reservoir.
    S = [sum(W[v] for v in group) for group in groups]
    shift = [(-S[i]) % q[i] for i in range(k-1)]
    shift.append(-sum(shift))
    target = (S[-1]+shift[-1]) % q[-1]
    seen = {0: None}
    queue = deque([0])
    while target not in seen:
        a = queue.popleft()
        for i in range(k-1):
            b = (a+q[i]) % q[-1]
            if b not in seen:
                seen[b] = (a,i)
                queue.append(b)
    a = target
    while a:
        a,i = seen[a]
        shift[i] += q[i]
        shift[-1] -= q[i]
    for i,delta in enumerate(shift[:-1]):
        for _ in range(delta):
            block(groups[i]+groups[-1],groups[-1][0],groups[i][0])
    assert all(sum(W[v] for v in group)%len(group)==0 for group in groups)
    for group in groups:
        while True:
            A = sum(W[v] for v in group)//len(group)
            donors = [v for v in group if W[v]>A]
            if not donors:
                break
            receiver = next(v for v in group if W[v]<A)
            block(group,donors[0],receiver)
    assert all(len({W[v] for v in group})==1 for group in groups)
    M0 = K
    L = 3**(k-1)
    exps = [L-3**(k-1-j) for j in range(1,k)]+[L]
    C = 2*(M0+2*h)
    U = max(deg.values())+3
    threshold = 2*C*max(U,2)+1
    if n is None:
        n = threshold
    for group,a in zip(groups,exps):
        r = n**a
        if literal:
            for _ in range(r):
                block(group)
        else:
            m = len(group)
            inc = r*(2*K+2*m*r+1)
            for v in group:
                W[v] += inc
                deg[v] += 2*r
            K += 2*m*r
    N = 2*K-B
    if n >= threshold:
        assert min((deg[v]+1)*(deg[v]+2)//2 for v in groups[0]) > 2*N
        for g,f in zip(groups,groups[1:]):
            assert min((deg[v]+1)*(deg[v]+2)//2 for v in f)>max((deg[v]+1)*N for v in g)
        assert len({W[v] for v in H}|{2*K+1})==k+1
    if literal:
        for p,a in sums.items():
            vl[p]=2*K+1-a
        assert sorted(list(vl.values())+list(el.values()))==list(range(1,N+1))
        sums2 = dict(vl)
        for (u,v),a in el.items():
            sums2[u]+=a
            sums2[v]+=a
        assert all(sums2[p]==2*K+1 for p in sums)
        assert all(sums2[v]==W[v] for v in H)
        assert set(ed) <= set(el)
    return threshold


def main():
    rng=Random(107)
    cases=[]
    for _ in range(120):
        k=rng.randrange(1,4)
        q=[rng.randrange(1,4) for _ in range(k)]
        groups=[]
        h=0
        for m in q:
            groups.append(list(range(h,h+m)))
            h+=m
        P=list(range(h,h+rng.randrange(4)))
        gid={v:i for i,g in enumerate(groups) for v in g}
        E=[(u,v) for u in range(h) for v in range(u+1,h) if gid[u]!=gid[v] and rng.randrange(3)==0]
        for p in P:
            row=[(v,p) for v in range(h) if rng.randrange(2)]
            E.extend(row or [(rng.randrange(h),p)])
        cases.append((groups,P,E))
    # gcd>1, multiple non-singleton groups, an internal edge, degree-three periphery.
    cases.extend([([[0,1],[2,3]],[4],[(0,2),(0,4),(1,4),(2,4)]), ([[0]],[1],[(0,1)]), ([[0,1]],[],[])])
    for args in cases:
        construct(*args,n=1,literal=True)
        construct(*args)
    print(f'{len(cases)} literal label permutations and {len(cases)} exact threshold separation checks PASS')

if __name__=='__main__':
    main()
