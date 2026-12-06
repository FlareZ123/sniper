#!/usr/bin/env python3
"""Exact diagnostics for restricted-degree group-sum detection (Agent 37).
No finite computation is an assumption of the analytic proof.
"""
from collections import Counter, deque
from math import comb, gcd, prod


def bundle_sizes(j, D):
    R = D - 2
    x = max(2, (2*j + R - 1)//R)
    q, r = divmod(j, x)
    k = [q]*x
    if r:
        inds = range(r) if 2*q + 2 <= R else range(0, 2*r, 2)
        for i in inds:
            k[i] += 1
    assert sum(k) == j and max(k[i-1]+k[i] for i in range(x)) <= R
    return [v+1 for v in k]


def subdivided_cycle(ls):
    x = len(ls)
    e = []
    v = x
    for i, l in enumerate(ls):
        for _ in range(l):
            e.extend([(i,v), ((i+1)%x,v)])
            v += 1
    return x, v, e


def character_integer(j, h, ls):
    """Integer W_j; accumulate binomial coefficients by residue."""
    A = prod(2**l-1 for l in ls)
    vals = [1]*j
    shift = 0
    for l in ls:
        a = 2**l-1
        coeffs = Counter()
        for r in range(l+1):
            coeffs[r%j] += comb(l,r)
        for u in range(j):
            vals[u] *= a - h*coeffs[(-u-shift)%j]
        shift += l-1
    assert shift == j
    return (-1)**(len(ls)+sum(ls))*((h-j)*A+sum(vals))


def components(n, edges):
    adj = [[] for _ in range(n)]
    for a,b in edges:
        adj[a].append(b)
        adj[b].append(a)
    todo = set(range(n))
    cs = []
    while todo:
        q = [todo.pop()]
        for v in q:
            for w in adj[v]:
                if w in todo:
                    todo.remove(w)
                    q.append(w)
        cs.append(set(q))
    return cs


def regular_graph(j,D):
    x=(j-1+D-3)//(D-2)
    y=x+j
    m=x+y
    assert m>=D
    d=min(D,y)
    B={(i,x+(i*d+k)%y) for i in range(x) for k in range(d)}
    while True:
        cs=components(m,B)
        if len(cs)==1:
            break
        found=None
        for C in cs:
            es=[(a,b) for a,b in B if a in C]
            if len(es)>=len(C):
                for ab in es:
                    if len(components(m,B-{ab}))==len(cs):
                        found=(C,ab)
                        break
                if found is not None:
                    break
        assert found is not None
        C,(a,b)=found
        c,d0=next((c,d0) for c,d0 in B if c not in C)
        B.remove((a,b));B.remove((c,d0))
        B.update([(a,d0),(c,b)])
    deg=Counter(v for e in B for v in e)
    edges=set(B)|{(a+m,b+m) for a,b in B}
    for start,size in [(0,x),(x,y)]:
        deficit=[D-deg[start+i] for i in range(size)]
        r=min(deficit)
        assert 0<=r<=max(deficit)<=size and max(deficit)-r<=1
        for i in range(size):
            for s in range(1,r+1):
                edges.add((start+i,m+start+(i+s)%size))
            if deficit[i]>r:
                edges.add((start+i,m+start+i))
    return x,y,edges


def inclusion_q(j,h,x,n,edges):
    """Independent direct spanning-subgraph evaluation, small cases only."""
    ans=0
    for mask in range(1<<len(edges)):
        parent=list(range(n))
        def root(i):
            while parent[i]!=i:
                i=parent[i]
            return i
        for t,(a,b) in enumerate(edges):
            if mask>>t&1:
                a,b=root(a),root(b)
                parent[a]=b
        delta=Counter()
        for i in range(n):
            delta[root(i)]+=(-1 if i<x else 1)
        g=0
        for a in delta.values():g=gcd(g,a)
        if g==j:
            ans+=(-1)**mask.bit_count()*h**(len(delta)-1)
    return ans


def main():
    pps=set()
    for p in range(2,201):
        if any(p%d==0 for d in range(2,int(p**.5)+1)):continue
        j=p
        while j<=200:
            pps.add(j);j*=p
    count=0
    for j in sorted(pps):
        for D in range(3,j+3):
            ls=bundle_sizes(j,D)
            x,n,edges=subdivided_cycle(ls)
            deg=Counter(v for edge in edges for v in edge)
            assert n==j+2*max(2,(2*j+D-3)//(D-2))
            assert len(edges)==len(set(edges)) and all(a<x<=b for a,b in edges)
            assert min(deg.values())>=2 and max(deg.values())<=D
            assert len(components(n,edges))==1
            for mult in [1,2,3,5,7,9,11,101]:
                h=j*j*mult
                W=character_integer(j,h,ls)
                assert W and W%h==0
                if x==2:
                    m=j+2
                    assert W==(-1)**m*h*(2*m*h-2**m+1)
                if h%2==0:assert (W//h)%2==1
                if h%2==1 and D>=7 and x>=3:assert W%2==1
                count+=1
    regular=0
    for j in range(2,81):
        for D in range(3,j+3):
            x,y,edges=regular_graph(j,D)
            m=x+y;n=2*m
            deg=Counter(v for e in edges for v in e)
            assert len(deg)==n and set(deg.values())=={D}
            assert len(components(n,edges))==1
            X=set(range(x))|set(range(m+x,2*m))
            assert all((a in X)!=(b in X) for a,b in edges)
            assert len(components(m,[(a,b) for a,b in edges if b<m]))==1
            regular+=1
    direct=0
    for j in range(2,6):
        for D in range(3,j+3):
            ls=bundle_sizes(j,D)
            x,n,edges=subdivided_cycle(ls)
            if len(edges)>18:continue
            for h in [j*j,2*j*j]:
                assert character_integer(j,h,ls)==h*inclusion_q(j,h,x,n,edges)
                direct+=1
    print(f'PASS {count} exact transfer values, {regular} regular constructions, {direct} direct inclusion-exclusion comparisons')

if __name__=='__main__':main()
