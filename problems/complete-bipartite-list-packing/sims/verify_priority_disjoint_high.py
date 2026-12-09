#!/usr/bin/env python3
"""Exact compressed-board regression for priority-disjoint-high-cap-agent18.md."""
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction as F
from itertools import permutations
from math import perm, prod

def make_mixed(d,incidence):
    n=max(max(a) for a in incidence)+1
    rows=[[] for _ in range(n)]
    for c,I in enumerate(incidence):
        assert len(set(I))==len(I) and len(I)>=2
        for i in I:rows[i].append(c)
    order=sorted(range(n),key=lambda i:-len(rows[i]))
    rows=[rows[i] for i in order]
    q=len(incidence);nextc=q
    for row in rows:
        assert sum(len(incidence[c])>=3 for c in row)<=1
        while len(row)<d:row.append(nextc);nextc+=1
    return tuple(tuple(r) for r in rows)

def positive_matching(M):
    d=len(M);slot=[None]*d
    def dfs(r,seen):
        for j in range(d):
            if M[r][j]<=0 or j in seen:continue
            seen.add(j)
            if slot[j] is None or dfs(slot[j],seen):
                slot[j]=r;return True
        return False
    for r in range(d):assert dfs(r,set())
    ans=[None]*d
    for j,r in enumerate(slot):ans[r]=j
    return ans

def priority_matrix(L,desigs,high,d):
    a=dict(desigs);E=[c for c in a if c!=high]
    m=Counter(a[c] for c in E);ix={c:i for i,c in enumerate(L)}
    M=[[F(1,d) for j in range(d)] for c in L]
    if high in a:
        k=a[high]
        for c in E:
            l=a[c]
            if l!=k:
                wt=F(1,d*m[l]);r,s=ix[high],ix[c]
                M[r][l]-=wt;M[s][k]-=wt
                M[r][k]+=wt;M[s][l]+=wt
    C=[r.copy() for r in M]
    for i,c in enumerate(E):
        for e in E[i+1:]:
            j,l=a[c],a[e]
            if j==l:continue
            r,s=ix[c],ix[e]
            w=min(C[s][j]/m[j],C[r][l]/m[l])
            M[s][j]-=w;M[r][l]-=w;M[r][j]+=w;M[s][l]+=w
    assert min(min(r) for r in M)>=0
    assert all(sum(r)==1 for r in M)
    assert all(sum(r[j] for r in M)==1 for j in range(d))
    for c in L:
        for j in range(d):
            if c not in a or a[c]!=j:assert M[ix[c]][j]<=F(1,d)
    if high in a:
        for j in m:
            if j!=a[high]:assert M[ix[high]][j]==0
    for c in E:
        for j in m:
            if j==a[c]:continue
            T=m[a[c]]-1+2*int(high in a and a[high]==a[c])
            assert M[ix[c]][j] <= F(T,d*(m[j]+1))
    return M

def check_mixed(d,incidence,maxboards=3000000):
    q=len(incidence);P=sum(len(a)//2 for a in incidence)
    assert P<d
    rows=make_mixed(d,incidence);n=len(rows)
    roots={c:next(i for i,row in enumerate(rows) if c in row) for c in range(q)}
    backs=[{c:roots[c] for c in row if c<q and roots[c]<i} for i,row in enumerate(rows)]
    highs=[next((c for c in row if c<q and len(incidence[c])>=3),None) for row in rows]
    priv=[sum(c>=q for c in row) for row in rows]
    @lru_cache(None)
    def law(i,desigs):
        L=rows[i];a=dict(desigs)
        M=priority_matrix(L,a,highs[i],d)
        free=[r for r,c in enumerate(L) if c not in a]
        forward=[c for c in L if c<q and c not in a]
        out=defaultdict(F)
        while any(M[0]):
            pm=positive_matching(M)
            wt=min(M[r][j] for r,j in enumerate(pm))
            for r,j in enumerate(pm):M[r][j]-=wt
            board=[-i-1]*d
            for r,c in enumerate(L):
                if c in a:board[pm[r]]=c
            fl=[pm[r] for r in free]
            for labels in permutations(fl,len(forward)):
                b=board.copy()
                for j,c in zip(labels,forward):b[j]=c
                out[tuple(b)]+=wt/perm(len(fl),len(forward))
        assert sum(out.values())==1
        return tuple(out.items())
    D=defaultdict(F);count=0;mass=F(0)
    def dfs(X,p):
        nonlocal count,mass
        i=len(X)
        if i==n:
            count+=1
            if count>maxboards:raise RuntimeError("limit")
            mass+=p
            for j in range(d):
                col=tuple(row[j] for row in X)
                if len(set(col))==n:
                    weight=p/(d*prod(priv[-c-1] for c in col if c<0))
                    D[frozenset(col)]+=weight
            return
        desigs=tuple(sorted((c,X[j].index(c)) for c,j in backs[i].items()))
        for y,w in law(i,desigs):dfs(X+[y],p*w)
    dfs([tuple(c if c<q else -1 for c in rows[0])],F(1))
    assert mass==1
    maxratio=max(D.values(),default=F(0))*d**n
    assert maxratio<=1,(d,incidence,maxratio)
    return count,len(D),maxratio,law.cache_info().currsize

if __name__=="__main__":
    cases=[
        (3,[(0,1,2),(0,1)],(9,8,1,2)),
        (4,[(0,1,2),(0,1),(1,2)],(12,15,1,2)),
        (5,[(0,1,2),(0,1),(0,2),(1,2)],(84,27,1,6)),
        (8,[(0,1,2)]+[(0,1)]*2+[(0,2)]*2+[(1,2)]*2,(1693,87,1,57)),
        (5,[(0,1,2),(0,1),(1,3),(2,3)],(500,37,1,7)),
        (5,[(0,1,2,3),(0,1),(1,2)],(125,23,1,3)),
        (6,[(0,1,2),(3,4,5),(0,3),(1,4),(2,5)],(954250,161,1,75)),
    ]
    for d,incidence,expected in cases:
        got=check_mixed(d,incidence)
        print(d,incidence,got,flush=True)
        assert got==expected
    print("All seven exact regressions passed.")
