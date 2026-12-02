#!/usr/bin/env python3
"""Exact small-case tests for height-two simplex posets (stdlib only)."""
from functools import lru_cache
from math import comb

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def comps(total,d):
    if d == 1:
        if total >= 1: yield (total,)
        return
    for i in range(1,total-d+2):
        for rest in comps(total-i,d-1): yield (i,)+rest

def capacity(d,m,q):
    return sum(choose(d-1,j)*choose(m-1,j) for j in range(d-q+1))

def exact_capacities(d,m):
    A=list(comps(m+d-1,d)); N=len(A)
    @lru_cache(None)
    def go(mask):
        if not mask: return (0,)*d
        inds=[i for i in range(N) if mask>>i&1]
        lo=[min(A[i][j] for i in inds) for j in range(d)]
        best=[0]*d
        for i in inds:
            q=sum(a==b for a,b in zip(A[i],lo))
            v=go(mask^(1<<i))
            for k in range(d): best[k]=max(best[k],v[k]+(q>=k+1))
        return tuple(best)
    exact=go((1<<N)-1); states=go.cache_info().currsize
    assert exact==tuple(capacity(d,m,q) for q in range(1,d+1)), (d,m,exact)
    go.cache_clear()
    return states

def coords(d,m):
    A=list(comps(m+d-1,d)); D=2*m; B=(m+1)*D
    X=[tuple(D*a for a in x) for x in A]
    for i in range(d):
        for t in range(m):
            X.append(tuple(t*D+D//2 if i==j else B-t for j in range(d)))
    assert len(X)==len(set(X))
    return A,X

def group_cover(d,m,r):
    A,X=coords(d,m); N=len(X); n=len(A)
    def le(x,y): return all(a<=b for a,b in zip(x,y))
    group_sizes=[d//r+(j<d%r) for j in range(r)]
    groups=[]; i=0
    for g in group_sizes: groups.append(tuple(range(i,i+g))); i+=g
    orders=[]; chosen=[[] for _ in A]
    for G in groups:
        proj=[tuple(x[j] for j in G) for x in X]
        chains={}
        for p in proj[:n]: chains.setdefault(p[:-1],set()).add(p)
        assert len(chains)==choose(m+len(G)-2,len(G)-1)
        for key,chain in sorted(chains.items()):
            C=sorted(chain)
            rank=[max([j+1 for j,c in enumerate(C) if le(c,p)]+[0]) for p in proj]
            order=sorted(range(N),key=lambda j:(rank[j],proj[j],X[j]))
            pos=[0]*N
            for k,j in enumerate(order): pos[j]=k
            idx=len(orders); orders.append(pos)
            for j in range(n):
                if proj[j][:-1]==key: chosen[j].append(idx)
    for rev in (False,True):
        order=list(range(n))+sorted(range(n,N),reverse=rev)
        pos=[0]*N
        for k,j in enumerate(order):pos[j]=k
        orders.append(pos)
    checked=0
    for x in range(N):
        sub=chosen[x] if x<n else [len(orders)-2,len(orders)-1]
        assert len(sub)<=r
        for y in range(N):
            assert le(X[x],X[y])==all(orders[j][x]<=orders[j][y] for j in sub),(d,m,r,x,y)
            checked+=1
    assert all(not le(X[x],X[y]) or all(o[x]<=o[y] for o in orders) for x in range(N) for y in range(N))
    return len(orders),checked

def width_matching(d,m):
    A,X=coords(d,m); index={x:i for i,x in enumerate(A)}; used=set()
    if d>=3:
        for i in range(d):
            for t in range(1,m):
                x=[1]*d; x[(i+1)%d]+=t; x[(i+2)%d]+=m-1-t
                j=index[tuple(x)]; assert j not in used and x[i]<=t
                used.add(j)
        assert len(used)==d*(m-1)
    else:
        for i,x in enumerate(A):
            b=(0,x[0]) if x[0]<m else (1,1)
            assert b not in used and x[b[0]]<=b[1]<m
            used.add(b)
    return len(used)

if __name__=='__main__':
    count=states=0
    for d in range(2,8):
        for m in range(2,13):
            if choose(m+d-2,d-1)>16: break
            states+=exact_capacities(d,m); count+=1
    print('Exact exhaustive capacities:',count,'instances,',states,'subset states')
    groups=pairs=matches=0
    for d in range(2,7):
        for m in range(2,6):
            matches+=width_matching(d,m)
            for r in range(2,d):
                _,c=group_cover(d,m,r); groups+=1; pairs+=c
    print('Constructed group covers:',groups,'instances,',pairs,'ordered-pair checks')
    print('Width matching edges:',matches)
    for d in range(2,8):
        for m in range(2,15):
            for q in range(1,d):
                p=d-q
                init=sum(choose(d,s)*choose(m-2,s-1) for s in range(1,p+1))
                new=choose(d-1,p)*choose(m-2,p)
                assert init+new==capacity(d,m,q)
    print('Binomial identity checks: PASS')
