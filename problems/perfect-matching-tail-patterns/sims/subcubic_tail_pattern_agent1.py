#!/usr/bin/env python3
"""Exact max-plus and integer coefficient checks for the subcubic construction.
The all-K theorem is analytic; DP tests are independent checks of its formulas.
"""
from itertools import product
from functools import lru_cache


def core(delta):
    R=len(delta)+1; C=4*R*R; H=5*C
    assert R>=2 and all(x in (-1,1) for x in delta)
    g=[0,0]
    for x in delta: g.append(2*g[-1]-g[-2]+x)
    v=[C]+[C//2]*(R-1)
    split=[v[j]//(1 if j in (0,R-1) else 2) for j in range(R)]
    weights=[H]*R;pref=[1]*R;adj=[[] for _ in range(R)]
    indeg=[0]*R;outdeg=[0]*R
    def vertex(weight):
        n=len(weights);weights.append(weight);pref.append(-1)
        adj.append([]);indeg.append(0);outdeg.append(0)
        return n
    def arrow(a,b):
        adj[a].append((b,1));adj[b].append((a,-1))
        outdeg[a]+=1;indeg[b]+=1
    for j in range(1,R):
        left=vertex(split[j-1]);mid=vertex(C//2+g[j+1]-g[j]);right=vertex(split[j])
        arrow(j-1,left);arrow(left,mid);arrow(j,right);arrow(right,mid)
    assert len(weights)==4*R-3
    assert sum(map(len,adj))==2*(len(weights)-1)
    assert sum(weights)<=28*R**3
    for j in range(len(weights)):
        assert weights[j]>0
        assert indeg[j]+(pref[j]==1)<=2 and outdeg[j]+(pref[j]==-1)<=2
    return R,weights,pref,adj,[H*R+C*r+g[r] for r in range(R+1)]


def allowed(direction,s,t):
    return not (s==direction and t==-direction)


def maxprofile(delta):
    R,weights,pref,adj,expected=core(delta)
    bad=-10**30
    def visit(v,parent):
        children=[(a,b,visit(a,v)) for a,b in adj[v] if a!=parent]
        out={}
        for s in (-1,0,1):
            a=[bad]*(R+1);a[int(s==0)]=weights[v] if s in (0,pref[v]) else 0
            for u,di,ch in children:
                b=[max(ch[t][j] for t in (-1,0,1) if allowed(di,s,t)) for j in range(R+1)]
                c=[bad]*(R+1)
                for i,x in enumerate(a):
                    if x==bad:continue
                    for j,y in enumerate(b[:R-i+1]):
                        if y!=bad:c[i+j]=max(c[i+j],x+y)
                a=c
            out[s]=a
        return out
    root=visit(0,-1)
    assert [max(root[s][r] for s in (-1,0,1)) for r in range(R+1)]==expected


def tail(delta,p):
    R,weights,pref,adj,M=core(delta)
    def poly(*xs):return tuple(xs)+(0,)*(R+1-len(xs))
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def mul(a,b):
        c=[0]*(R+1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b[:R-i+1]):
                    if y:c[i+j]+=x*y
        return tuple(c)
    def matmul(a,b):
        return tuple(tuple(add(mul(a[i][0],b[0][j]),mul(a[i][1],b[1][j])) for j in range(2)) for i in range(2))
    @lru_cache(None)
    def comb(m):
        # [A_m,B_m] = T^m [1,1], A free; B forced parent sign.
        t=((poly(2,3,1),poly(1,1)),(poly(0,2,1),poly(1,1)))
        a=((poly(1),poly(0)),(poly(0),poly(1)))
        while m:
            if m&1:a=matmul(a,t)
            m//=2
            if m:t=matmul(t,t)
        return add(*a[0]),add(*a[1])
    def visit(v,parent):
        children=[(a,b,visit(a,v)) for a,b in adj[v] if a!=parent]
        out={};A,B=comb(p*weights[v])
        for s in (-1,0,1):
            a=A if s in (0,pref[v]) else B
            if s==0:a=(0,)+a[:-1]
            for u,di,ch in children:
                b=tuple(sum(ch[t][j] for t in (-1,0,1) if allowed(di,s,t)) for j in range(R+1))
                a=mul(a,b)
            out[s]=a
        return out
    root=visit(0,-1)
    S=[sum(root[s][r] for s in (-1,0,1)) for r in range(R+1)]
    N=len(weights)+2*p*sum(weights)
    for r in range(R+1):
        assert 2**(p*M[r])<=S[r]<=N**r*2**(2*len(weights)+r+p*M[r])
    for r,s in enumerate(delta,1): assert (S[r-1]*S[r+1]-S[r]**2)*s>0,(delta,p,r)
    return 2*N


if __name__=='__main__':
    checked=0
    for K in range(1,8):
        for delta in product((-1,1),repeat=K):maxprofile(delta);checked+=1
    for K in (8,12,20,40):
        for delta in ((1,)*K,(-1,)*K,tuple((-1)**i for i in range(K))):maxprofile(delta);checked+=1
    print('Exact subcubic core profiles',checked,'PASS',flush=True)
    for K in range(1,4):
        for delta in product((-1,1),repeat=K):
            # p=64 already adequate for these small tests; theorem bound larger.
            print('Exact coefficient signs',delta,'order',tail(delta,64),'PASS',flush=True)
