#!/usr/bin/env python3
"""Exact necessary accessibility-mask filter for the unflipped deficit orbits.
No external packages. Types 0..11 correspond to binary columns 4..15."""
import itertools
from collections import Counter

masks=[tuple(i for i in range(12) if ((i+4)&w).bit_count()%2)
       for w in range(16)]

def good(t):
    return len(t)==3 and (len({i//4 for i in t})==1 or
        (len({i//4 for i in t})==3 and (t[0]^t[1]^t[2])%4==0))

def orbit(v):
    vs=[]
    for w in masks:
        diff=len(w)-2*sum(v[i] for i in w)
        if diff<0:return None
        if diff==0:vs.append(tuple(1-v[i] if i in w else v[i]
                                    for i in range(12)))
    return tuple(sorted(set(vs)))

def corrections(v):
    assert v[0]==-1
    return tuple(h for h in range(1,12) if v[h]==1 and
                 good([i for i in range(1,12) if i!=h and v[i]==1]))

orbits=set()
for ext in itertools.combinations(range(1,12),4):
    v=[0]*12;v[0]=-1
    for h in ext:v[h]=1
    o=orbit(v)
    if o and all(w[0]==-1 and set(w[1:])<={0,1} for w in o):
        orbits.add(o)
assert len(orbits)==61
CS=[tuple(corrections(v) for v in o) for o in sorted(orbits)]

def equations(mask):
    eq=[]
    for cs in CS:
        cc=[[h for h in c if mask>>h&1] for c in cs]
        for c in cc:
            for h in c[1:]:
                z=[0]*12;z[c[0]]=1;z[h]=-1;eq.append(z+[0])
        if all(cc):
            z=[0]*12
            for c in cc:z[c[0]]+=1
            eq.append(z+[1])
    return eq

def consistent(eq,p=5):
    a=[[x%p for x in r] for r in eq];i=0
    for j in range(12):
        k=next((k for k in range(i,len(a)) if a[k][j]),None)
        if k is None:continue
        a[i],a[k]=a[k],a[i]
        a[i]=[x*pow(a[i][j],-1,p)%p for x in a[i]]
        for k in range(len(a)):
            if i!=k and a[k][j]:
                c=a[k][j]
                a[k]=[(x-c*y)%p for x,y in zip(a[k],a[i])]
        i+=1
    return not any(not any(r[:-1]) and r[-1] for r in a)

def minimal_inaccessible(p=5):
    full=(1<<12)-2
    mins=[]
    for n in range(12):
        for miss in itertools.combinations(range(1,12),n):
            ms=sum(1<<j for j in miss)
            if any(ms&s==s for s in mins):continue
            if consistent(equations(full-ms),p):mins.append(ms)
    return mins

if __name__=="__main__":
    ms=minimal_inaccessible()
    counts=Counter(s.bit_count() for s in ms)
    assert counts=={2:4,4:32}
    assert [s for s in ms if s.bit_count()==2]==[
        (1<<(4+i))+(1<<(8+i)) for i in range(4)]
    print("minimum orbits",len(orbits),"minimal masks",dict(counts))
    for s in ms:
        print([i for i in range(1,12) if s>>i&1])
