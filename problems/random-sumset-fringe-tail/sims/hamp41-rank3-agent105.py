"""Exhaustive exact rank <=3 difference-equality deficit classification.

No original-coordinate cutoff: use a basis of sparse relation rows, at
most 4h labels, and introduce new labels consecutively without loss.
All row and quotient operations are exact integers.
"""
from collections import Counter
from itertools import combinations
from math import gcd

def primitive(v):
    g=0
    for x in v: g=gcd(g,x)
    if not g: return v
    if next(x for x in v if x)!=abs(next(x for x in v if x)): g=-g
    return tuple(x//g for x in v)

def extensions(n0):
    n=n0+4
    def trim(v):
        last=max(i for i,x in enumerate(v) if x)
        if any(v[i]==0 for i in range(n0,last+1)): return None
        return tuple(v[:max(n0,last+1)])
    for I in combinations(range(n),3):
        for center in I:
            v=[0]*n
            for i in I: v[i]=1
            v[center]=-2
            q=trim(v)
            if q is not None: yield q
    for I in combinations(range(n),4):
        for j in I[1:]:
            v=[0]*n
            for i in I: v[i]=1 if i in (I[0],j) else -1
            q=trim(v)
            if q is not None: yield q

def deficit(rows):
    n=max(map(len,rows))
    R=[tuple(v)+(0,)*(n-len(v)) for v in rows]
    piv=[]
    h=0
    for j in range(n):
        i=next((i for i in range(h,len(R)) if R[i][j]),None)
        if i is None: continue
        R[i],R[h]=R[h],R[i]
        R[h]=primitive(R[h])
        p=R[h][j]
        for i in range(h+1,len(R)):
            q=R[i][j]
            if q:
                R[i]=primitive(tuple(p*x-q*y for x,y in zip(R[i],R[h])))
        piv.append(j)
        h+=1
        if h==len(rows): break
    if h!=len(rows): return None
    # Common scaling (product of pivot entries), never normalize individual
    # quotient vectors by their gcd, since length must be preserved.
    points=[]
    for i in range(n):
        v=tuple(int(j==i) for j in range(n))
        for row,j in zip(R,piv):
            p,q=row[j],v[j]
            v=tuple(p*x-q*y for x,y in zip(v,row))
        assert all(v[j]==0 for j in piv)
        points.append(v)
    classes=set()
    for x,y in combinations(points,2):
        v=tuple(a-b for a,b in zip(x,y))
        a=next((a for a in v if a),0)
        if not a: return None
        classes.add(v if a>0 else tuple(-a for a in v))
    return n*(n-1)//2-len(classes)

counts=[Counter() for _ in range(3)]
tested=[0,0,0]
def go(rows):
    h=len(rows)
    tested[h-1]+=1
    delta=deficit(rows)
    if delta is None: return
    counts[h-1][delta]+=1
    if h<3:
        for v in extensions(max(map(len,rows))):
            go(rows+[v])

for a in [(1,-2,1),(1,1,-1,-1)]:
    go([a])
assert tested==[2,141,32592],tested
assert counts==[
    Counter({1:1,2:1}),
    Counter({2:15,3:51,4:47,5:8,6:2}),
    Counter({3:584,4:3663,5:8300,6:8353,7:4062,8:1970,9:682,12:18})
],counts
print("PASS: exact relation-basis extensions",tested)
print("PASS: deficit histograms",*[dict(sorted(c.items())) for c in counts])
# Check the affine-independent-base growth comparison at its first r.
r=37
T=lambda r:r*(r-1)//2
assert T(r-3)+4*(r-3)-30>T(r)
assert T(r-1)+1<T(r)-11<T(r)-10<T(r)+1
assert (2*(T(r)-11)+1,2*(T(r)-10)+1)==(1311,1313)
print("PASS: first two unpredicted positions 1311 and 1313")
