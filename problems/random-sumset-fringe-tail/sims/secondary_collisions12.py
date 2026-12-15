#!/usr/bin/env python3
"""Exact finite diagnostics for the secondary fixed-size collision theorem."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def C(n,k):
    return comb(n,k) if n>=k>=0 else 0

def matchings(xs):
    if not xs:
        yield ()
        return
    a=xs[0]
    for b in xs[1:]:
        for rest in matchings(tuple(x for x in xs[1:] if x!=b)):
            yield ((a,b),)+rest

def echelon(rows):
    a=[list(map(F,row)) for row in rows]
    if not a: return ()
    k=0
    for j in range(len(a[0])):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None: continue
        a[k],a[i]=a[i],a[k]
        d=a[k][j]; a[k]=[x/d for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                d=a[i][j]; a[i]=[x-d*y for x,y in zip(a[i],a[k])]
        k+=1
        if k==len(a): break
    return tuple(tuple(row) for row in a[:k])

def rows_of(forms):
    return [tuple(x-y for x,y in zip(f,forms[0])) for f in forms[1:]]

def forms_of(pairs,n,signs=None):
    rows=[]
    for i,(a,b) in enumerate(pairs):
        row=[0]*n
        if signs is None:
            row[a]+=1;row[b]+=1
        else:
            row[a]-=signs[i];row[b]+=signs[i]
        rows.append(row)
    return rows

def support_test(rows,n,disjoint):
    rank=len(echelon(rows))
    count=0
    for h in range(n+1):
        for keep in combinations(range(n),h):
            outside=[i for i in range(n) if i not in keep]
            d=rank-len(echelon([[row[i] for i in outside] for row in rows]))
            if d:
                assert h>=d+2
                if disjoint: assert h>=2*(d+1)
            count+=1
    assert all(any(row[i] for row in rows) for i in range(n))
    return count

def compositions(k):
    if k==0:
        yield ()
    else:
        for i in range(1,k+1):
            for rest in compositions(k-i):
                yield (i,)+rest

def geometry():
    spaces=set()
    for M in matchings(tuple(range(6))):
        for signs in [None]+[(1,)+s for s in product((-1,1),repeat=2)]:
            W=echelon(rows_of(forms_of(M,6,signs)))
            assert len(W)==2 and W not in spaces
            spaces.add(W)
    assert len(spaces)==75
    tests=0
    for W in spaces:
        tests+=support_test(W,6,True)
        for V in spaces:
            if W!=V: assert len(echelon(W+V))>=3
    for k in (3,4):
        for loop in (0,1):
            pairs=[]; coords=[]
            for j in range(1,k-loop+1):
                a=len(coords);coords.extend((-j,j));pairs.append((a,a+1))
            if loop:
                a=len(coords);coords.append(0);pairs.append((a,a))
            W=rows_of(forms_of(pairs,len(coords)))
            assert len(echelon(W))==k-1
            assert all(sum(a*b for a,b in zip(row,coords))==0 for row in W)
            tests+=support_test(W,len(coords),not loop)
        for comp in compositions(k):
            pairs=[];coords=[]
            for j,L in enumerate(comp):
                a=len(coords);coords.extend(10*j+i for i in range(L+1))
                pairs.extend((a+i,a+i+1) for i in range(L))
            W=rows_of(forms_of(pairs,len(coords),(1,)*k))
            assert len(echelon(W))==k-1
            assert all(sum(a*b for a,b in zip(row,coords))==0 for row in W)
            tests+=support_test(W,len(coords),len(comp)==k)
    return tests

def reps(A):
    S=defaultdict(list);D=defaultdict(list)
    for i,a in enumerate(A):
        for b in A[i:]:
            S[a+b].append((a,b))
            if b>a: D[b-a].append((a,b))
    return S,D

def decomposition():
    tests=0
    for n in range(1,13):
        for bits in range(1,1<<n):
            A=[i for i in range(n) if bits>>i&1]
            m=len(A); S,D=reps(A)
            ss=m*(m+1)//2-len(S);dd=m*(m-1)-2*len(D)
            T=sum(a+c==2*b for a,b,c in combinations(A,3))
            Q=sum(a+d==b+c for a,b,c,d in combinations(A,4))
            r=[]; z=[]; v=[]; h=[]
            for M in (S,D):
                r.append(sum(C(len(L)-1,2) for L in M.values()))
                z.append(sum(len({x for e in p for x in e})==6 for L in M.values() for p in combinations(L,3)))
                v.append(sum(len({x for e in p for x in e})<6 for L in M.values() for p in combinations(L,3)))
                h.append(sum(C(len(L)-1,3) for L in M.values()))
            assert ss==Q+T-r[0] and dd==4*Q+2*T-2*r[1]
            assert all(r[i]==z[i]+v[i]-h[i] for i in (0,1))
            assert dd-4*ss==-2*T+4*(z[0]+v[0]-h[0])-2*(z[1]+v[1]-h[1])
            tests+=1
    return tests

def projection():
    # Exact unconditioned per-matching counts; includes repeated values
    # (their removal is controlled by the extra rank-one row in the proof).
    tests=0
    for n in range(2,61):
        g=[n-abs(s-(n-1)) for s in range(2*n-1)]
        assert sum(t**3 for t in g)==n*n*(n*n+1)//2
        assert sum((2*(n-d))**3 for d in range(1,n))==2*n*n*(n-1)**2
        for x in range(n):
            A=sum(g[x+y]**2 for y in range(n))
            B=sum((2*(n-abs(x-y)))**2 for y in range(n) if y!=x)
            expected=F(n*(n+1)*(2*n+1),6)+n*x*(n-1-x)
            assert A==expected
            assert B==4*(expected-n*n) # omit d=0
            tests+=1
    # exact continuum polynomial integrals (h=1/3+x-x²)
    h=[F(1,3),F(1),F(-1)]
    mean=sum(v/F(i+1) for i,v in enumerate(h))
    second=sum(v*w/F(i+j+1) for i,v in enumerate(h) for j,w in enumerate(h))
    assert mean==F(1,2) and second-mean*mean==F(1,180)
    assert F(16,96)+F(4,24)==F(1,3)
    assert F(60*60,180*120*120)==F(1,720)
    return tests

if __name__=="__main__":
    print("rank/support checks:",geometry())
    print("literal subset identities:",decomposition())
    print("projection identities:",projection())
    print("PASS secondary collision exact diagnostics")
