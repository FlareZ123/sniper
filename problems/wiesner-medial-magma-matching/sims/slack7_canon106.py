import sys
from itertools import permutations, product
from collections import defaultdict, Counter
seen = set()
counts = Counter()
for line in sys.stdin:
    v = list(map(int, line.split()))
    assert len(v) == 100
    pat = v[0]
    H, K, ph, pk, dh, dk, shared = [v[1+7*i:8+7*i] for i in range(7)]
    cs, g = v[50], v[51:]
    assert pat in (24,25)
    assert H in ([6,0,1,3,3,3,3],[6,0,2,2,3,3,3])
    assert K == [0]*7 and ph == [0,0,2,3,4,5,6] and dh == [1,0,0,0,0,0,0] and cs == 7
    groups = defaultdict(list)
    for i in range(1,7): groups[H[i]].append(i)
    def candidates():
        for blocks in product(*(permutations(x) for x in groups.values())):
            p = list(range(7))
            for xs,ys in zip(groups.values(),blocks):
                for i,j in zip(xs,ys): p[i]=j
            yield tuple(g[p[i]*7+p[j]] for i in range(7) for j in range(7))
    canonical = min(candidates())
    key = tuple(H) + canonical
    if key not in seen:
        seen.add(key)
        counts[tuple(H)] += 1
        print(*key)
print('canonical:',len(seen),dict(counts),file=sys.stderr)
