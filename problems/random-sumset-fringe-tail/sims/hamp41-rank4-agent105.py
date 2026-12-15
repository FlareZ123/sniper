"""Exact exhaustive rank-four difference-deficit certificate.
Integer quotient arithmetic, no point-coordinate search or floating point.
"""
from collections import Counter
from itertools import combinations, permutations, product
from math import gcd
from functools import lru_cache

def primitive(v):
    g=0
    for x in v: g=gcd(g,x)
    if not g:return v
    if next(x for x in v if x)<0:g=-g
    return tuple(x//g for x in v)

@lru_cache(None)
def extensions(n0):
    out=[]
    for n in range(n0,n0+5):
        new=set(range(n0,n))
        for I in combinations(range(n),3):
            if new.issubset(I):
                for c in I:
                    r=[0]*n
                    for i in I:r[i]=-2 if i==c else 1
                    out.append(primitive(r))
            for l in range(I[-1]+1,n):
                J=I+(l,)
                if not new.issubset(J):continue
                for c in J[1:]:
                    r=[0]*n
                    for i in J:r[i]=1 if i in (J[0],c) else -1
                    out.append(tuple(r))
    return out

def deficit(rows):
    n=max(map(len,rows))
    B=[tuple(r)+(0,)*(n-len(r)) for r in rows]
    piv=[]
    for i in range(len(B)):
        j=next((j for j,x in enumerate(B[i]) if x),None)
        if j is None:return None
        piv.append(j)
        for k in range(i+1,len(B)):
            q=B[k][j]
            if q:B[k]=primitive(tuple(B[i][j]*x-q*y for x,y in zip(B[k],B[i])))
    Q=[]
    for i in range(n):
        v=tuple(int(i==j) for j in range(n))
        for r,j in zip(B,piv):
            d,c=r[j],v[j]
            v=tuple(d*x-c*y for x,y in zip(v,r))
        assert all(v[j]==0 for j in piv)
        Q.append(v)
    C=set()
    for x,y in combinations(Q,2):
        v=tuple(a-b for a,b in zip(x,y))
        f=next((a for a in v if a),0)
        if not f:return None
        C.add(v if f>0 else tuple(-a for a in v))
    return n*(n-1)//2-len(C)

def key(rows):
    n=max(map(len,rows))
    A=[tuple(r)+(0,)*(n-len(r)) for r in rows]
    return min(tuple(sorted(tuple(s*A[k][i] for k,s in zip(p,signs))
                            for i in range(n)))
               for p in permutations(range(3))
               for signs in product((-1,1),repeat=3))

H=[Counter() for _ in range(4)]
tested=[0]*4
reps={}
def visit(rows):
    h=len(rows)
    tested[h-1]+=1
    d=deficit(rows)
    if d is None:return
    H[h-1][d]+=1
    if h==3:
        reps.setdefault(key(rows),rows)
    else:
        for r in extensions(max(map(len,rows))):visit(rows+[r])

for a in [(1,-2,1),(1,1,-1,-1)]:visit([a])
assert tested[:3]==[2,141,32592],tested
assert H[:3]==[
    Counter({1:1,2:1}),
    Counter({2:15,3:51,4:47,5:8,6:2}),
    Counter({3:584,4:3663,5:8300,6:8353,7:4062,8:1970,9:682,12:18})],H
assert len(reps)==473
assert Counter(max(map(len,a)) for a in reps.values())==Counter({5:44,6:139,7:154,8:90,9:33,10:10,11:2,12:1})
print("PASS: rank-three census and 473 basis symmetry keys",flush=True)
for a in reps.values():
    for r in extensions(max(map(len,a))):
        tested[3]+=1
        d=deficit(a+[r])
        if d is not None:H[3][d]+=1
assert tested[3]==256350,tested
assert H[3]==Counter({4:1765,5:10383,6:27901,7:44518,8:45161,9:33874,10:23191,11:15490,12:5776,13:2541,14:1157,15:585,16:42,20:14}),H[3]
assert sum(H[3].values())==212398
print("PASS: rank-four histogram",dict(sorted(H[3].items())),flush=True)
T=lambda r:r*(r-1)//2
r=14
assert T(r+1)-20>T(r)-9
assert T(r-1)<T(r)-12
assert T(r)-12==T(13)+1==79
assert (2*(T(r)-12)+1,2*(T(r)-11)+1,2*(T(r)-10)+1)==(159,161,163)
print("PASS: predicted divot 159 fails; extra-divot pair 161/163",flush=True)
