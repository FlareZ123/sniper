"""Independent exact regression for WOWII 395a/392e port-gadget families.
No external libraries. For t=2 enumerate ALL non-leaf domination subsets;
matching numbers use exact deletion recurrence, not a heuristic solver.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations

E = ((0,2),(0,3),(1,2),(1,3),(4,0),(4,1),(5,2),(5,3),
     (4,6),(6,8),(8,7),(7,5))

def graph(n, edges):
    a = [0]*n
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        assert not (a[u] >> v & 1)
        a[u] |= 1 << v; a[v] |= 1 << u
    return a

def bits(mask):
    while mask:
        b = mask & -mask; yield b.bit_length()-1; mask ^= b

def matching(a, mask):
    @lru_cache(None)
    def rec(m):
        if not m: return 0
        u = min(bits(m), key=lambda v: (a[v] & m).bit_count())
        rest = m ^ (1 << u)
        best = rec(rest)
        for v in bits(a[u] & rest):
            best = max(best, 1 + rec(rest ^ (1 << v)))
        return best
    return rec(mask)

def make(t, hub_leaves, port_leaves):
    assert len(port_leaves) == t and t >= 2
    edges = [(9*i+u, 9*i+v) for i in range(t) for u,v in E]
    h = 9*t
    edges += [(h,9*i+8) for i in range(t)]
    n = h+1
    for v,l in [(h,hub_leaves)] + [(9*i+8,l) for i,l in enumerate(port_leaves)]:
        for _ in range(l): edges.append((v,n)); n += 1
    return graph(n,edges)

def invariants(a):
    n = len(a); full = (1 << n)-1
    reach = 1
    while True:
        nxt = reach
        for i in bits(reach): nxt |= a[i]
        if nxt == reach: break
        reach = nxt
    assert reach == full
    d = [v.bit_count() for v in a]; hist = Counter(d)
    mode = min(hist, key=lambda x: (-hist[x],x))
    amin = sum(1 << i for i,v in enumerate(d) if v == min(d))
    leaves = sum(1 << i for i,v in enumerate(d) if v == 1)
    assert amin == leaves
    b = 0
    for i,v in enumerate(d):
        if v == 2: b |= a[i]
    assert all(not (a[i] & b) for i in bits(b))
    optional = list(bits(full ^ leaves)); count = None
    for k in range(len(optional)+1):
        for s in combinations(optional,k):
            sel = leaves | sum(1 << i for i in s)
            if all((a[i] & sel).bit_count() >= 2 for i in bits(full ^ sel)):
                count = leaves.bit_count()+k; break
        if count is not None: break
    return (n,count,hist[mode],mode,matching(a,full^amin),matching(a,full),matching(a,b),leaves.bit_count())

if __name__ == '__main__':
    a = graph(9,E)
    ok = [s for s in range(512) if all(s >> i & 1 or (a[i]&s).bit_count() >= 2 for i in range(8))]
    assert min(s.bit_count() for s in ok) == 5
    assert 307 in ok and 199 in ok and (a[8]&199).bit_count() == 2
    print('Local masks checked=512, relaxed optimum=5, minimizers=',sum(s.bit_count()==5 for s in ok))
    # n, gamma2, mode multiplicity, modal degree, mu(H), mu(G), mu(B), |A_delta|
    for tag,a,expected in [
        ('A110 original',make(2,14,[0,0]),(33,24,14,1,9,9,0,14)),
        ('395a reduced',make(2,0,[6,6]),(31,22,12,1,9,10,0,12)),
        ('395a unique mode',make(2,0,[6,7]),(32,23,13,1,9,10,0,13)),
        ('392e reduced',make(2,1,[0,0]),(20,11,15,3,9,9,0,1)),
    ]:
        actual = invariants(a)
        print(tag, actual)
        assert actual == expected, (actual,expected)
        if tag.startswith('392e'): assert actual[1] > actual[5]+actual[6]+actual[7]
        else: assert actual[1] > actual[2]+actual[4]+actual[6]
    print('PASS: independent literal graph regressions')
