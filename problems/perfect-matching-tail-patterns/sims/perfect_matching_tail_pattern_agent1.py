#!/usr/bin/env python3
"""Exact checks for arbitrary top-tail signs in matching-lift trees.
No dependencies; max-plus and truncated integer polynomial tree DPs.
The theorem is proved analytically; these tests are reproducible checks.
"""
from itertools import product
from math import comb


def core(delta):
    """delta[r-1]=+1 means failure at alpha-r; -1 means strict LC."""
    assert delta and all(x in (-1, 1) for x in delta)
    R = len(delta) + 1
    C = 4 * R * R
    g = [0, 0]
    for x in delta:
        g.append(2*g[-1] - g[-2] + x)
    weights = [3*C]*R
    pref = [1]*R  # +1 or -1
    adj = [[] for _ in range(R)]
    def bvertex(w, neighbors):
        b = len(weights)
        weights.append(w); pref.append(-1); adj.append([])
        for a in neighbors:
            adj[a].append(b); adj[b].append(a)
    for i in range(R):
        bvertex(C if i == 0 else C//2, [i])
    for i in range(1, R):
        bvertex(C//2 + g[i+1]-g[i], [i-1, i])
    assert len(weights) == 3*R-1 and sum(map(len,adj)) == 2*(len(weights)-1)
    assert all(w >= 0 for w in weights)
    expected = [3*C*R+C*r+g[r] for r in range(R+1)]
    return R, weights, pref, adj, expected


def legal(pref,v,s,t):
    # all core arrows A(+) -> B(-); forbidden (+,-)
    return not (s == pref[v] and t == -pref[v])


def maxprofile(delta):
    R,weights,pref,adj,expected = core(delta)
    bad = -10**30
    def visit(v,parent):
        children = [(w,visit(w,v)) for w in adj[v] if w != parent]
        out = {}
        for s in (-1,0,1):
            a = [bad]*(R+1)
            a[int(s==0)] = weights[v] if s in (0,pref[v]) else 0
            for w,child in children:
                b = [max(child[t][i] for t in (-1,0,1) if legal(pref,v,s,t)) for i in range(R+1)]
                c = [bad]*(R+1)
                for i,x in enumerate(a):
                    if x==bad: continue
                    for j,y in enumerate(b[:R-i+1]):
                        if y!=bad: c[i+j]=max(c[i+j],x+y)
                a = c
            out[s] = a
        return out
    root=visit(0,-1)
    actual=[max(root[s][r] for s in (-1,0,1)) for r in range(R+1)]
    assert actual==expected,(delta,actual,expected)


def tail(delta, p):
    R,weights,pref,adj,expected = core(delta)
    def mul(a,b):
        c=[0]*(R+1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b[:R-i+1]):
                    c[i+j]+=x*y
        return c
    def visit(v,parent):
        children=[(w,visit(w,v)) for w in adj[v] if w!=parent]
        out={}
        m=p*weights[v]
        for s in (-1,0,1):
            q=2 if s in (0,pref[v]) else 1
            a=[comb(m,j)*q**(m-j) if j<=m else 0 for j in range(R+1)]
            if s==0: a=[0]+a[:-1]
            for w,child in children:
                b=[sum(child[t][i] for t in (-1,0,1) if legal(pref,v,s,t)) for i in range(R+1)]
                a=mul(a,b)
            out[s]=a
        return out
    root=visit(0,-1)
    S=[sum(root[s][r] for s in (-1,0,1)) for r in range(R+1)]
    N=len(weights)+p*sum(weights)
    for r in range(R+1):
        assert 2**(p*expected[r])<=S[r]<=N**r*2**(len(weights)+p*expected[r])
    for r,sign in enumerate(delta,1):
        gap=S[r-1]*S[r+1]-S[r]**2
        assert gap*sign>0,(delta,p,r)
    return 2*N


if __name__=='__main__':
    count=0
    for K in range(1,8):
        for delta in product((-1,1), repeat=K):
            maxprofile(delta);count+=1
    for K in (8,12,20,40):
        for delta in ((1,)*K,(-1,)*K,tuple((-1)**i for i in range(K))):
            maxprofile(delta);count+=1
    print('Exact max-plus profiles:',count,'PASS',flush=True)
    # Conservative theorem scales; all integer coefficient arithmetic.
    for K in range(1,4):
        R=K+1; L=(2*R-1).bit_length();p=32*R*L
        for delta in product((-1,1),repeat=K):
            n=tail(delta,p)
            print('K',K,'pattern',delta,'order',n,'PASS',flush=True)
