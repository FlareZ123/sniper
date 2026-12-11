#!/usr/bin/env python3
"""Exact scalar margins and full finite group tail for primitive directions.
The large-order proof uses inequalities, not a finite group cutoff.
"""
from math import comb
from itertools import product


def C(n,r):
    return comb(n,r) if 0<=r<=n else 0


def finite27():
    dims=(2,3,9)
    pts=list(product(*(range(d) for d in dims)))
    N=len(pts); m=N//2
    idx={x:i for i,x in enumerate(pts)}
    sub=[[idx[tuple((x[i]-y[i])%dims[i] for i in range(3))] for x in pts] for y in pts]
    tested=0; positives=[]
    for a in range(N):
        if pts[a][0]!=1 or pts[a][1:]==(0,0): continue
        U=[y for y in range(N) if y not in (0,a)]
        arr=[[0]*N for _ in range(m)]
        arr[0][0]=1
        for i,y in enumerate(U,1):
            sh=sub[y]
            for k in range(min(i,m-1),0,-1):
                prev,cur=arr[k-1],arr[k]
                for x in range(N): cur[x]+=prev[sh[x]]
        rp=[[0]*N for _ in range(N)]
        for k in range(1,m):
            for y in U:
                sh,prev,old=sub[y],arr[k-1],rp[y]
                rp[y]=[prev[sh[x]]-old[sh[x]] for x in range(N)]
            if k<4 or k%2:continue
            for x in range(N):
                tested+=1
                first=rp[U[0]][x]
                if all(rp[y][x]==first for y in U):
                    assert k==m-1 and all((2*pts[x][i]+pts[a][i])%dims[i]==0 for i in (1,2)), (a,k,x,first)
                    assert first>0
                    positives.append((a,k,x))
    assert len(positives)==52
    return tested,len(positives)


def margins():
    cases=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        g=p*p
        while g<=1000:
            if g>=25:
                for j in range(1,(g-1)//2):
                    A=C(g-2,j)-C(g-2,j-1)
                    D=C(2*g-3,2*j)-C(2*g-3,2*j-1)
                    B=C(2*g//p,2*j//p)
                    assert D>8*g*(2*j+1)*B
                    assert p*(p-1)//2*D-p*A > 2*p*p*g*(2*j+1)*B
                    cases+=1
            g*=p
    return cases


if __name__=='__main__':
    n,pos=finite27()
    print('PASS C2 x C3 x C9:',n,'direction-size-target profiles;',pos,'centered middle positives')
    print('PASS',margins(),'exact scalar margin diagnostics')
