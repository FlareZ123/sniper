from itertools import combinations

def points(rows):
    z=[0]
    for r in rows:z += [v^r for v in z]
    assert len(set(z))==16
    return sum(1<<v for v in z[1:])

rows=[(1,2,4,8),(16,32,64,128),(17,34,68,136)]
rows += [tuple(int(x,16) for x in l.split()) for l in '''d1 82 34 18
71 62 f4 28
31 12 e4 98
41 e2 24 b8
51 c2 44 78
11 a2 84 c8
a1 42 54 38
c1 32 64 d8
21 f2 94 58
f1 72 a4 48
81 b2 c4 68
61 52 44 e8'''.splitlines()]
centers=list(map(points,rows))
assert len(set(centers))==15
count=unhit=0
for piv in combinations(range(8),4):
    free=[(i,j) for i in range(4) for j in range(piv[i]+1,8) if j not in piv]
    for m in range(1<<len(free)):
        a=[1<<i for i in piv]
        for b,(i,j) in enumerate(free):
            if m>>b&1:a[i]|=1<<j
        P=points(a)
        count+=1
        if all(P&C for C in centers):unhit+=1
assert count==200787 and unhit==0
print(f'centers={len(centers)}; RREF spaces={count}; common transversals={unhit}')
