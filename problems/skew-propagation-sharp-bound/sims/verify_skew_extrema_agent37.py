"""Independent checks of the serial-five kernels and extremal families."""
from collections import Counter
from itertools import combinations, product


def rows(n, edges):
    a = [0]*n
    for u,v in edges:
        a[u] |= 1<<v
        a[v] |= 1<<u
    return a


def schedule(a, white):
    rounds = []
    while white:
        forced = 0
        for x in a:
            y = x & white
            if y and y & (y-1) == 0:
                forced |= y
        if not forced:
            return None
        rounds.append(forced)
        white ^= forced
    return rounds


def leaf_reduce(a, s):
    while s:
        for i, x in enumerate(a):
            t = x & s
            if s>>i&1 and t and t & (t-1) == 0:
                s ^= (1<<i) | t
                break
        else:
            return False
    return True


def mask(xs):
    return sum(1<<i for i in xs)


def kernels():
    edges = list(combinations(range(5), 2))
    tally = Counter()
    count_white = 0
    for m in range(1024):
        es = [e for i,e in enumerate(edges) if m>>i&1]
        a = rows(5, es)
        if not all(x and (x.bit_length()==1 or x>>(x.bit_length()-2)&1) for x in a):
            continue
        count_white += 1
        missing = tuple(sorted(set(range(1,6))-set(x.bit_length() for x in a)))
        n = 5+len(missing)
        seed_edges = list(combinations(range(5,n),2))
        types = [[1] if j==1 else [(3<<(j-2))|s for s in range(1<<(j-2))] for j in missing]
        for ts in product(*types):
            fixed = es + [(i,j) for i,t in enumerate(ts,5) for j in range(5) if t>>j&1]
            for k in range(1<<len(seed_edges)):
                aa = rows(n, fixed + [e for i,e in enumerate(seed_edges) if k>>i&1])
                assert any(leaf_reduce(aa,mask(s)) for s in combinations(range(n),6)), (m,ts,k)
                tally[missing] += 1
    assert count_white == 21 and sum(tally.values()) == 556
    print('white masks',count_white,'kernels',dict(sorted(tally.items())),'all induced-six PASS')


def subdiv(n, edges, uv, m):
    p = [uv[0],*range(n,n+2*m),uv[1]]
    es = [e for e in edges if set(e)!=set(uv)] + list(zip(p,p[1:]))
    return rows(n+2*m,es),p


def full(a, B):
    return schedule(a, ((1<<len(a))-1)^mask(B))


def minimum(a,k):
    # Used only on the small cores, or on singleton/empty families.
    return any(full(a,s) is not None for s in combinations(range(len(a)),k))


def families():
    even = [(0,1),(0,4),(1,2),(1,5),(2,3),(3,4),(3,5),(4,5)]
    odd = [(int(s[0])-1,int(s[1])-1) for s in '13 15 16 18 23 24 29 39 45 46 47 56 57'.split()]
    for n,es in [(6,even),(9,odd)]:
        a = rows(n,es)
        assert not minimum(a,0) and not minimum(a,1) and minimum(a,2)
    for m in range(101):
        a,p = subdiv(6,even,(3,4),m)
        slow = [p[i] for i in range(2*m-2,-1,-2)]+[1,4]+[p[i] for i in range(2*m-1,0,-2)]+[5,0]
        assert full(a,[2,p[2*m]]) == [1<<i for i in slow]
        assert len(full(a,[0,3])) == m+2
        a,p = subdiv(9,odd,(1,2),m)
        slow = [0]+[p[i] for i in range(2*m,1,-2)]+[1,2]+[p[i] for i in range(2*m-1,0,-2)]+[3,4,5,6]
        assert full(a,[7,8]) == [1<<i for i in slow]
        n = 2*m+4
        a = rows(n,[(0,1),(1,2),(2,0),(0,3)]+list(zip(range(3,n-1),range(4,n))))
        assert len(full(a,[])) == n-1
        a,p = subdiv(6,[(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3)],(3,4),m)
        assert full(a,[]) is None and len(full(a,[5])) == len(a)-2
        # All singleton initial sets failing for the subdivided saturation cores
        # is certified analytically by the fort bijection, not recomputed here.
    print('all four extremal families, subdivision parameters 0..100: PASS')


if __name__ == '__main__':
    kernels()
    families()
