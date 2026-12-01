#!/usr/bin/env python3
"""Exact two-profile infeasibility certificate; no numerical dependencies."""
from itertools import product
from collections import Counter
from fractions import Fraction

P = [(2, "42442", "22224", "13313"),
     (1, "2222242", "2244444", "1131313")]
states = list(product(range(2), range(3)))
interfaces = list(product(range(2), repeat=2))

def relation(L, b, s, c, t):
    return any(w[0] == s and w[-1] == t
               and not any(x == y == 1 for x, y in zip(w, w[1:]))
               and (L-sum(w)) % 2 == (b ^ c)
               for w in product(range(2), repeat=L))

R = {(l,b,s,c,t): relation(l,b,s,c,t)
     for l in range(1,5) for b,s,c,t in product(range(2),repeat=4)}

def comp(L,u,i,v,j):
    return R[L,u[0],int(u[1]==i),v[0],int(v[1]==j)]

def D(L,p,e):
    return frozenset(u for u in states if R[L,u[0],int(u[1]==p),*e])

def minimal(ds):
    ds = set(ds)
    return [d for d in ds if not any(z < d for z in ds)]

def dom(L,p):
    return [D(L,p,e) for e in interfaces]

def path_ok(w,ds):
    reach = ds[0]
    for i,L in enumerate(w):
        reach = {v for v in ds[i+1] if any(comp(L,u,2,v,1) for u in reach)}
    return bool(reach)

def cycle_ok(w,ds):
    for first in ds[0]:
        reach={first}
        for i,L in enumerate(w[:-1]):
            reach={v for v in ds[i+1] if any(comp(L,u,2,v,1) for u in reach)}
        if any(comp(w[-1],u,2,first,1) for u in reach):
            return True
    return False

def proper_path_bad(w,a,i,k):
    n=len(w)
    if k==1:
        return any(not (u & v & z) for u,v,z in product(
            dom(a[i],0),dom(w[(i-1)%n],1),dom(w[i],2)))
    j=(i+k-1)%n
    ds=[minimal([u&v for u,v in product(dom(a[i],0),dom(w[(i-1)%n],1))])]
    ds += [minimal(dom(a[(i+l)%n],0)) for l in range(1,k-1)]
    ds += [minimal([u&v for u,v in product(dom(a[j],0),dom(w[j],2))])]
    ww=[w[(i+l)%n] for l in range(k-1)]
    return any(not path_ok(ww,d) for d in product(*ds))

C=Counter()
for mult,ws,aa,ee in P:
    w=list(map(int,ws)); a=list(map(int,aa)); n=len(w)
    assert sum(w)==16
    ds=[D(l,0,interfaces[int(e)]) for l,e in zip(a,ee)]
    assert not cycle_ok(w,ds)
    for k in range(1,n):
        for i in range(n):
            assert proper_path_bad(w,a,i,k), (ws,aa,i,k)
    for i in range(n):
        x,y,z=w[i-1],w[i],a[i]
        C[min(x,y),max(x,y),z]+=mult
    print(ws,aa,"fails cycle with exterior",ee,
          "and all",n*(n-1),"proper contiguous paths fail universality")
expected=Counter({(2,2,2):2,(2,2,4):3,(2,4,2):6,(2,4,4):4,(4,4,2):2})
assert C==expected
for x,y,a in C:
    s=sorted((x,y,a))
    z=Counter((min(s[i-1],s[i]),max(s[i-1],s[i]),s[(i+1)%3]) for i in range(3))
    assert len({Fraction(C[k],v) for k,v in z.items()})==1
assert sum(mult*(len(w)-6) for mult,w,a,e in P)==-1
# Relations used by the constructive forest lemma.
for b,c in product(range(2),repeat=2):
    assert R[2,b,0,c,0]==(b==c)
    assert R[2,b,0,c,1]==(b!=c)
    for l in (3,4):
        assert R[l,b,0,c,0]
    assert R[3,b,0,c,1]==(b==c)
    assert R[4,b,0,c,1]
    for t in (0,1):
        assert R[4,b,0,c,t]
for c,t in product(range(2),repeat=2):
    assert any(R[4,b,1,c,t] for b in (0,1))
print("PASS: exact two-profile obstruction and forest-lemma local relations")
