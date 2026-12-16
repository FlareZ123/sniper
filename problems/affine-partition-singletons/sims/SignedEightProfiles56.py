#!/usr/bin/env python3
"""Check the structural residual claims from SignedLarge56.cpp -DBAD=8.
Usage: python SignedEightProfiles56.py signedlarge8.out
Only standard-library exact F17 arithmetic is used.
"""
from collections import Counter, defaultdict
from itertools import permutations
from pathlib import Path
import sys

P = 17

def ev(a, x):
    z = 0
    for u in reversed(a):
        z = (z*x+u) % P
    return z

def interp(xs, ys):
    result = [0]*len(xs)
    for x, y in zip(xs, ys):
        q = [1]
        for z in xs:
            if z == x:
                continue
            nq = [0]*(len(q)+1)
            for i, t in enumerate(q):
                nq[i] = (nq[i]-z*t) % P
                nq[i+1] = (nq[i+1]+t) % P
            q = nq
        factor = y*pow(ev(q, x), -1, P) % P
        for i, t in enumerate(q):
            result[i] = (result[i]+factor*t) % P
    return result

def degree(a):
    return max((i for i, x in enumerate(a) if x), default=-1)

rows = defaultdict(list)
for line in Path(sys.argv[1]).read_text().splitlines():
    t = line.split()
    assert t[0] == 'SURVIVOR' and t[5] == 'N1'
    c, a, mask, h = (int(x.split('=')[1]) for x in t[1:5])
    i = t.index('N2')
    Y = tuple(x for x in range(P) if mask >> x & 1)
    assert len(Y) == a
    rows[c, a].append((Y, h, list(map(int, t[6:i])), list(map(int, t[i+1:]))))
assert {k: len(v) for k,v in rows.items()} == {(0,1):17,(0,4):272,(1,4):12,(2,3):3,(2,4):36}
# Parallel cases: every survivor has full trace degree eight, unique normalized
# representative per mask. The singleton mask can be translated to {0}.
for a in (1,4):
    assert all(h == 0 and degree(n1) == 8 for Y,h,n1,n2 in rows[0,a])
    assert len({Y for Y,h,n1,n2 in rows[0,a]}) == len(rows[0,a])
assert {Y for Y,h,n1,n2 in rows[0,1]} == {(x,) for x in range(P)}
r = next(row for row in rows[0,1] if row[0] == (0,))
assert r[2] == [0]*8+[1] and r[3] == [1]
Y0 = (0,1,3,11)
orbit = {tuple(sorted((a*y+b)%P for y in Y0)) for a in range(1,P) for b in range(P)}
assert len(orbit) == 272 and orbit == {Y for Y,h,n1,n2 in rows[0,4]}
# Nonparallel cases: c1 multiplicities; c2 recover ALL possible repeated-root
# assignments from the discrepancy identity at clean sites, rather than
# trusting the unlogged distribution of h between the two roots.
assert {Y for Y,h,n1,n2 in rows[1,4]} == {(1,4,13,16),(2,8,9,15),(3,5,12,14),(6,7,10,11)}
assert {h for Y,h,n1,n2 in rows[1,4]} == {2,4}
triple = {2,9,16}
assert {Y for Y,h,n1,n2 in rows[2,3]} == {tuple(sorted(triple))}
assert {Y for Y,h,n1,n2 in rows[2,4]} == {tuple(sorted(triple|{x})) for x in range(2,P) if x not in triple}
hpairs = Counter()
for a in (3,4):
    for Y,h,n1,n2 in rows[2,a]:
        candidates=[]
        for h0 in range(h+1):
            h1=h-h0
            if all((ev(n1,x)**2-pow(x,h0,P)*pow(x-1,h1,P)*ev(n2,x))%P == 0 for x in range(2,P) if x not in Y):
                candidates.append((h0,h1))
        assert len(candidates)==1 and candidates[0] in {(1,2),(2,1),(2,2)}
        hpairs[candidates[0]]+=1
assert hpairs == {(1,2):13,(2,1):13,(2,2):13}
# Projectivized ordered difference shapes for four distinct good crossings.
def norm(v):
    a=next(x for x in v if x)
    return tuple(x*pow(a,-1,P)%P for x in v)
S={norm([(t[i]-t[0])%P for i in range(1,4)]) for t in permutations(Y0)}
assert len(S)==24
normals=[(1,a,b) for a in range(P) for b in range(P)]+[(0,1,a) for a in range(P)]+[(0,0,1)]
linecounts=Counter(sum(sum(x*y for x,y in zip(s,n))%P==0 for s in S) for n in normals)
assert linecounts=={0:79,1:72,2:132,4:24}
# Canonical four-exception row: reconstruct positive pairs and negative heights.
Y,h,n1,n2=next(row for row in rows[0,4] if row[0]==Y0)
X=[x for x in range(P) if x not in Y]
n3=interp(X,[pow(ev(n1,x),3,P) for x in X])
mu={x:[(ev(n1,x),1)] for x in X}
for x in Y:
    t,u,v=ev(n1,x),ev(n2,x),ev(n3,x)
    delta=(t*t-u)%P
    assert delta
    H=(2*pow(3,-1,P)*(t**3-v)*pow(delta,-1,P)-t)%P
    assert H==(8+7*x)%P
    s=(t+H)%P
    prod=(t*H+9*delta)%P
    roots=[z for z in range(P) if z*(s-z)%P==prod]
    assert len(roots)==2 and H not in roots
    mu[x]=[(roots[0],1),(roots[1],1),(H,-1)]
# Shear all negative heights to zero. Leading coefficient of M_j is 2j-1
# in degree 7+j (in particular 1,3,5 for j=1,2,3).
for x in range(P):
    mu[x]=[((z-8-7*x)%P,w) for z,w in mu[x]]
for j in range(1,9):
    pol=interp(range(P),[sum(w*pow(z,j,P) for z,w in mu[x])%P for x in range(P)])
    assert degree(pol)==7+j and pol[7+j]==2*j-1
assert sum(w==1 for terms in mu.values() for z,w in terms)==21
assert all(len({z for z,w in mu[x] if w==1})==2 and all(z!=0 for z,w in mu[x] if w==1) for x in Y)
# At a concurrent good centre, four equal negative heights would force a
# five-multiset having signed moment 0 for odd j and 1 for even j. Newton's
# degree-five recurrence at order six already contradicts every height H.
errors=[]
for H in range(P):
    sums=[0]+[(4*pow(H,j,P)+(j%2==0))%P for j in range(1,7)]
    e=[1]
    for k in range(1,6):
        e.append(sum((-1)**(j-1)*e[k-j]*sums[j] for j in range(1,k+1))*pow(k,-1,P)%P)
    errors.append(sum((-1)**i*e[i]*sums[6-i] for i in range(6))%P)
assert all(errors)
print('PASS: 340 survivors; repeated roots',dict(hpairs),'shape line intersections',dict(linecounts),'order-six residuals',errors)
