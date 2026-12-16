#!/usr/bin/env python3
"""Finite diagnostics for the weighted reciprocity and first two q-coefficients.
No finite computation is used as a premise of the analytic proof.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from fractions import Fraction


def mul(p, q):
    z = [0] * (len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            z[i+j] += a*b
    return tuple(z)


@lru_cache(None)
def gaussian(n, r):
    assert 0 <= r <= n
    if r in (0, n):
        return (1,)
    p, q = gaussian(n-1, r), (0,)*(n-r)+gaussian(n-1, r-1)
    return tuple((p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0)
                 for i in range(max(len(p),len(q))))


def flags(lams, edges):
    """Ordinary compatible flag polynomial for weakly ordered padded partitions."""
    m, n = len(lams), len(lams[0])
    lim = max(max(p) for p in lams)
    v = [tuple(sum(a>j for a in p) for j in range(-1,lim+1)) for p in lams]
    adj = [[] for _ in range(m)]
    for x,y in edges:
        adj[x].append((y,True)); adj[y].append((x,False))
        assert all(a>=b for a,b in zip(lams[x],lams[y]))
    poly=(1,); seen=set()
    for root in range(m):
        if root in seen: continue
        seen.add(root)
        for j in range(lim,-1,-1):
            poly=mul(poly,gaussian(n-v[root][j+1],v[root][j]-v[root][j+1]))
        todo=[root]
        while todo:
            x=todo.pop()
            for y,forward in adj[x]:
                if y in seen: continue
                seen.add(y); todo.append(y)
                if forward:
                    for j in range(lim,-1,-1):
                        poly=mul(poly,gaussian(v[x][j]-v[y][j+1],v[y][j]-v[y][j+1]))
                else:
                    for j in range(1,lim+2):
                        poly=mul(poly,gaussian(v[y][j-1]-v[x][j],v[y][j]-v[x][j]))
    return poly


def pair_cost(lams, edges):
    return sum(a-b for p in lams for i,a in enumerate(p) for b in p[i+1:])-sum(
        max(0,b-a) for x,y in edges for a in lams[x] for b in lams[y])


def defect(lams, edges):
    hs=[sum(max(0,a-b-1) for i,a in enumerate(p) for b in p[i+1:]) for p in lams]
    es=[sum(max(0,b-a) for a in lams[x] for b in lams[y]) for x,y in edges]
    assert all(e<=min(hs[x],hs[y]) for e,(x,y) in zip(es,edges))
    return sum(hs)-sum(es)


def shift_values(m, edges):
    adj=[[] for _ in range(m)]
    for x,y in edges:
        adj[x].append((y,1));adj[y].append((x,-1))
    vals={}
    for root in range(m):
        if root in vals: continue
        vals[root]=0;todo=[root]
        while todo:
            x=todo.pop()
            for y,d in adj[x]:
                if y in vals:
                    assert vals[y]==vals[x]+d
                else:
                    vals[y]=vals[x]+d;todo.append(y)
    low=min(vals.values())
    return [vals[x]-low for x in range(m)]


def heights(m,edges):
    succ=[[] for _ in range(m)]
    for x,y in edges:succ[x].append(y)
    @lru_cache(None)
    def h(x):return max((1+h(y) for y in succ[x]),default=0)
    return [h(x) for x in range(m)]


def tight_components(masses, n, edges):
    parent=list(range(len(masses)))
    def root(x):
        while parent[x]!=x:x=parent[x]
        return x
    for x,y in edges:
        if masses[x]-masses[y]==n:parent[root(x)]=root(y)
    return len(set(root(x) for x in range(len(masses)))-set(root(x) for x,a in enumerate(masses) if a==n))


@lru_cache(None)
def parts(n, total, cap=None, floor=1):
    if n==0:return ((),) if total==0 else ()
    if cap is None:cap=total
    return tuple((a,)+p for a in range(floor,min(cap,total-(n-1)*floor)+1)
                 for p in parts(n-1,total-a,a,floor))


def check_coeff(m, n, edges, max_mass):
    c=shift_values(m,edges);M=m*n*(n-1)//2
    by_mass=defaultdict(lambda:[0,0]);part_count=0
    choices=tuple(p for a in range(n,max_mass+1) for p in parts(n,a))
    # Tree-respecting recursive assignment prunes as soon as both endpoints exist.
    neigh=[[] for _ in range(m)]
    for x,y in edges:
        neigh[x].append((y,True));neigh[y].append((x,False))
    rows=[None]*m
    def recurse(x):
        nonlocal part_count
        if x<m:
            for p in choices:
                if all(rows[y] is None or all(a>=b+1 if outgoing else b>=a+1
                       for a,b in zip(p,rows[y])) for y,outgoing in neigh[x]):
                    rows[x]=p;recurse(x+1);rows[x]=None
            return
        lams=tuple(rows);part_count+=1
        mass=tuple(map(sum,lams)); shifted=tuple(tuple(a+c[x] for a in p) for x,p in enumerate(lams))
        A=pair_cost(lams,edges);Ap=pair_cost(shifted,edges)
        D=sum(sum(a==b for i,a in enumerate(p) for b in p[i+1:]) for p in lams)
        P=flags(shifted,edges)
        N=sum(sum(a<=b for a in lams[x] for b in lams[y]) for x,y in edges)
        assert A==Ap+N and D+len(P)-1+N==M
        assert P==P[::-1]
        d=defect(lams,edges)
        assert d==D+A-M>=0
        if d<=1:
            by_mass[mass][d]+=1
            if d==0 and len(P)>1:by_mass[mass][1]+=P[1]
    recurse(0)
    expected=0
    for a in product(range(n,max_mass+1),repeat=m):
        if not all(a[x]>=a[y]+n for x,y in edges):continue
        expected+=1
        assert by_mass[a]==[1,tight_components(a,n,edges) if n>=2 else 0],(n,edges,a,by_mass[a])
    assert len(by_mass)==expected
    return part_count,expected


def hnfs(p,k):
    return tuple((p**a,p**(k-a),r) for a in range(k+1) for r in range(p**a))


def incl(X,Y,p,d):
    a,b,r=X; A,B,R=Y; scale=p**d
    return a*scale%A==0 and b*scale%B==0 and (r*scale-R*(b*scale//B))%A==0


def eval_poly(P,q):
    return sum(a*q**i for i,a in enumerate(P))


def check_weighted_hnf(p,m,edges,cap=2):
    n=2; c=shift_values(m,edges);h=heights(m,edges)
    B=[c[x]+1+h[x] for x in range(m)]
    weights=[B[x]-B[y] for x,y in edges]
    assert all(d>=0 for d in weights)
    count=0
    for mass in product(range(cap+1),repeat=m):
        literal=sum(all(incl(row[x],row[y],p,d) for (x,y),d in zip(edges,weights))
                    for row in product(*(hnfs(p,k) for k in mass)))
        predicted=0
        for row in product(*(parts(n,mass[x]+n*B[x],floor=B[x]) for x in range(m))):
            if not all(all(a>=b for a,b in zip(row[x],row[y])) for x,y in edges):continue
            A=pair_cost(row,edges);P=flags(row,edges)
            predicted+=p**A*eval_poly(P,Fraction(1,p))
        assert literal==predicted,(p,edges,mass,literal,predicted)
        count+=1
    return count


if __name__=='__main__':
    shapes=[(1,()),(2,((0,1),)),(3,((0,1),(0,2))),(3,((1,0),(2,0))),
            (4,((0,1),(0,2),(2,3))),(4,((1,0),(2,0),(3,2))),
            (4,((0,1),(2,1),(2,3))),(4,((0,1),(2,3)))]
    tuples=masses=0
    for m,edges in shapes:
        for n in (1,2,3,4):
            if n==4 and m>=4:continue
            lim=n*(max(heights(m,edges))+1)+3
            # Bound expensive cases while retaining nonpure profiles.
            if m==4 and n==3:lim=min(lim,10)
            a,b=check_coeff(m,n,edges,lim);tuples+=a;masses+=b
    hnf=sum(check_weighted_hnf(p,m,e) for p in (2,3) for m,e in shapes if m<=4)
    print(f'PASS: {tuples} strict partition tuples, {masses} multidegrees, {hnf} literal weighted HNF coefficient comparisons')
