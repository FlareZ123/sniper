#!/usr/bin/env python3
from skew_fourfront_agent5 import EDGES,trace

def graph(a,b,c):
    n=13+2*(a+b+c);A=[0]*n;paths={};nextv=13
    for u,v in EDGES:
        l={(0,8):a,(3,4):b,(2,12):c}.get((u,v),0)
        mid=list(range(nextv,nextv+2*l));nextv+=2*l
        paths[u,v]=mid
        path=[u]+mid+[v]
        for x,y in zip(path,path[1:]):A[x]|=1<<y;A[y]|=1<<x
    return A,paths[0,8],paths[3,4],paths[2,12]

def check(a,b,c):
    A,p,q,z=graph(a,b,c)
    expected=[[5],[1],[8]]+[[v] for v in p[::2][::-1]]+[[10]]+[[v] for v in q[1::2][::-1]]+[[3]]+[[u,v] for u,v in zip(z[::2],z[1::2][::-1])]+[[2,12]]+[[v] for v in q[::2]]+[[4],[0]]+[[v] for v in p[1::2]]+[[6],[11],[7]]
    slow=trace(A,[9]);fast=trace(A,[0])
    assert slow==list(map(frozenset,expected)),(a,b,c,slow)
    assert len(slow)==2*a+2*b+c+11
    assert len(fast)<=max(a+3,b+3,c+5)
    assert trace(A,[]) is None
    return len(slow),len(fast)

if __name__=='__main__':
    count=0
    for a in range(2,9):
        for b in range(2,9):
            for c in range(8):check(a,b,c);count+=1
    for T in range(5,151):
        L,t=check(T-3,T-3,T-5);count+=1
        assert L==5*T-6 and L-t>=4*T-6
    print(f'{count} exact fixed-one three-path certificates PASS')
