#!/usr/bin/env python3
"""All-m independent blowup check using literal monomial lattices."""
from collections import Counter, deque
from itertools import product, combinations
from functools import lru_cache
import random, json
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form

@lru_cache(None)
def exps(n,d,m):
    if n==0:
        return ((),) if d==0 else ()
    if d<0 or d>(m-1)*n:return ()
    return tuple((i,)+a for i in range(max(0,d-(m-1)*(n-1)),min(m-1,d)+1)
                    for a in exps(n-1,d-i,m))

def add_scaled(v,w,k):
    for i,c in w.items():
        b=v.get(i,0)+k*c
        if b:v[i]=b
        else:v.pop(i,None)

def quotient(nrows, relations):
    pivots={};order={};pending=deque(relations);residual=[]
    while pending:
        v=pending.popleft()
        while True:
            i=min((i for i in v if i in pivots),key=order.__getitem__,default=None)
            if i is None:break
            add_scaled(v,pivots[i],-v[i])
        if not v:continue
        i=next((i for i,c in v.items() if abs(c)==1),None)
        if i is None:residual.append(v);continue
        if v[i]==-1:v={j:-c for j,c in v.items()}
        order[i]=len(order);pivots[i]=v
        newres=[]
        for w in residual:
            if i in w:pending.append(w)
            else:newres.append(w)
        residual=newres
    rank=len(pivots);primary=Counter()
    if residual:
        rows=sorted(set().union(*(v.keys() for v in residual)))
        pos={i:k for k,i in enumerate(rows)}
        a=[[0]*len(residual) for _ in rows]
        for j,v in enumerate(residual):
            for i,c in v.items():a[pos[i]][j]=c
        D=smith_normal_form(sp.Matrix(a),domain=sp.ZZ)
        for i in range(min(D.shape)):
            q=abs(int(D[i,i]))
            if q:
                rank+=1
                for p,k in sp.factorint(q).items():primary[int(p)**int(k)]+=1
    return nrows-rank,tuple(sorted(primary.items()))

def weighted(m,H,k):
    # Newton generators h_{m-l+1}(prefix of length l).
    n=sum(k);blocks=[];start=0
    for a in k:
        blocks.append(tuple(range(start,start+a)));start+=a
    if max(k,default=0)>m or any(k[u]+k[v]>m for u,v in H):
        return ()
    prefixes=set()
    for B in blocks+[blocks[u]+blocks[v] for u,v in H]:
        for l in range(1,len(B)+1):prefixes.add(tuple(sorted(B[:l])))
    generators=[]
    for B in sorted(prefixes):
        d=m-len(B)+1
        if len(B)==1:continue # all individual m-th powers vanish by monic divisibility
        terms=[]
        for a in exps(len(B),d,m):
            b=[0]*n
            for i,j in enumerate(B):b[j]=a[i]
            terms.append(tuple(b))
        generators.append((d,terms))
    out=[]
    for d in range((m-1)*n+1):
        rows=exps(n,d,m);idx={a:i for i,a in enumerate(rows)}
        cols=[]
        for r,terms in generators:
            if r>d:continue
            for a in exps(n,d-r,m):
                v={}
                for b in terms:
                    c=tuple(x+y for x,y in zip(a,b))
                    if max(c,default=0)<m:
                        j=idx[c];v[j]=v.get(j,0)+1
                if v:cols.append(v)
        q=quotient(len(rows),cols)
        if q==(0,()):break
        out.append(q)
    return tuple(out)

def blow_edges(H,a):
    blocks=[];start=0
    for k in a:blocks.append(range(start,start+k));start+=k
    return [(x,y) for u,v in H for x in blocks[u] for y in blocks[v]]

def mul(A,B):
    C=Counter()
    for i,a in A.items():
        for j,b in B.items():C[i+j]+=a*b
    return dict(C)

@lru_cache(None)
def P(a,k):
    from math import comb
    if not a:return {0:1} if k==0 else {}
    if k<=0 or k>a:return {}
    C=Counter()
    for s in range(a):
        for d,c in P(s,k-1).items():C[s+d]+=comb(a-1,s)*c
    return dict(C)

def predicted(m,H,a):
    ans={}
    for k in product(*(range(1,min(b,m)+1) for b in a)):
        q=weighted(m,H,k)
        if not q:continue
        shifts={0:1}
        for b,c in zip(a,k):shifts=mul(shifts,P(b,c))
        for s,mult in shifts.items():
            for d,(rank,ts) in enumerate(q):
                r,t=ans.setdefault(s+d,[0,Counter()])
                ans[s+d][0]+=mult*rank
                for p,c in ts:t[p]+=mult*c
    return tuple((ans[d][0],tuple(sorted(ans[d][1].items())))
                 if d in ans else (0,()) for d in range(max(ans,default=-1)+1))

def forest_formula(m,H,a):
    n=len(a)
    A=[[] for _ in a]
    for u,v in H:A[u].append(v);A[v].append(u)
    parent=[None]*n
    for i in range(n):
        if parent[i] is not None:continue
        parent[i]=-1;stack=[i]
        while stack:
            v=stack.pop()
            for u in A[v]:
                if u==parent[v]:continue
                if parent[u] is not None:raise ValueError("not a forest")
                parent[u]=v;stack.append(u)
    ans=Counter()
    for k in product(*(range(1,min(b,m)+1) for b in a)):
        q={0:1}
        for v,(b,c) in enumerate(zip(a,k)):
            q=mul(q,P(b,c))
            kp=k[parent[v]] if parent[v]>=0 else 0
            for i in range(c):q=mul(q,{j:1 for j in range(m-kp-i)})
        ans.update(q)
    return tuple((ans[d],()) for d in range(max(ans,default=-1)+1))

def test():
    count=0;forests=0
    for n in range(1,4):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            H=tuple(e for j,e in enumerate(pairs) if mask>>j&1)
            for a in product((1,2),repeat=n):
                for m in (2,3,4):
                    if sum(a)>5 and m==4:continue
                    actual=weighted(m,blow_edges(H,a),(1,)*sum(a))
                    predict=predicted(m,H,a)
                    assert actual==predict,(m,H,a,actual,predict)
                    count+=1
                    try:q=forest_formula(m,H,a)
                    except ValueError:pass
                    else:
                        assert actual==q,(m,H,a,actual,q)
                        forests+=1
    # More m=4,5 cases include adjacent selected classes, arbitrary base cycles,
    # false twins of triples, and larger forest blowups.
    cases=[(5,((0,1),),(2,2)),(5,((0,1),(1,2)),(1,2,2)),
           (5,((0,1),(0,2),(1,2)),(2,1,1)),
           (4,((0,1),(0,3),(1,2),(2,3)),(2,1,2,1)),
           (4,((0,1),(0,3),(1,2),(2,3)),(2,2,1,1)),
           (4,((0,1),(1,2),(2,3)),(1,2,2,1)),
           (4,((0,1),(1,2),(2,3)),(3,1,1,1)),
           (5,(),(3,2)),(3,((0,1),),(3,3)),
           (3,((0,1),(1,2)),(2,3,2))]
    for m,H,a in cases:
        actual=weighted(m,blow_edges(H,a),(1,)*sum(a))
        predict=predicted(m,H,a)
        assert actual==predict,(m,H,a,actual,predict)
        count+=1
        try:q=forest_formula(m,H,a)
        except ValueError:pass
        else:
            assert actual==q,(m,H,a,actual,q);forests+=1
    print(json.dumps({"literal_blowup_tests":count,"forest_formula_tests":forests}))
if __name__=="__main__":test()
