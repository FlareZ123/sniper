"""Exact Q3.10 counterexample certificate; Python 3 standard library only."""
from itertools import product, combinations_with_replacement
from collections import Counter
from functools import lru_cache

N = 12
E = []
for r in range(4):
    for j in range(3):
        for k in range(j+1, 3):
            if (3*r+j, 3*r+k) != (0,1):
                E.append((3*r+j, 3*r+k))
for r in range(3):
    for j in range(3):
        E.append((3*r+j, 3*(r+1)+j))
for j in range(3):
    E.append((9+j, 2-j))
assert len(E) == 23 and len(set(E)) == 23
inds = [m for m in range(1<<N)
        if all(not (m>>a&1 and m>>b&1) for a,b in E)]
pw = [5**i for i in range(N)]
code = lambda m: sum(pw[i] for i in range(N) if m>>i&1)
weight = lambda m: int(m&3 == 3)
pairs = {}
for a,b in combinations_with_replacement(inds,2):
    k = code(a)+code(b)
    w = weight(a)+weight(b)
    if k not in pairs or w < pairs[k][0]:
        pairs[k] = (w,a,b)
P = [(k,w,a,b,tuple(k//p%5 for p in pw))
     for k,(w,a,b) in pairs.items()]
assert (len(inds),len(pairs)) == (131,4898)

@lru_cache(None)
def mincost(d):
    k = sum(a*b for a,b in zip(d,pw))
    best,cert = 5,None
    for p,w,a,b,vec in P:
        if w >= best or any(x>y for x,y in zip(vec,d)):
            continue
        q = pairs.get(k-p)
        if q is not None and w+q[0] < best:
            best,cert = w+q[0],(a,b,q[1],q[2])
        if best == 0:
            break
    return best,cert

def lowers(d):
    return [d[:i]+(d[i]-1,)+d[i+1:] for i in range(N)]

def check(d, cert, maxcost):
    assert len(cert)==4 and all(m in inds for m in cert)
    assert tuple(sum(m>>i&1 for m in cert) for i in range(N))==d
    assert sum(map(weight,cert))<=maxcost

T = [d for d in product(range(1,5),repeat=3) if sum(d)<=4]
B = [d for d in product(range(1,5),repeat=3)
     if d[0]+d[2]<=4 and d[1]+d[2]<=4]
assert (len(B),len(T))==(14,4)
cnt, joint = Counter(), Counter()
witnesses = []
for rows in product(B,T,T,T):
    d = sum(rows,())
    k,cert = mincost(d)
    cnt[k] += 1
    if k<=4:
        check(d,cert,k)
    if k==0:
        continue
    cs = [mincost(x)[0] for x in lowers(d)]
    mm = max(cs)
    joint[k,mm] += 1
    assert not (k==5 and mm<=4), ("I endpoint",d)
    assert mm!=0, ("J endpoint",d)
    if k<=4 and mm<k:
        witnesses.append((d,k,cs))
assert cnt == Counter({0:248,1:225,2:29,5:394})
assert joint == Counter({(1,1):225,(2,2):28,(2,1):1,(5,5):394})
d = (2,2,1,1,1,2,1,2,1,2,1,1)
assert witnesses == [(d,2,[0,0,0]+[1]*9)]
check(d,(675,675,1288,2132),2)
certs = [(650,673,1300,2146),(674,785,1121,2188),
         (650,673,1297,2146),(641,675,1300,2146),
         (641,675,1292,2146),(650,1281,675,2132),
         (529,675,1292,2210),(529,675,1292,2146),
         (545,675,1108,2186),(81,675,1292,2210),
         (98,675,785,2188),(81,674,675,1292)]
for dd,cert in zip(lowers(d),certs):
    check(dd,cert,1)
print("independent sets",len(inds),"pair profiles",len(pairs))
print("endpoint cases",sum(cnt.values()),"costs",dict(sorted(cnt.items())))
print("joint counts",dict(sorted(joint.items())))
print("unique L demand",d,"costs",witnesses[0][2])
print("PASS: both endpoints absent, L maximal witness at z exponent 1")
