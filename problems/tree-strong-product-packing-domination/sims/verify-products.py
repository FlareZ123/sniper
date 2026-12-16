#!/usr/bin/env python3
from itertools import product,combinations
from collections import deque

def double(d,a,b):
    g=[[1],[0]];groups=[]
    for i,k in enumerate((a,b)):
        ls=[]
        for _ in range(k):
            v=i
            for _ in range(d):
                w=len(g);g.append([v]);g[v].append(w);v=w
            ls.append(v)
        groups.append(ls)
    return g,groups

def dist(g):
    rows=[]
    for v in range(len(g)):
        D=[-1]*len(g);D[v]=0;todo=deque([v])
        while todo:
            x=todo.popleft()
            for y in g[x]:
                if D[y]<0:D[y]=D[x]+1;todo.append(y)
        rows.append(D)
    return rows

def check(g,h,S,d,p):
    D,E=dist(g),dist(h)
    assert len(S)==len(set(S))
    assert all(max(D[x][a],E[y][b])>p for (x,y),(a,b) in combinations(S,2))
    assert all(any(max(D[x][a],E[y][b])<=d for a,b in S) for x,y in product(range(len(g)),range(len(h))))

def exact(d,s,t):
    g,A=double(d,*s);h,B=double(d,*t)
    i=max(range(2),key=lambda j:s[j]);j=max(range(2),key=lambda k:t[k])
    best=list(product([i]+A[1-i],[j]+B[1-j]))
    for r0,r1,c0,c1 in product(range(-1,2),repeat=4):
        rr=[r0,r1];cc=[c0,c1]
        if any(rr[i]==j and cc[j]==i for i,j in product(range(2),repeat=2)):continue
        S=[]
        for i,j in product(range(2),repeat=2):
            if rr[i]==j:S.extend((x,j) for x in A[i])
            elif cc[j]==i:S.extend((i,y) for y in B[j])
            else:S.extend(product(A[i],B[j]))
        if len(S)<len(best):best=S
    check(g,h,best,d,d)
    return len(best)

if __name__=='__main__':
    count=0
    for d in range(1,7):
        for s,t in product(range(1,5),repeat=2):
            assert exact(d,(s,s),(t,t))==2*(s+t);count+=1
    for d in range(1,5):
        for a,b,c,e in product(range(1,4),repeat=4):
            assert exact(d,(a,b),(c,e))<=(1+min(a,b))*(1+min(c,e));count+=1
    for d in range(2,9):
        for p in range(1,d):
            h=[[v for v in (u-1,u+1) if 0<=v<p+2] for u in range(p+2)]
            for s in range(1,5):
                g,A=double(d,s,s);check(g,h,[(0,0),(1,p+1)],d,p);count+=1
    print('Checked',count,'explicit exact family/product constructions.')
