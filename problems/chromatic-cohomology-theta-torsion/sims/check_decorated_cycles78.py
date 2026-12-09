#!/usr/bin/env python3
"""Literal integer Smith diagnostics and exact run-count checks."""
from collections import defaultdict, Counter
from itertools import product
from math import comb
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def smith_sparse(rows, cols):
    cols = [dict(c) for c in cols if c]
    nr = rows
    while True:
        best = None
        for i,c in enumerate(cols):
            if best is not None and len(c) >= best[0]: continue
            for j,v in c.items():
                if abs(v)==1:
                    best=(len(c),i,j,v); break
            if best is not None and best[0]==1: break
        if best is None: break
        _,i,j,v=best; pivot=cols.pop(i); nr-=1
        nxt=[]
        for c in cols:
            t=c.pop(j,0)*v
            if t:
                for r,a in pivot.items():
                    if r==j: continue
                    b=c.get(r,0)-t*a
                    if b: c[r]=b
                    else: c.pop(r,None)
            if c: nxt.append(c)
        cols=nxt
    if not cols: return nr,[]
    active=sorted(set().union(*(c.keys() for c in cols)))
    ii={r:i for i,r in enumerate(active)}
    A=Matrix.zeros(len(active),len(cols))
    for k,c in enumerate(cols):
        for r,a in c.items(): A[ii[r],k]=a
    D=smith_normal_form(A,domain=ZZ)
    factors=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
    return nr-len(factors),sorted(f for f in factors if f>1)

def literal(n,m,kind):
    d=m-1; box=m-1 if kind=='trunc' else m
    monos=list(product(range(box),repeat=n))
    grades=defaultdict(list)
    for p in monos: grades[sum(p)].append(p)
    cols=defaultdict(set)
    for u in range(n):
        v=(u+1)%n
        for p in monos:
            col=[]
            for i in range(m):
                q=list(p);q[u]+=i;q[v]+=d-i
                if max(q)<box: col.append(tuple(q))
            if col: cols[sum(p)+d].add(tuple(sorted(col)))
    out={}
    for grade,ps in sorted(grades.items()):
        ii={p:i for i,p in enumerate(ps)}
        cs=[{ii[p]:1 for p in col} for col in cols[grade]]
        if kind=='decor': cs += [{i:m} for i,p in enumerate(ps) if d in p]
        out[grade]=smith_sparse(len(ps),cs)
    return out

def check_cycle(n,m):
    C=literal(n,m,'ordinary');S=literal(n,m,'trunc');R=literal(n,m,'decor')
    ec=m-1+(n//2)*(m-2);es=((n+1)//2)*(m-2)
    for grade,(free,factors) in R.items():
        fc,tc=C.get(grade,(0,[]));fs,ts=S.get(grade,(0,[]))
        assert tc==([m] if n%2 and grade==ec else []),(n,m,grade,tc)
        assert ts==([m-2] if n%2 and grade==es else []),(n,m,grade,ts)
        expected=[m]*(fc-fs+len(tc)-len(ts))+[m*x for x in ts]
        assert free==fs and factors==expected,(n,m,grade,free,factors,fs,expected)
    return len(R)

def choose(n,k): return comb(n,k) if 0<=k<=n else 0

def N(k,b):
    s=k-b
    if b%2==0: return 0
    result=0
    for r in range(3,min(b,s)+1):
        inner=0
        for q in range(3,r+1,2):
            t=b-2*r+q
            if t>=0 and t%2==0: inner+=choose(r,q)*choose(t//2+r-1,r-1)
        numerator=k*choose(s-1,r-1)*inner
        assert numerator%r==0
        result+=numerator//r
    return result

def counts(k):
    out=Counter()
    for word in product((0,1),repeat=k):
        b=sum(word)
        if b==k or b==0: continue
        start=[i for i in range(k) if word[i] and not word[(i-1)%k]]
        lengths=[]
        for i in start:
            ell=1
            while word[(i+ell)%k]:ell+=1
            lengths.append(ell)
        q=sum(ell%2 for ell in lengths)
        if q>=3 and q%2:out[b]+=1
    return dict(out)

if __name__=='__main__':
    total=0
    for m,n in [(4,3),(4,4),(4,5),(4,6),(5,3),(5,4),(5,5),(6,3),(6,4),(7,3)]:
        total+=check_cycle(n,m)
        print('literal Smith PASS',n,m,flush=True)
    print('all literal decorated-cycle grade checks',total,flush=True)
    for k in range(3,19):
        brute=counts(k);formula={b:N(k,b) for b in range(k) if N(k,b)}
        assert brute==formula,(k,brute,formula)
        print('run formula PASS',k,formula,flush=True)
