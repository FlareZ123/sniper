#!/usr/bin/env python3
"""Exact finite checks for the fixed-cardinality collision CLT (Agent 12)."""
from itertools import combinations, permutations
from collections import Counter
from math import comb
from fractions import Fraction

def C(n,k):
    return comb(n,k) if n >= k >= 0 else 0

def R(k):
    return C(k,2)-max(k-1,0)

def reps(A):
    return (Counter(a+b for a in A for b in A if a<=b),
            Counter(b-a for a in A for b in A if a<b))

def rank(rows, cols):
    a=[[row[j] for j in cols] for row in rows]
    r=0
    for j in range(len(cols)):
        pivot=next((i for i in range(r,len(a)) if a[i][j]),None)
        if pivot is None: continue
        a[r],a[pivot]=a[pivot],a[r]
        for i in range(r+1,len(a)):
            if a[i][j]:
                x,y=a[r][j],a[i][j]
                a[i]=[x*u-y*v for u,v in zip(a[i],a[r])]
        r+=1
        if r==len(a): break
    return r

def rowspace(forms):
    v=max(max(f) for f in forms)+1
    rows=[]
    for f in forms[1:]:
        row=[0]*v
        for x,c in forms[0].items(): row[x]+=c
        for x,c in f.items(): row[x]-=c
        rows.append(row)
    return rows

def pathforms(lengths):
    forms=[]
    v=0
    for l in lengths:
        for i in range(l):
            forms.append({v+i:-1,v+i+1:1})
        v+=l+1
    return forms

patterns=[
    [{0:1,1:1},{2:1,3:1},{4:1,5:1}],
    [{0:2},{1:1,2:1},{3:1,4:1}],
    pathforms([3]),pathforms([2,1]),pathforms([1,1,1])
]
decomps=anchors=0
for n in range(1,13):
    U=range(n)
    for mask in range(1,1<<n):
        A=[x for x in U if mask>>x&1]
        m=len(A)
        S,D=reps(A)
        Q=sum(a+d==b+c for a,b,c,d in combinations(A,4))
        T=sum(a+c==2*b for a,b,c in combinations(A,3))
        assert C(m+1,2)-len(S)==Q+T-sum(map(R,S.values()))
        assert m*(m-1)-2*len(D)==4*Q+2*T-2*sum(map(R,D.values()))
        decomps+=1
        for u in U:
            if u in A: continue
            new=reps(sorted(A+[u]))
            for old,added in zip((S,D),new):
                diff=sum(R(k)-R(old[x]) for x,k in added.items())
                L=sum(C(k,3)-C(old[x],3) for x,k in added.items())
                assert 0<=diff<=L
                anchors+=1
supports=overlays=0
spaces=[rowspace(f) for f in patterns]
for a in spaces:
    v=len(a[0])
    assert rank(a,range(v))==2
    assert all(any(row[j] for row in a) for j in range(v))
    for k in range(3):
        for excluded in combinations(range(v),k):
            assert rank(a,[j for j in range(v) if j not in excluded])==2
            supports+=1
for i,a in enumerate(spaces):
    v=len(a[0])
    for b in spaces[i:]:
        w=len(b[0])
        for k in range(1,min(v,w)+1):
            for shared_a in combinations(range(v),k):
                for shared_b in combinations(range(w),k):
                    for ordered_a in permutations(shared_a):
                        mapping=dict(zip(shared_b,ordered_a))
                        fresh=v
                        for j in range(w):
                            if j not in mapping:
                                mapping[j]=fresh
                                fresh+=1
                        rows=[row+[0]*(fresh-v) for row in a]
                        for row in b:
                            lifted=[0]*fresh
                            for j,c in enumerate(row): lifted[mapping[j]]=c
                            rows.append(lifted)
                        s=rank(rows,range(fresh))
                        assert s in (2,3,4)
                        assert fresh<={2:6,3:9,4:11}[s]
                        overlays+=1
locations=shared_counts=0
for n in range(1,61):
    pair=Counter(a+b for a in range(n) for b in range(n))
    for x in range(n):
        actual=sum(pair[x+y] for y in range(n))
        assert actual==n*(n+1)//2+x*(n-1-x)
        locations+=1
for m in range(7,12):
    E=list(combinations(range(m),4))
    actual=sum(len(set(a)&set(b))==1 for a in E for b in E if a!=b)
    assert actual==m*C(m-1,3)*C(m-4,3)
    shared_counts+=1
assert 9*(Fraction(1,30)-Fraction(1,36))==Fraction(1,20)
assert Fraction(1,36)*Fraction(1,20)==Fraction(1,720)
print(f"PASS: {decomps} subset decompositions; {anchors} anchored increments; "
      f"{supports} row support restrictions; {overlays} exact rank overlays; "
      f"{locations} location counts; {shared_counts} ordered overlap counts; 2 rational variance constants")
