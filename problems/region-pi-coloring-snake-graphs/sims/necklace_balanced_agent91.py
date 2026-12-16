"""Deterministic two-load packing and literal necklace coloring checks."""
from math import isqrt
from random import Random

def assign(a, b, q):
    n = len(a)
    order = sorted(range(n), key=lambda i: (-a[i], i))
    order += [-1] * (-n % q)
    aa, bb, c = [0]*q, [0]*q, [-1]*n
    for j in range(0, len(order), q):
        batch = sorted(order[j:j+q], key=lambda i: (-(b[i] if i >= 0 else 0), i))
        bins = sorted(range(q), key=lambda u: (bb[u], u))
        for i, u in zip(batch, bins):
            if i >= 0:
                aa[u] += a[i]
                bb[u] += b[i]
                c[i] = u
    return c, aa, bb

def color(a, b):
    n = len(a)
    assert n >= 3 and n == len(b) and min(a+b) >= 1
    p = max(a+b)
    m = max(sum(a), sum(b))
    q = max(1, isqrt(2*m))
    q += (q % 2 == 0)
    while q*(q-1-2*p) < 2*m:
        q += 2
    c, aa, bb = assign(a,b,q)
    assert max(aa)-min(aa) <= p and max(bb)-min(bb) <= p
    assert max(aa+bb) <= (q-1)//2
    next_a, next_b = [0]*q, [0]*q
    O, I = ('O',), ('I',)
    adj = {O:set(),I:set()}
    col = {O:q,I:q+1}
    for i, u in enumerate(c):
        w = ('w',i)
        adj[w] = set()
        col[w] = u
        for tag, hub, size, offset in [('a',O,a[i],next_a),('b',I,b[i],next_b)]:
            for j in range(size):
                v = (tag,i,j)
                adj[v] = {w,hub}
                adj[w].add(v)
                adj[hub].add(v)
                col[v] = (u+offset[u]+j+1)%q
            offset[u] += size
    for i in range(3):
        col['a',i,0] = q+2+i
        col['b',i,0] = q+5+i
    assert len(set(col.values())) <= q+8
    sig = set()
    for v, neighbors in adj.items():
        assert all(col[v] != col[w] for w in neighbors)
        s = frozenset(col[w] for w in neighbors|{v})
        assert s not in sig, (v,s)
        sig.add(s)
    return q+8

def main():
    rng = Random(9103)
    for _ in range(1000):
        n,p = rng.randint(3,90),rng.randint(1,40)
        a = [rng.randint(1,p) for _ in range(n)]
        b = [rng.randint(1,p) for _ in range(n)]
        for q in (1,2,3,rng.randint(1,n+10)):
            _,aa,bb=assign(a,b,q)
            assert max(aa)-min(aa) <= p
            assert max(bb)-min(bb) <= p
        color(a,b)
    for a,b in [([1]*10000,[2]*10000),([1,1000,1],[1000,1,1000]),([1]*3,[1]*3)]:
        print(len(a),max(a+b),color(a,b))
    print('1000 random literal colorings and 4000 balancing instances passed; 3 stress instances passed.')

if __name__ == '__main__':
    main()
