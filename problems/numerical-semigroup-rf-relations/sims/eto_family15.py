#!/usr/bin/env python3
"""Independent exact RF determinant checks and rank-four Frobenius census."""
from itertools import product, combinations
from math import gcd
from heapq import heappop, heappush

def apery(g):
    m=min(g)
    a=[10**30]*m; a[0]=0; q=[(0,0)]
    while q:
        v,r=heappop(q)
        if a[r]!=v: continue
        for x in g:
            y=v+x; s=y%m
            if y<a[s]: a[s]=y; heappush(q,(y,s))
    return a

def facs(n,g):
    if n<0: return
    if not g:
        if n==0: yield ()
        return
    if len(g)==1:
        if n%g[0]==0: yield (n//g[0],)
        return
    for a in range(n//g[0]+1):
        for b in facs(n-a*g[0],g[1:]): yield (a,)+b

def rows(g,f):
    out=[]
    for i,x in enumerate(g):
        out.append([a[:i]+(-1,)+a[i:] for a in facs(f+x,g[:i]+g[i+1:])])
    return out

def det(A):
    n=len(A); a=[list(r) for r in A]; sign=1; prev=1
    for k in range(n-1):
        p=next((i for i in range(k,n) if a[i][k]),None)
        if p is None: return 0
        if p!=k: a[k],a[p]=a[p],a[k]; sign=-sign
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*a[k][k]-a[i][k]*a[k][j]
                assert x%prev==0
                a[i][j]=x//prev
            a[i][k]=0
        prev=a[k][k]
    return sign*a[-1][-1]

def check_family(a,b):
    assert a>=4 and a%2==0 and b>a+1 and gcd(a,b)==1
    g=(2*a,2*b,a*b-a-1,a*b-1)
    f=2*(a*b-a-b)
    assert max(apery(g))-min(g)==f
    assert all(not list(facs(x,g[:i]+g[i+1:])) for i,x in enumerate(g))
    r=rows(g,f)
    expected=[(-1,a-1,0,0),(b-1,-1,0,0),((b-3)//2,a//2-1,-1,1),((b-1)//2,a//2-1,1,-1)]
    assert r==[[x] for x in expected],(a,b,g,r,expected)
    assert det(expected)==0
    return g,f

def census(maxF=34):
    # Every generator <= F+m, else g-m>F gives reducibility.
    # Membership up to max generator is enough to test minimality; Dijkstra
    # computes exact Apery set, hence Frobenius number.
    found=[]; tested=0; by_f={}; by_singular={}
    for m in range(4,maxF+2):
        for tail in combinations(range(m+1,maxF+m+1),3):
            g=(m,)+tail
            if gcd(*g)!=1: continue
            # Increasing generators: a larger generator cannot contribute to a smaller one.
            if any(next(facs(g[i],g[:i]),None) is not None for i in range(1,4)): continue
            a=apery(g); f=max(a)-m
            if f>maxF: continue
            assert f>0
            tested+=1; by_f[f]=by_f.get(f,0)+1
            r=rows(g,f)
            assert all(r)
            target=-f
            vals=set()
            for M in product(*r):
                v=det(M)
                assert v%f==0
                vals.add(v)
                if v==target: break
            if target not in vals:
                found.append((f,g,sorted(vals),tuple(map(len,r))))
                if vals=={0}: by_singular[f]=by_singular.get(f,0)+1
    print('rank-four census',maxF,'tested',tested,'counts by F',sorted(by_f.items()))
    print('counterexamples',len(found),'by singular F',sorted(by_singular.items()))
    for x in sorted(found): print(x)
    return found

if __name__=='__main__':
    count=0
    for a in range(4,20,2):
        for b in range(a+3,70,2):
            if gcd(a,b)==1:
                check_family(a,b); count+=1
    print('parametric family test pairs',count)
    census()
