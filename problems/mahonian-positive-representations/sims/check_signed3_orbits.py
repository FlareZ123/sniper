#!/usr/bin/env python3
"""Exact orbit and sharpness checks for the signed open 3-classification."""
import itertools as it
from pathlib import Path
from collections import Counter

P3 = list(it.permutations(range(3)))
index = {p:i for i,p in enumerate(P3)}

def std(p):
    return tuple(sum(y < x for y in p) for x in p)

def cat(a,b,d):
    return int(a < b) + int(d < b)

def cell(a,b,c,d):
    return 9*int(a>d) + 3*cat(a,b,d) + cat(a,c,d)

def value(key,w):
    n=len(w)
    if n < 2: return 0
    if n == 2: return int(w[0]>w[1])
    return (sum(key[index[std(w[i:i+3])]] for i in range(n-2))
            - sum(w[i]>w[i+1] for i in range(1,n-2))
            + sum(key[6+cell(w[i],w[i+1],w[j-1],w[j])]
                  for i in range(n) for j in range(i+3,n)))

def correction(key):
    return tuple(key[i]-int(a>b)-int(b>d)
                 - key[6+9*int(a>d)+4*cat(a,b,d)]
                 for i,(a,b,d) in enumerate(P3))

def transform(key,R,C,B):
    def f(w):
        n=len(w)
        if R: w=w[::-1]
        if C: w=tuple(n-1-x for x in w)
        x=value(key,w)
        return n*(n-1)//2-x if B else x
    z=[f(p) for p in P3]
    t=[None]*18
    for p in it.permutations(range(4)):
        i=cell(*p)
        v=f(p)-f(std(p[:3]))-f(std(p[1:]))+int(p[1]>p[2])
        assert t[i] in (None,v)
        t[i]=v
    return tuple(z+t)

def check_additive(key):
    for g,i,j in it.product(range(2),range(3),range(3)):
        a=6+9*g
        assert key[a+3*i+j]+key[a]==key[a+3*i]+key[a+j]

def mah(n):
    v=[1]
    for m in range(2,n+1):
        a=[0]*(len(v)+m-1)
        for i,x in enumerate(v):
            for j in range(m): a[i+j]+=x
        v=a
    return Counter({i:x for i,x in enumerate(v)})

path=Path(__file__).with_name("q30_certificates.txt")
keys=set()
for line in path.read_text().splitlines():
    a,b=line.split()
    key=tuple(int(x,32)-8 for x in a)
    assert len(key)==24 and key not in keys
    check_additive(key)
    keys.add(key)
assert len(keys)==91
new={k for k in keys if any(correction(k))}
assert len(new)==26
reps=[
(5,  (0,1,1,2,3,2), (0,)*9, (1,)*9),
(16, (0,1,2,1,3,2), (1,1,1,1,1,1,-1,-1,-1), (2,2,2,0,0,0,0,0,0)),
(73, (1,2,3,0,1,2), (1,1,1,0,0,0,2,2,2), (-1,-1,-1,1,1,1,0,0,0)),
(78, (1,3,2,2,0,1), (2,0,1)*3, (0,)*9),
(75, (1,2,3,0,2,1), (1,)*9, (0,)*9),
(79, (2,0,2,1,3,1), (0,1,0)*3, (1,0,1)*3),
(80, (2,0,3,1,2,1), (1,1,0)*3, (0,0,1)*3),
(84, (2,1,3,0,2,1), (1,)*9, (0,)*9)
]
sizes=[]
for label,z,t0,t1 in reps:
    k=z+t0+t1
    orbit={transform(k,*s) for s in [(0,0,0),(1,1,0),(1,0,1),(0,1,1)]}
    assert orbit<=new
    sizes.append(len(orbit))
    new-=orbit
    print(label,len(orbit),"correction",correction(k))
assert sizes==[4,4,2,4,4,2,4,2] and not new
bad=(0,1,2,1,2,3, 2,1,1,2,1,1,3,2,2, -1,-1,-2,0,0,-1,0,0,-1)
check_additive(bad)
for n in range(1,7):
    h=Counter(value(bad,w) for w in it.permutations(range(n)))
    assert (h==mah(n)) == (n<=5)
    if n==6:
        assert tuple(h[i] for i in range(16))==(2,5,15,34,61,78,84,81,81,84,78,61,34,15,5,2)
print("PASS: 65 source-family keys, 26 new keys in eight orbits; sharp order-six failure")
