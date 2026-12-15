#!/usr/bin/env python3
"""Independent exact review of Chu 2020, Conjecture 1.3, and companion."""
from itertools import combinations, product
from collections import Counter

def excess(s):
    return len({a+b for a in s for b in s})-len({a-b for a in s for b in s})

def prefix_excess(m,a,b):
    def c(u,v):return len({x+y for x in u for y in v if x+y<=m})
    return c(a,a)+c(b,b)-2*c(a,b)

for m in range(1,7):
    histogram=Counter()
    good=[]
    for choices in product(range(3 if m<6 else 2),repeat=m-1):
        a,b={m},{m}
        for i,k in enumerate(choices,1):
            if k!=1:a.add(i)
            if k!=0:b.add(m-i)
        L,R=set(range(m+1))-a,set(range(m+1))-b
        e=prefix_excess(m,L,R);histogram[e]+=1
        if e>0:good.append((tuple(sorted(a)),tuple(sorted(b)),e))
    if m<6:assert not good
    else:
        assert len(good)==4
        P=[((3,4,6),(1,4,5,6),1),((3,5,6),(2,4,5,6),1)]
        assert set(good)==set(P+[(b,a,e) for a,b,e in P])
    print('prefix',m,sorted(histogram.items()),good)

def mincovers(n,d):
    choices=[]
    for i in range(d):
        path=list(range(i,n,d))
        c=[]
        for H in combinations(path,len(path)//2):
            H=set(H)
            if 0 not in H and n-1 not in H and all(x in H or y in H for x,y in zip(path,path[1:])):c.append(H)
        choices.append(c)
    for p in product(*choices):yield set.union(set(),*p)

def minimum(n,d):
    return sum(len(range(i,n,d))//2 for i in range(d))

for n,holes,ds in [(16,6,[5,6]),(17,6,[6]),(18,6,[6]),(19,7,[6,7]),(20,7,[7]),(21,7,[7])]:
    assert [d for d in range(1,(n-1)//2+1) if minimum(n,d)<=holes]==ds
    for d in ds:
        assert minimum(n,d)==holes
        sets=list(mincovers(n,d));assert all(excess(set(range(n))-H)<=0 for H in sets)
        print('exception',n,d,len(sets))

small=0
for k in range(10,16):
    for A in combinations(range(15),k):assert excess(A)<=0;small+=1
assert small==4944
print('short subsets:',small)

for n in range(16,19):
    hist=Counter()
    for H in combinations(range(n),7):
        e=excess(set(range(n))-set(H))
        if e>0:hist[e]+=1
    assert sum(hist.values())=={16:6,17:10,18:8}[n]
    if n==18:assert hist[2]==2
    print('short extremizers',n,dict(hist))
for n in range(19,29):
    for a,b,e in good:
        assert excess(set(range(n))-(set(a)|{n-1-x for x in b}))==1

for r in range(1,25):
    for odd in (False,True):
        if odd:
            m=5*r+1;L={0}|{5*j+x for j in range(r) for x in (2,3)}
            R={1}|{5*j for j in range(r+1)}|{5*j+2 for j in range(r)}
            e=2*r-1
        else:
            m=5*r+4;L={3}|{5*j+x for j in range(r+1) for x in (0,1)}
            R={1}|{5*j+x for j in range(r+1) for x in (0,2)}
            e=2*r
        a,b=set(range(m+1))-L,set(range(m+1))-R
        assert len(a)+len(b)==3*e+4
        assert prefix_excess(m,L,R)==e
        n=4*(3*e+4)
        assert excess(set(range(n))-(a|{n-1-x for x in b}))==e
print('PASS: independent review and period-five families')
