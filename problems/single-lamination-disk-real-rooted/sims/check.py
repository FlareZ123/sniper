#!/usr/bin/env python3
"""Exact polygon enumeration, shear-coordinate mutation and Newton tests."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations
from math import comb
import random

@lru_cache(None)
def triangles(a,b):
    if b-a<=1:return ((),)
    return tuple(((a,k,b),)+l+r for k in range(a+1,b) for l in triangles(a,k) for r in triangles(k,b))
def edge(a,b):return tuple(sorted((a,b)))
def sides(t):
    a,b,c=t;return (edge(a,b),edge(b,c),edge(c,a))
def edges_tri(T):
    E=defaultdict(list)
    for t in T:
        for e in sides(t):E[e].append(t)
    return E

def matrix(T):
    E=edges_tri(T);I=tuple(sorted(e for e,ts in E.items() if len(ts)==2));B={}
    for t in T:
        s=sides(t)
        for i in range(3):
            a,b=s[i],s[(i+1)%3];B[a,b]=B.get((a,b),0)+1;B[b,a]=B.get((b,a),0)-1
    return E,I,B

def extended(E,B,I,col):
    row=[]
    for eta in I:
        p=m=0
        for t in E[eta]:
            for e in sides(t):
                if e==eta:continue
                w=int(col[e[0]]!=col[e[1]])
                if B[e,eta]>0:p+=w
                else:m+=w
        assert (m-p)%2==0
        row.append((m-p)//2)
    return tuple(tuple(B.get((a,b),0) for b in I) for a in I)+(tuple(row),)

def add(a,b,sa=0,sb=0):
    z=[0]*max(len(a)+sa,len(b)+sb)
    for i,x in enumerate(a):z[i+sa]+=x
    for i,x in enumerate(b):z[i+sb]+=x
    return tuple(z)
def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return tuple(z)
def exactdiv(a,b):
    z=list(a);res=[0]*(len(a)-len(b)+1)
    for j in range(len(res)-1,-1,-1):
        v,rem=divmod(z[j+len(b)-1],b[-1]);assert rem==0
        res[j]=v
        for i,x in enumerate(b):z[i+j]-=v*x
    assert not any(z) and res[-1]!=0
    return tuple(res)
def mutate(M,X,k):
    n=len(X);P=[(1,),(1,)]
    for j,x in enumerate(X):
        b=M[j][k]
        if b:
            for _ in range(abs(b)):P[b<0]=mul(P[b<0],x)
    X=list(X);X[k]=exactdiv(add(*P,max(M[n][k],0),max(-M[n][k],0)),X[k])
    N=tuple(tuple(-M[i][j] if i==k or j==k else M[i][j]+max(M[i][k],0)*max(M[k][j],0)-max(-M[i][k],0)*max(-M[k][j],0) for j in range(n)) for i in range(n+1))
    return N,tuple(X)

def calc(T,n,col,s,mut=False):
    E,I,B=matrix(T);P={r:(1,) for r in range(n) if r!=s and edge(s,r) in E}
    cut=lambda a,b:int(col[a]!=col[b])
    visited={t for t in T if s in t};stack=list(visited);path={t:() for t in visited}
    while stack:
        t=stack.pop()
        for e in sides(t):
            if s in e:continue
            for u in E[e]:
                if u in visited:continue
                p,q=e;r=next(v for v in u if v not in e)
                assert p in P and q in P and r not in P
                e1=cut(s,r)+cut(p,q)-cut(s,p)-cut(q,r)
                e2=cut(s,r)+cut(p,q)-cut(s,q)-cut(p,r)
                assert e1 in (0,2) and e2 in (0,2)
                P[r]=add(P[p],P[q],e1//2,e2//2)
                path[u]=path[t]+(I.index(e),)
                if mut:
                    M=extended(E,B,I,col);X=((1,),)*len(I)
                    for k in path[u]:M,X=mutate(M,X,k)
                    assert X[path[u][-1]]==P[r],(T,col,s,r,X[path[u][-1]],P[r])
                visited.add(u);stack.append(u)
    assert len(P)==n-1
    return P

def newton(p):
    d=len(p)-1
    assert all(v>0 for v in p)
    for i in range(1,d):
        assert p[i]**2>p[i-1]*p[i+1]
        assert p[i]**2*comb(d,i-1)*comb(d,i+1)>=p[i-1]*p[i+1]*comb(d,i)**2

def rand_tri(a,b,rng):
    if b-a<=1:return ()
    k=rng.randrange(a+1,b)
    return ((a,k,b),)+rand_tri(a,k,rng)+rand_tri(k,b,rng)

def test():
    count=0;direct=0;largest=0
    for n in range(4,9):
        for T in triangles(0,n-1):
            for a,b in combinations(range(n),2):
                if not 2<=b-a<=n-2:continue
                col=[a<i<=b for i in range(n)]
                for s in range(n):
                    P=calc(T,n,col,s,mut=n<=7)
                    for r,p in P.items():
                        newton(p);largest=max(largest,len(p)-1);count+=1
                        if n<=7:direct+=1
        print('exhaustive through',n,'polynomials',count,'independent mutation (including initial edges)',direct,'maxdeg',largest)
    rng=random.Random(16120602)
    for _ in range(1500):
        n=rng.randrange(9,65);T=rand_tri(0,n-1,rng)
        a,b=rng.choice([(a,b) for a,b in combinations(range(n),2) if 2<=b-a<=n-2]);col=[a<i<=b for i in range(n)]
        P=calc(T,n,col,rng.randrange(n),mut=False)
        for p in P.values():newton(p);count+=1;largest=max(largest,len(p)-1)
    print('including random',count,'maxdeg',largest)

    B0=((0,-1,0,0,0),(1,0,-1,0,0),(0,1,0,1,0),(0,0,-1,0,-1),(0,0,0,1,0),(-1,0,1,-1,1))
    B1=((0,-1,0,0,0),(1,0,1,0,0),(0,-1,0,1,0),(0,0,-1,0,1),(0,0,0,-1,0),(-1,1,0,-1,0))
    for target,printed in [(B0,(2,2,2)),(B1,(1,2,4,2))]:
        matches=0;polys=set()
        for T in triangles(0,7):
            E,I,B=matrix(T)
            for perm in permutations(I):
                if tuple(tuple(B.get((a,b),0) for b in perm) for a in perm)!=target[:-1]:continue
                for a,b in combinations(range(8),2):
                    if not 2<=b-a<=6:continue
                    col=[a<i<=b for i in range(8)]
                    if extended(E,B,perm,col)!=target:continue
                    matches+=1
                    for s in range(8):polys.update(calc(T,8,col,s,mut=True).values())
        assert matches==8 and printed not in polys
        print('printed-matrix check',target[-1],matches,'all polynomials',sorted(polys),'printed',printed,'absent')
if __name__=='__main__':test()
