from collections import defaultdict, deque
from itertools import combinations


def neighborhoods(n, pairs, mask):
    rows = [0]*n
    for k,(u,v) in enumerate(pairs):
        if (mask >> k) & 1:
            rows[u] |= 1<<v
            rows[v] |= 1<<u
    return rows


def repair(n, pairs, mask, rows):
    groups = defaultdict(list)
    for v,r in enumerate(rows):
        groups[r].append(v)
    flips = []
    leftovers = []
    for group in groups.values():
        if len(group) < 2:
            continue
        if len(group)%2:
            selected = group[:-1]
        else:
            selected = group[:-2]
            leftovers.append(group[-2:])
        flips.extend(zip(selected[::2],selected[1::2]))
    for i in range(0,len(leftovers)-1,2):
        flips.append((leftovers[i][0],leftovers[i+1][0]))
    if len(leftovers)%2:
        flips.append(tuple(leftovers[-1]))
    lookup = {e:k for k,e in enumerate(pairs)}
    out = mask
    for u,v in flips:
        out ^= 1 << lookup[tuple(sorted((u,v)))]
    assert len({v for e in flips for v in e}) == 2*len(flips)
    return out,len(flips)

for n in range(1,7):
    pairs = list(combinations(range(n),2))
    size = 1<<len(pairs)
    allrows = [neighborhoods(n,pairs,m) for m in range(size)]
    dist = [-1]*size
    queue = deque()
    for m,rows in enumerate(allrows):
        if len(set(rows)) == n:
            dist[m]=0; queue.append(m)
    while queue:
        m=queue.popleft()
        for b in range(len(pairs)):
            x=m^(1<<b)
            if dist[x]<0:
                dist[x]=dist[m]+1; queue.append(x)
    for m,rows in enumerate(allrows):
        expected=(n-len(set(rows))+1)//2
        out,k=repair(n,pairs,m,rows)
        assert len(set(allrows[out]))==n,(n,m,out,rows,allrows[out])
        assert expected==k==dist[m],(n,m,k,dist[m])
    print(f'n={n}: {size} labeled graphs, exact distance and matching repair verified',flush=True)
