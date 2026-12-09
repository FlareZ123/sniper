"""Exact diagnostics for the corona classification, no third-party packages."""
from fractions import Fraction as F
from itertools import combinations, permutations
from functools import lru_cache


def graphs(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        adj = [0] * n
        for k, (u, v) in enumerate(pairs):
            if mask >> k & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        yield tuple(adj)


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def independent(adj, s):
    return all(not (adj[i] & s) for i in bits(s))


def full_clock_law(adj, a, b):
    """Original 2n-vertex first-choice recursion; no corona formula used."""
    n = len(adj)
    edges = [adj[i] | (1 << (i+n)) for i in range(n)] + [1 << i for i in range(n)]
    rates = tuple(map(F, a+b))
    @lru_cache(None)
    def rec(mask):
        if not mask:
            return {0: F(1)}
        total = sum(rates[i] for i in bits(mask))
        result = {}
        for i in bits(mask):
            for s, w in rec(mask & ~((1 << i) | edges[i])).items():
                s |= 1 << i
                result[s] = result.get(s, F(0)) + rates[i] / total * w
        return result
    out = rec((1 << (2*n))-1)
    law = {}
    for mask, w in out.items():
        s = mask & ((1 << n)-1)
        assert mask >> n == ((1 << n)-1) ^ s
        law[s] = w
    return law


def paired_law(adj, a, b):
    """Different recursion: scan the independent pair-minimum clocks."""
    n = len(adj)
    r = tuple(F(x+y) for x, y in zip(a,b))
    p = tuple(F(x, x+y) for x,y in zip(a,b))
    @lru_cache(None)
    def rec(mask, s):
        if not mask:
            return {s: F(1)}
        total = sum(r[i] for i in bits(mask))
        result = {}
        for i in bits(mask):
            remaining = mask ^ (1 << i)
            if adj[i] & s:
                cases = [(s,F(1))]
            else:
                cases = [(s,1-p[i]),(s | (1 << i),p[i])]
            for ss,c in cases:
                for t,w in rec(remaining,ss).items():
                    result[t] = result.get(t,F(0)) + r[i]/total*c*w
        return result
    return rec((1 << n)-1,0)


def good_order(adj):
    for order in permutations(range(len(adj))):
        seen = 0
        for v in order:
            earlier = seen & adj[v]
            if any((earlier ^ (1 << u)) & ~adj[u] for u in bits(earlier)):
                break
            seen |= 1 << v
        else:
            return order
    return None


def has_induced_cycle(adj):
    n = len(adj)
    for s in range(1 << n):
        if s.bit_count() < 4 or any((adj[v]&s).bit_count()!=2 for v in bits(s)):
            continue
        reached = s & -s
        while True:
            grown = reached
            for v in bits(reached):
                grown |= adj[v]&s
            if grown == reached:
                break
            reached = grown
        if reached == s:
            return True
    return False


def ordered_law(adj, order, z):
    """Independent Bernoulli fixed-order law, with backwards-design odds."""
    n = len(adj)
    q = [F(0)]*n
    for k in range(n-1,-1,-1):
        i = order[k]
        w = z[i]
        for j in order[k+1:]:
            if adj[i] >> j & 1:
                w *= q[j]
        q[i] = 1/(1+w)
    law = {0:F(1)}
    for i in order:
        result = {}
        for s,w in law.items():
            if adj[i]&s:
                result[s] = result.get(s,F(0))+w
            else:
                result[s] = result.get(s,F(0))+w*q[i]
                t=s|(1<<i)
                result[t] = result.get(t,F(0))+w*(1-q[i])
        law=result
    return law


def run():
    laws=minor_checks=order_checks=chordal=nonchordal=0
    for n in range(1,6):
        for adj in graphs(n):
            order = good_order(adj)
            assert (order is not None) == (not has_induced_cycle(adj))
            if order is not None:
                chordal+=1
                for z in [(F(1),)*n, tuple(F(i+1,i+2) for i in range(n))]:
                    law=ordered_law(adj,order,z)
                    weights={s: F(1) for s in range(1<<n) if independent(adj,s)}
                    for s in weights:
                        for i in bits(s): weights[s]*=z[i]
                    Z=sum(weights.values())
                    assert law == {s:w/Z for s,w in weights.items()}
                    order_checks+=1
            else:
                nonchordal+=1
            if n<=4:
                for a,b in [((1,)*n,(1,)*n), (tuple(range(1,n+1)),tuple(range(n+2,2,-1)))]:
                    law=full_clock_law(adj,a,b)
                    assert law==paired_law(adj,a,b)
                    assert sum(law.values())==1
                    assert set(law)=={s for s in range(1<<n) if independent(adj,s)}
                    for u,v in combinations(range(n),2):
                        if adj[u] >> v & 1: continue
                        D=law[1<<u]*law[1<<v]-law[0]*law[(1<<u)|(1<<v)]
                        common=adj[u]&adj[v]
                        assert (D>0 if common else D==0)
                        r=[x+y for x,y in zip(a,b)]
                        for w in bits(common):
                            # Product lower bound using max(X,Y) <= X+Y.
                            lower=law[0]**2 * F(a[u],b[u])*F(a[v],b[v])*F(a[w],b[w]) * F(r[u],r[u]+r[w])*F(r[v],r[v]+r[w])
                            assert D>=lower
                        minor_checks+=1
                    laws+=1
    print(f'PASS graphs={chordal+nonchordal}; chordal={chordal}; nonchordal={nonchordal}; weighted ordered laws={order_checks}; full vs paired laws={laws}; minor checks={minor_checks}')

if __name__=='__main__': run()
