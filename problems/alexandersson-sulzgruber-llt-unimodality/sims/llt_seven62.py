from itertools import combinations
from collections import Counter

DAG = [(0,2),(0,3),(0,4),(0,5),(0,6),(1,2),(1,3),(1,4),(1,5),(3,6)]
CYCLIC = [(0,2),(0,3),(0,4),(1,2),(4,2),(4,5),(4,6),(5,0),(6,2)]
A4 = [(0,3),(1,6),(3,1),(3,4),(3,5),(3,6),(4,6),(5,0),(5,6),(6,2)]
V = set(range(7))

def partitions(v, sizes):
    if len(sizes) == 1:
        yield (v,)
        return
    for b in combinations(sorted(v), sizes[0]):
        b = set(b)
        for p in partitions(v-b, sizes[1:]):
            yield (b,) + p

def acyclic(es):
    left = V.copy()
    while left:
        s = left - {v for u,v in es if u in left and v in left}
        if not s:
            return False
        left -= s
    return True

def literal(es, sizes):
    assert len(set(es)) == len(es)
    assert all(u != v and (v,u) not in es for u,v in es)
    ps = list(partitions(V,sizes))
    rows = {tuple(tuple(sorted(b)) for b in p): [0]*(len(es)+1) for p in ps}
    for mask in range(1<<len(es)):
        selected = [e for j,e in enumerate(es) if (mask>>j)&1]
        if not acyclic(selected):
            continue
        for p in ps:
            block = {v:i for i,b in enumerate(p) for v in b}
            if any(block[u]>block[v] for u,v in selected):
                continue
            nonroots = {v for u,v in selected if block[u]==block[v]}
            if all(len(b-nonroots)==1 for b in p):
                rows[tuple(tuple(sorted(b)) for b in p)][len(selected)] += 1
    ans = [sum(r[j] for r in rows.values()) for j in range(len(es)+1)]
    nonzero = {p:r for p,r in rows.items() if any(r)}
    print(sizes, len(ps), len(ps)*(1<<len(es)), len(nonzero), ans)
    if len(sizes)==3 and sizes[0]==1:
        profiles = Counter()
        for p in nonzero:
            block = {v:i for i,b in enumerate(p) for v in b}
            ds = sorted(sum(w==v and block[u]==block[v] for u,w in es) for v in V)
            c = sum(block[u]<block[v] for u,v in es)
            profiles[c,tuple(d for d in ds if d)] += 1
        print('DAG profiles:', sorted(profiles.items()))
    else:
        print('nonzero rows:', nonzero)
    return ans

if __name__ == '__main__':
    assert literal(DAG, (1,4,2)) == [0,0,0,0,38,57,39,40,30,12,2]
    assert literal(CYCLIC, (2,1,4)) == [0,0,0,0,13,12,15,9,2,0]
    assert literal(A4, (3,4)) == [0,0,0,0,0,8,5,6,4,1,0]
