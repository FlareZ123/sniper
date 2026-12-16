#!/usr/bin/env python3
"""Literal two-edge-copy degrees: exact small-instance check, then formulas.
Types are distinguished by 0/1; actual palettes can be merged without changing
these type tags provided the two colored edge types remain distinct.
"""
from itertools import combinations

def same_host(n):
    X = [('x', i) for i in range(1,n+1)]
    Y = [('y', j) for j in range(1,n+2)]
    edges = [(x,y,0) for x in X for y in Y if x[1]+y[1]>=n+1 and (x[1],y[1])!=(n,n+1)]
    return X+Y, edges

def distinct_host(n):
    X = [('x', i) for i in range(1,n+1)]
    Y = [('y', j) for j in range(1,n+1)]
    Z = [('z', j) for j in range(1,n-1)] + [('z',n)]
    edges = [(x,y,0) for x in X for y in Y if x[1]+y[1]>=n+1]
    edges += [(x,z,1) for x in X for z in Z if x[1]+z[1]>=n+1]
    return X+Y+Z, edges

def literal(vertices,edges,same):
    d = dict.fromkeys(vertices,0)
    copies=0
    for (a,b,t),(c,e,s) in combinations(edges,2):
        if ((t==s)==same) and a!=c and a!=e and b!=c and b!=e:
            copies+=1
            for v in (a,b,c,e): d[v]+=1
    assert sum(d.values())==4*copies
    return d,copies

def identical_formula(n,v):
    M=n*(n+3)//2-1
    p,j=v
    def D(k): return k*M-(k*k+(2*n+1)*k)//2+1
    if p=='y': return D(j) if j<=n else D(n-1)+n-2
    return D(j+1)+1 if j<n else D(n)+n-1

def distinct_formula(n,v):
    p,j=v
    A=n*(n+1)//2; N=n*(n-1)//2
    if p=='x': return n*n-1 if j==1 else j*n*n-A-2*j*j+3*j
    if p=='y': return j*(N-n+2)+j*(j-1)//2-(j==n)
    return j*N+j*(j-1)//2

def connected(V,E):
    adj={v:[] for v in V}
    for u,v,_ in E: adj[u].append(v);adj[v].append(u)
    stack=[V[0]];seen=set(stack)
    while stack:
        for w in adj[stack.pop()]:
            if w not in seen:seen.add(w);stack.append(w)
    return len(seen)==len(V)

def check():
    hosts=vertices=literal_copies=0
    for same,lo,host,f in [(True,4,same_host,identical_formula),(False,10,distinct_host,distinct_formula)]:
        for n in range(lo,26):
            V,E=host(n); d,c=literal(V,E,same)
            assert connected(V,E)
            assert all(d[v]==f(n,v) for v in V),(same,n)
            assert min(d.values())>0 and len(set(d.values()))==len(V),(same,n)
            hosts+=1;vertices+=len(V);literal_copies+=c
    print('Literal hosts:',hosts,'vertices:',vertices,'actual copies:',literal_copies)
    count=0
    for n in range(4,2001):
        V=[('x',i) for i in range(1,n+1)]+[('y',j) for j in range(1,n+2)]
        d=[identical_formula(n,v) for v in V]
        assert min(d)>0 and len(set(d))==len(V);count+=1
        if n>=10:
            V=[(p,i) for p in ['x','y','z'] for i in range(1,n+1) if p!='z' or i!=n-1]
            d=[distinct_formula(n,v) for v in V]
            assert min(d)>0 and len(set(d))==len(V);count+=1
    print('Formula instances:',count,'PASS')
if __name__=='__main__': check()
