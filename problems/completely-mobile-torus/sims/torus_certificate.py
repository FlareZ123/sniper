#!/usr/bin/env python3
"""Exact certificate for completely mobile general position on thin tori.
Python 3; no dependencies. The affine tail and antipodal compression
are proved in the accompanying manuscript, not inferred from sampling.
"""
from itertools import combinations

def dist(a,b,s,t):
    x,y=abs(a[0]-b[0]),abs(a[1]-b[1])
    return min(x,s-x)+min(y,t-y)

def gp(S,s,t):
    if len(set(S))!=len(S): return False
    for a,b,c in combinations(S,3):
        x,y,z=dist(a,b,s,t),dist(a,c,s,t),dist(b,c,s,t)
        if 2*max(x,y,z)>=x+y+z:return False
    return True

DIR=((1,0),(-1,0),(0,1),(0,-1))
def move(S,i,d,s,t):
    a,b=DIR[d]; P=list(S);x,y=P[i];P[i]=((x+a)%s,(y+b)%t);return tuple(P)

def path(S,P,d,s,t):
    T=tuple(S); assert gp(T,s,t),(s,t,S)
    for i,j in P:
        T=move(T,i,j,s,t); assert gp(T,s,t),(s,t,S,P,i,j,T)
    dx,dy=DIR[d];assert T==tuple(((x+dx)%s,(y+dy)%t) for x,y in S)

def block(S,X,Y,s,t):
    path(S,[(int(i),0) for i in X],0,s,t)
    path(S,[(int(i),2) for i in Y],2,s,t)

for s,t,S,X,Y in [
 (3,3,[(0,0),(1,1),(2,2)],'210','210'),
 (4,3,[(0,0),(1,1),(2,2)],'210','210'),
 (5,3,[(0,0),(1,1),(2,0),(3,1)],'3210','3120'),
 (6,3,[(0,0),(1,1),(2,0),(4,1)],'2310','3120'),
 (6,4,[(0,0),(1,1),(2,0),(4,1)],'2310','3120'),
 (4,4,[(0,0),(1,1),(2,3),(3,2)],'3120','2130'),
 (5,4,[(0,0),(1,1),(2,3),(3,0),(4,2)],'10432','31420'),
 (5,5,[(0,0),(0,2),(1,1),(2,3),(3,1)],'43210','31420'),
 (6,5,[(0,0),(0,2),(1,1),(2,3),(4,1)],'34210','31420'),
]:block(S,X,Y,s,t)

S=[(0,0),(3,2),(5,0),(6,1),(7,2)]
path(S,[(i,0) for i in (0,1,4,3,2)],0,8,3)
path(S,[(0,0),(2,1),(0,2),(0,0),(2,0),(4,0),(4,2),(2,1),(0,1),(3,2),(1,1),(4,1),(2,2),(0,1),(3,1),(1,2),(1,0),(3,0),(2,0)],2,8,3)
S=[(0,0),(3,2),(6,1),(6,3),(7,2)]
path(S,[(i,0) for i in (0,1,4,2,3)],0,8,4)
path(S,[(0,0),(2,1),(3,1),(1,1),(3,1),(4,2),(2,0),(3,2),(1,0),(0,2),(4,0),(2,2),(3,0),(1,2),(3,0),(4,1),(0,1)],2,8,4)

for h in range(3,33):
    for e in (0,1):
        s=2*h+e
        if e or h>=5:
            x=[0,1,2,h+1,h+2] if e else [0,2,4,h+1,h+3]
            block(list(zip(x,[0,1,0,1,2])),'24310','10432',s,3)
            block(list(zip(x,[0,1,3,0,2])),'41302' if h==5 and not e else '41320','31420',s,4)
        if e or h>=4:
            x=[0,1,2,3,h+1,h+2]
            block(list(zip(x,[0,1,3,0,1,3])),'543210' if e else '352410','154320',s,5)
        block(list(zip([0,0,1,2,h+1],[0,2,1,4,1])),'43210' if e else '34210','14320',s,6)
        if e or h>=4:
            x=[0,0,1,2,h+1,h+2] if e else [0,0,2,3,h+1,h+2]
            block(list(zip(x,[0,2,1,4,5,1])),'035241' if h==4 and not e else '352410','154320',s,7)
print('All explicit translation blocks verified through h=32.')

def anchored(s,t,k):
    V=[(x,y) for x in range(s) for y in range(t)]
    n=len(V); D=[[dist(a,b,s,t) for b in V] for a in V]
    bad=[[0]*n for _ in range(n)]
    for a,b,c in combinations(range(n),3):
        x,y,z=D[a][b],D[a][c],D[b][c]
        if 2*max(x,y,z)==x+y+z:
            for i,j,l in [(a,b,c),(a,c,b),(b,c,a)]:bad[i][j]|=1<<l;bad[j][i]|=1<<l
    def rec(A,C):
        if len(A)==k:
            yield tuple(V[i] for i in A);return
        while C.bit_count()>=k-len(A):
            b=C&-C;C^=b;i=b.bit_length()-1
            E=C
            for j in A:E&=~bad[i][j]
            yield from rec(A+[i],E)
    yield from rec([0],((1<<n)-1)^1)

def axes(s,t,k):
    counts=[0]*4
    for S in anchored(s,t,k):
        m=0
        for i in range(k):
            for d in range(4):
                if gp(move(S,i,d,s,t),s,t):m|=1<<(d//2)
        counts[m]+=1
    return counts

for t in (3,6):
    for s in (4,6,8,10,12):
        c=axes(s,t,6); print(s,t,6,c); assert c[2]+c[3]==0
for s,t,k in [(4,3,4),(5,3,5),(6,4,5),(6,5,6)]:
    c=axes(s,t,k);print(s,t,k,c);assert c[3]==0
print('All upper certificates passed.')
