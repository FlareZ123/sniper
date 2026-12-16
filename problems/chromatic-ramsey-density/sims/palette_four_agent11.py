"""Exact direct check of the four-label palette construction.
Usage: python palette_four_agent11.py [max_k] (default 8). No dependencies.
"""
from itertools import combinations, product
from math import comb
import sys

def target_f(y):
    a,b=y
    return ((a+b)%3,(a-b)%3)

def target_g(x):
    a,b=x
    return ((2*(a+b))%3,(2*(a-b))%3)

def palette_family(k,t):
    groups=[[] for _ in range(k)]
    for p in combinations(range(k),t):
        groups[sum(p)%k].append(frozenset(p))
    P=max(groups,key=len)
    assert len(P)*k>=comb(k,t)
    assert all(len(p-q)>=2 and len(q-p)>=2 for p,q in combinations(P,2))
    return P

def signature(k,m,a):
    return tuple((2*a//3**(m-1-i))%3 for i in range(m))

def construction(k,t):
    P=palette_family(k,t)
    A=[tuple(sorted(set(range(k))-p)) for p in P]
    m=k-t;N=(3**m+1)//2
    V=[]
    for h,p in enumerate(P):
        for a in range(N):
            v=[3]*k
            for i,z in zip(A[h],signature(k,m,a)):v[i]=z
            V.append((h,a,tuple(v)))
    cross={}
    for h,l in combinations(range(len(P)),2):
        cross[h,l]=(tuple(sorted(P[l]-P[h]))[:2],tuple(sorted(P[h]-P[l]))[:2])
    def edge(u,v):
        h,a,x=u;l,b,y=v
        if h==l:
            d=(a-b)%N
            for i in A[h]:
                if N<3*d<2*N:return i
                d=(3*d)%N
            raise AssertionError('missing internal edge')
        if h>l:return edge(v,u)
        X,Y=cross[h,l];xf=tuple(x[i] for i in X);yf=tuple(y[j] for j in Y)
        for i,z in zip(X,target_f(yf)):
            if x[i]==z:return i
        for j,z in zip(Y,target_g(xf)):
            if y[j]==z:return j
        raise AssertionError('missing cross edge')
    return V,edge

def verify(k,t):
    V,edge=construction(k,t);n=len(V)
    assert len({v[2] for v in V})==n
    adj=[[0]*n for _ in range(k)]
    for i,j in combinations(range(n),2):
        c=edge(V[i],V[j]);assert 0<=c<k and V[i][2][c]!=V[j][2][c]
        assert not adj[c][i]&adj[c][j],(k,t,i,j,c)
        adj[c][i]|=1<<j;adj[c][j]|=1<<i
    return n,n*(n-1)//2

if __name__=='__main__':
    for x,y in product(product(range(3),repeat=2),repeat=2):
        assert any(a==b for a,b in zip(x,target_f(y))) or any(a==b for a,b in zip(y,target_g(x)))
    print('81 cross-gadget assignments PASS')
    total=0
    for k in range(1,int(sys.argv[1] if len(sys.argv)>1 else 8)+1):
        for t in range(k+1):
            n,pairs=verify(k,t);total+=pairs
            print(f'k={k} t={t} n={n} pairs={pairs} PASS',flush=True)
    print('TOTAL',total,'pair insertions with exact triangle and label checks')
