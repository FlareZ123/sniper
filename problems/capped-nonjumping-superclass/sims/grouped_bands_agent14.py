"""Exact diagnostics for grouped nonuniform rank-band interval products.
No external libraries. Tests pair partition before local geometric completion.
"""
from collections import defaultdict
from random import Random


def schedule(p, w, z):
    assert 1 <= w <= z <= p*w
    s0 = 1
    while 2*z*s0 < p*w:
        s0 *= 2
    root = 1 << p.bit_length()  # strictly larger than all lists
    s = root
    out = []
    while s > s0:
        out.append((s, s//2))
        s //= 2
    m = s0.bit_length()-1
    a = 0
    while a < m:
        delta = min(m-a, max(1, a//8))
        t = s >> delta
        assert 8*delta <= a+8 and a+delta <= m
        assert delta == 1 or 9*delta <= m
        if a >= 16 and a+delta < m:
            assert 16*delta >= a
        out.append((s, t))
        s, a = t, a+delta
    assert s == 1
    return out, s0


def groups(l, u, levels):
    """Maximal aligned blocks, merged within their partially met parent."""
    out = []
    for s, t in levels:
        b = s//t
        by_parent = defaultdict(list)
        for j in range((l+t-1)//t, u//t):
            i = j//b
            if l <= i*s and (i+1)*s <= u:
                continue
            by_parent[i].append(j)
        assert len(by_parent) <= 2
        for i, children in by_parent.items():
            assert children == list(range(children[0], children[-1]+1))
            a, h = children[0]*t, (children[-1]+1)*t
            assert l <= a < h <= u and t <= h-a <= s
            assert i*s <= a < h <= (i+1)*s
            out.append((s,t,a,h))
    covered = [j for _,_,a,h in out for j in range(a,h)]
    assert sorted(covered) == list(range(l,u))
    return out


def runs(history):
    active = {}
    for j, labels in enumerate(history):
        for v in set(active)-labels:
            yield v, active.pop(v), j
        for v in labels-set(active):
            active[v] = j
    for v,l in active.items():
        yield v,l,len(history)


def check_histories(histories):
    p = sum(map(len,histories))
    w = max(len(h[0]) for h in histories)
    allruns = [(i,v,l,u) for i,h in enumerate(histories) for v,l,u in runs(h)]
    z = len(allruns)
    levels, _ = schedule(p,w,z)
    products = defaultdict(set)
    for i,v,l,u in allruns:
        for s,t,a,h in groups(l,u,levels):
            key = i,s,t,a,h
            assert v not in products[key]
            products[key].add(v)
    pairs = set()
    costs = defaultdict(lambda: [0,0,0,0])
    for (i,s,t,a,h),labels in products.items():
        assert len(labels)<=w
        for j in range(a,h):
            assert labels <= histories[i][j]
            for v in labels:
                pair=(i,v,j)
                assert pair not in pairs
                pairs.add(pair)
        rec=costs[s,t]
        rec[0]+=1
        rec[1]+=h-a
        rec[2]+=len(labels)
        rec[3]+=(h-a)*len(labels)
    expected={(i,v,j) for i,h in enumerate(histories) for j,vs in enumerate(h) for v in vs}
    assert pairs==expected
    for (s,t),(m,c,r,area) in costs.items():
        b=s//t
        assert m*s<=p*b*b
        assert c<=p*b*b
        assert r<=2*z and r*t<=p*w and area<=p*w
    return len(products),len(pairs)


def main():
    rng=Random(14)
    intervals=schedules=histories_count=products=pairs=0
    for p in range(1,90):
        for z in range(1,p+1):
            lev,_=schedule(p,1,z)
            schedules+=1
            for l in range(0,p,max(1,p//7)):
                for u in range(l+1,p+1,max(1,p//9)):
                    groups(l,u,lev)
                    intervals+=1
    for _ in range(10000):
        p=rng.randint(1,10**18)
        w=rng.randint(1,10**12)
        z=rng.randint(w,p*w)
        schedule(p,w,z)
        schedules+=1
    for _ in range(2500):
        histories=[]
        for i in range(rng.randint(1,6)):
            w=rng.randint(1,18)
            length=rng.randint(1,80)
            current=set(range(w))
            h=[]
            for j in range(length):
                k=rng.randrange(w+1)
                current-=set(rng.sample(sorted(current),k))
                current|=set(rng.sample(sorted(set(range(3*w))-current),k))
                h.append(current.copy())
            histories.append(h)
        a,b=check_histories(histories)
        histories_count+=1; products+=a; pairs+=b
    print(f'PASS schedules={schedules} intervals={intervals} histories={histories_count} products={products} pairs={pairs}')

if __name__=='__main__':
    main()
