#!/usr/bin/env python3
"""M=4 exact integer clique-count constraints; no external dependencies."""
from bisect import bisect_right
from functools import cache
from itertools import combinations
from collections import Counter
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 40
INF=10**9

@cache
def shadow(r,k):
    cap=10000 if k>2 else 3000
    seen=[set() for _ in range(k)]
    tab=[[0] for _ in range(k)]
    for n in range(k-1,128):
        faces=sorted(tuple(reversed(s)) for s in combinations(range(n),k-1)
                     if len({x%r for x in (*s,n)})==k)
        for rev in faces:
            face=tuple(reversed(rev))+(n,)
            for j in range(1,k):
                seen[j].update(combinations(face,j))
                tab[j].append(len(seen[j]))
            if len(tab[1])==cap+1:return tab
    raise AssertionError((r,k,cap))

def sh(r,k,m,j):
    t=shadow(r,k)[j]
    assert 0<=m<len(t),(r,k,m,j)
    return t[m]
def inv(r,k,x,j):
    t=shadow(r,k)[j]
    assert 0<=x<t[-1],(r,k,x,j,t[-1])
    return bisect_right(t,x)-1
@cache
def turan(r,n,k):
    a=[1]+[0]*k
    for i in range(r):
        for j in range(k,0,-1):a[j]+=((n+i)//r)*a[j-1]
    return a[k]
@cache
def triangles(r,d,e):
    if e==turan(r,d,2):return turan(r,d,3)
    a,w=divmod(2*e,d)
    return max(0,((d-w)*a*a+w*(a+1)*(a+1)-d*e+2)//3)
@cache
def lower(r,k,a,b):
    if not b:return 0
    j=k-2
    if b>inv(r,k-1,a,j):return INF
    if b<=inv(k-1,k-1,a,j):return 0
    v=max(sh(r,k-1,b,1),sh(r,k-2,a,1))
    ans=INF
    for l in range(1,j*a//v+1):
        lo=max(0,b-inv(r,k-1,a-l,j))
        hi=min(b,turan(r-1,l,2) if k==4 else inv(r-1,k-2,l,j-1))
        for x in range(hi,lo-1,-1):
            h=triangles(r-1,l,x) if k==4 else lower(r-1,k-1,l,x)
            if h<ans:ans=min(ans,h+lower(r,k,a-l,b-x))
    return ans

def candidates(N):
    P=inv(7,7,4*N-11,2)
    assert all(sh(7,7,p,6)>=4*p for p in range(1,86))
    print('P cap',P,flush=True)
    for n in range(7,N+1):
        for p in range(86,P+1):
            if sh(7,7,p,2)>4*n-11:continue
            for D in range(1,min(4*n-10,4*p-sh(7,7,p,6))+1):
                c=(1,n,4*n-10-D,6*n-20-4*D+p,4*n-15-6*D+4*p,n-4-4*D+6*p,4*p-D,p)
                if min(c)<0 or any(c[j]<sh(7,k,c[k],j) for k in range(2,8) for j in range(1,k)):continue
                yield c,D

def main():
    raw=Counter(); alive=Counter(); rejects=Counter()
    for c,D in candidates(N):
        raw[c[1]]+=1
        for k in range(4,8):
            L=lower(7,k,c[k-2],c[k-1])
            if L>c[k]:
                rejects[k]+=1
                break
        else:
            alive[c[1]]+=1
            print('ALIVE',c[1],c[7],D,c[2:7],flush=True)
    print('raw',sorted(raw.items()),'alive',sorted(alive.items()),'reject layers',sorted(rejects.items()),flush=True)
    if N==40:
        assert raw=={40:12} and not alive and rejects=={5:4,6:8}

def witness():
    edges=set(); offset=0
    def block(sizes):
        nonlocal offset
        parts=[]
        for size in sizes:
            parts.append(list(range(offset,offset+size)))
            offset+=size
        edges.update((u,v) for i in range(len(parts)) for j in range(i+1,len(parts))
                     for u in parts[i] for v in parts[j])
    block([1,2,2,2,3,3,4]); edges.remove((0,7)); edges.remove((7,13))
    block([1,1,1,3]); block([1,4,17]); block([1,1,1]); block([4,4]); edges.remove((51,55))
    assert offset==56
    adj=[set() for _ in range(64)]
    for u,v in edges: adj[u].add(v)
    c=[1,64]+[0]*7
    def walk(cand,k):
        for i,u in enumerate(cand):
            c[k+1]+=1
            walk([v for v in cand[i+1:] if v in adj[u]],k+1)
    for u in range(64):walk(sorted(adj[u]),1)
    assert c==[1,64,238,524,961,1180,760,192,0]
    from math import comb
    f=[1,60,-8,192]
    assert c[:8]==[sum(comb(4,j)*f[i-j] for j in range(5) if 0<=i-j<len(f)) for i in range(8)]
    assert sum(x*(-1)**i for i,x in enumerate(f))==-259
    print('PASS literal 64-vertex witness',c)

if __name__=='__main__':
    main(); witness()
