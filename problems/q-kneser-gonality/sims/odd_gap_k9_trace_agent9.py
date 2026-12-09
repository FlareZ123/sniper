"""Exact necessary trace-weight census for binary rank nine, s=3.
No subspace enumeration or floating-point arithmetic is used."""
from itertools import product
from collections import defaultdict, Counter

EPS = {0:0, 8:1, 12:2, 14:3, 15:4}
ARCS = [(i,j) for i in range(3) for j in range(3) if i!=j]
PAIRS = [(0,1),(0,2),(1,2)]
res = defaultdict(list)
for delta in range(4):
    budget = 15*(3-delta)
    K16 = 512-30*(3+delta)
    for w in product(EPS, repeat=6):
        a = dict(zip(ARCS,w))
        row = [sum(a[i,j] for j in range(3) if i!=j) for i in range(3)]
        col = [sum(a[j,i] for j in range(3) if i!=j) for i in range(3)]
        if max(row+col)>budget:
            continue
        inside = sum((1<<max(0,3-sum(EPS[a[i,j]] for i in range(3) if i!=j)))-1 for j in range(3))
        up = [(budget-x)//4 for x in row]
        for n in range((K16+15)//16,37):
            caps = {(i,j):(16*n-K16+a[i,j]+a[j,i]-row[i]-row[j])//4 for i,j in PAIRS}
            if min(caps.values())<0:
                continue
            loss = min(sum(up),sum(caps.values())//2,*[c+up[3-i-j] for (i,j),c in caps.items()])
            trace = 3*(n-3)+inside-loss
            if trace<=63:
                res[delta,n].append((w,trace,inside,loss))
assert {k:len(v) for k,v in res.items()} == {(0,31):28,(1,27):16,(1,28):2,(2,24):16}
for (delta,n),items in sorted(res.items()):
    print(delta,n,len(items),Counter(x[1] for x in items))
    for w,tr,inside,loss in items:
        a = dict(zip(ARCS,w))
        nz = [(i,j) for (i,j),v in a.items() if v]
        assert tr==63
        assert len(nz)==3 and all(a[x]>=12 for x in nz)
        assert all(sum(i==r for i,j in nz)==1 and sum(j==r for i,j in nz)==1 for r in range(3))
    print("patterns",Counter(tuple(sorted(v for v in x[0] if v)) for x in items))
