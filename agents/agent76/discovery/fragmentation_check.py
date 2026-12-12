from itertools import combinations, permutations, product
from functools import lru_cache

def fragmented(vertices, weights, r, strict=False):
    vertices = tuple(vertices)
    if len(vertices) <= r:
        return True
    edges = list(combinations(vertices, r))
    for v in vertices:
        inc = max(weights[e] for e in edges if v in e)
        other = min(weights[e] for e in edges if v not in e)
        if (inc < other if strict else inc <= other):
            if fragmented(tuple(u for u in vertices if u != v), weights, r, strict):
                return True
    return False

def sharp(r):
    vertices = tuple(range(2*r))
    all_edges = list(combinations(vertices, r))
    I = tuple(range(r))
    F = tuple(range(r, 2*r))
    order = [0, r] + [v for v in vertices if v not in (0, r)]
    pos = {v:i for i,v in enumerate(order)}
    nonincident = [e for e in all_edges if 0 not in e]
    nonincident.sort(key=lambda e:(min(pos[v] for v in e), e != F, e))
    assert nonincident[0] == F
    ranked = [e for e in all_edges if 0 in e and e != I] + [F, I] + nonincident[1:]
    weights = {e:i for i,e in enumerate(ranked)}
    assert len(weights) == len(all_edges)
    assert not fragmented(vertices, weights, r, strict=True)
    for v in vertices:
        assert fragmented(tuple(u for u in vertices if u != v), weights, r, strict=True)
    return len(all_edges)

def check_local(n, q):
    V = tuple(range(n))
    E = tuple(combinations(V, 2))
    Q = tuple(combinations(V,4))
    ix = {e:i for i,e in enumerate(E)}
    ind = [tuple(ix[e] for e in combinations(q,2)) for q in Q]
    QE = tuple(combinations(range(4),2))
    @lru_cache(None)
    def small(a):
        return fragmented(range(4), dict(zip(QE,a)), 2)
    counts = [0,0]
    for a in product(range(q), repeat=len(E)):
        local = all(small(tuple(a[j] for j in js)) for js in ind)
        global_ = fragmented(V, dict(zip(E,a)), 2)
        assert local == global_, (V,a,local,global_)
        counts[local] += 1
    return counts

if __name__ == '__main__':
    V=tuple(range(4)); E=tuple(combinations(V,2))
    count=sum(fragmented(V,dict(zip(E,p)),2,True) for p in permutations(range(6)))
    assert count==144
    print('strict K4 permutations: 144 fragmented / 720', flush=True)
    for n,q in [(5,3),(6,2)]:
        print('weak n=%d q=%d: [unfragmented,fragmented] = %s' % (n,q,check_local(n,q)),flush=True)
    for r in range(2,7):
        print('sharp uniform obstruction r=%d, vertices=%d, edges=%d' % (r,2*r,sharp(r)),flush=True)
