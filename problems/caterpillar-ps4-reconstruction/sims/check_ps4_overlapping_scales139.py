#!/usr/bin/env python3
"""Exact covariance-shell reconstruction for overlapping scale coordinates."""
from itertools import product

def check():
    total=0; classes=0
    # Each coordinate has nonnegative symmetric shell sum <=2.
    allocations=[(a,b) for a in range(3) for b in range(3-a)]
    for m in range(2,8):
        n=m//2
        K=[[(-1)**abs(i-j)*3**(m-1-abs(i-j)) for j in range(m)] for i in range(m)]
        coords=[]
        for pairs in product(allocations,repeat=n):
            for middle in (range(2) if m%2 else (None,)):
                x=tuple(a for a,b in pairs)+(() if middle is None else (middle,))+tuple(b for a,b in pairs[::-1])
                Mx=tuple(sum(K[i][j]*x[j] for j in range(m)) for i in range(m))
                xx=sum(a*b for a,b in zip(x,Mx))
                shell=tuple(x[i]+x[-1-i] for i in range((m+1)//2))
                coords.append((x,Mx,xx,shell))
        sigs={}
        for A,MA,AA,sa in coords:
            for B,MB,BB,sb in coords:
                AB=sum(a*b for a,b in zip(A,MB))
                key=(sa,sb,AA,AB,BB)
                w=(A,B);canonical=min(w,(A[::-1],B[::-1]))
                if key in sigs:assert sigs[key]==canonical,(m,w,sigs[key])
                else:sigs[key]=canonical
                total+=1
        classes+=len(sigs)
    return total,classes

if __name__=='__main__':
    print('PASS overlapping-scale target/competitor arrays and reversal classes:',*check())

# Sign-compatible circuit decomposition in the actual S-unit family q^a(q+1)^b.
from fractions import Fraction as F
from itertools import combinations
from math import comb
from random import Random

def poly(a,b,n,sgn):
    return [F(sgn*comb(b,i-a)) if a<=i<=a+b else F(0) for i in range(n)]

def positive_circuit(cols,ids):
    A=[[cols[j][i] for j in ids] for i in range(len(cols[0]))]
    nr=len(A);nc=len(ids);rank=0;piv=[]
    for c in range(nc):
        p=next((i for i in range(rank,nr) if A[i][c]),None)
        if p is None:continue
        A[rank],A[p]=A[p],A[rank]
        v=A[rank][c];A[rank]=[x/v for x in A[rank]]
        for i in range(nr):
            if i!=rank and A[i][c]:
                v=A[i][c];A[i]=[x-v*y for x,y in zip(A[i],A[rank])]
        piv.append(c);rank+=1
        if rank==nr:break
    if rank!=nc-1:return None
    f=next(i for i in range(nc) if i not in piv)
    x=[F(0)]*nc;x[f]=F(1)
    for i,c in enumerate(piv):x[c]=-A[i][f]
    return x if all(t>0 for t in x) else None

def check_circuits():
    rng=Random(139);cases=0;circuits=0;max_n=0
    for rep in range(90):
        # Construct exact signed relations by expanding positive q^a(q+1)^b
        # monomials using (q+1)=q+1; keep duplicate labels.
        plus=[(rng.randrange(4),rng.randrange(1,5)) for _ in range(1+rep%3)]
        minus=plus[:]
        for _ in range(1+rep%6):
            ids=[j for j,(a,b) in enumerate(minus) if b]
            if not ids:break
            j=rng.choice(ids);a,b=minus.pop(j)
            minus.extend([(a+1,b-1),(a,b-1)])
        exps=plus+minus;signs=[1]*len(plus)+[-1]*len(minus)
        n=max(a+b for a,b in exps)+1
        cols=[poly(a,b,n,s) for (a,b),s in zip(exps,signs)]
        x=[F(1)]*len(exps);total=[F(0)]*len(exps)
        assert all(sum(c[i] for c in cols)==0 for i in range(n))
        steps=0
        while any(x):
            support=[i for i,t in enumerate(x) if t]
            found=None
            for k in range(2,len(support)+1):
                for ids in combinations(support,k):
                    y=positive_circuit(cols,ids)
                    if y is not None:found=ids,y;break
                if found:break
            assert found
            ids,y=found;d=(len(ids)-1)*(len(ids)-2)//2
            assert {signs[i] for i in ids}=={-1,1}
            assert all(max(abs(exps[i][j]-exps[h][j]) for j in (0,1))<=d for i,h in combinations(ids,2))
            t=min(x[i]/v for i,v in zip(ids,y))
            for i,v in zip(ids,y):x[i]-=t*v;total[i]+=t*v
            assert all(v>=0 for v in x) and all(sum(v*c[i] for v,c in zip(x,cols))==0 for i in range(n))
            steps+=1
        assert total==[1]*len(exps) and steps<=len(exps)
        cases+=1;circuits+=steps;max_n=max(max_n,len(exps))
    return cases,circuits,max_n

if __name__=='__main__':
    print('PASS signed S-unit identities, exact positive circuits, max terms:',*check_circuits())
