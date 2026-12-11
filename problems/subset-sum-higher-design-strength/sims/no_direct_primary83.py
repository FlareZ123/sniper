#!/usr/bin/env python3
"""Finite scalar remainder and exact C9^2 group check for no-direct-Cp theorem.
All larger ranges have analytic bounds; no empirical cutoff is used.
"""
from inactive_zero_scalar83 import C, values, PRIMES
from itertools import product


def scalar_remainder():
    n=0
    for p in PRIMES:
        for s in range(max(4,p),300):
            g=p**3
            while g<16*p*p*s:
                if s<=g-1:
                    for b in range(1+(s%2==0),p+1,2):
                        k=s*p+b
                        if k>=p*g-1: continue
                        B=C(2*g//p,s//p)
                        O,E=values(p,g,s,b)
                        R=(2*p*g*k+2*k*k)*B
                        for e in (-1,1):
                            assert abs(O+e*E)>R,(p,g,s,b,e,O+e*E,R)
                            n+=1
                g*=p
    assert n==172854
    return n


def finite81():
    dims=(2,9,9)
    pts=list(product(*(range(d) for d in dims)))
    N=len(pts);m=N//2
    idx={x:i for i,x in enumerate(pts)}
    sub=[[idx[tuple((x[i]-y[i])%dims[i] for i in range(3))] for x in pts] for y in pts]
    tested=0;positives=[]
    # GL_2(Z/9) orbits: primitive b and nonzero b divisible by 3.
    for a in (idx[1,1,0],idx[1,3,0]):
        U=[y for y in range(N) if y not in (0,a)]
        arr=[[0]*N for _ in range(m)]
        arr[0][0]=1
        for i,y in enumerate(U,1):
            sh=sub[y]
            for k in range(min(i,m-1),0,-1):
                prev,cur=arr[k-1],arr[k]
                for x in range(N):cur[x]+=prev[sh[x]]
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
                    assert k==m-1 and all((2*pts[x][i]+pts[a][i])%dims[i]==0 for i in (1,2)),(a,k,x,first)
                    assert first>0
                    positives.append((a,k,x))
    assert tested==12636 and len(positives)==4
    return tested,len(positives)


if __name__=='__main__':
    print('PASS scalar finite remainder:',scalar_remainder(),'exact signs')
    n,pos=finite81()
    print('PASS C2 x C9 x C9:',n,'normalized direction-size-target profiles;',pos,'centered middle positives')
