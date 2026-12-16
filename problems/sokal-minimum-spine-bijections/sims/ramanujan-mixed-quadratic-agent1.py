#!/usr/bin/env python3
"""Exact finite residual and independent diagnostics for Agent1 mixed band."""
from itertools import combinations
from fractions import Fraction as Q
from math import comb

Z=(0,)*9; ONE=(1,)+(0,)*8

def mul(a,b):
    out=[0]*9
    for i in range(3):
        for j in range(3):
            v=a[3*i+j]
            if not v: continue
            for k in range(3-i):
                for l in range(3-j):
                    out[3*(i+k)+j+l]+=v*b[3*k+l]
    return tuple(out)

def add(a,b,sgn=1):return tuple(x+sgn*y for x,y in zip(a,b))

def determinant(rows):
    r=len(rows); dp={0:ONE}
    for i,row in enumerate(rows):
        nxt={}
        for mask,v in dp.items():
            for j in range(r):
                if mask>>j&1: continue
                k=mask|1<<j
                sgn=(-1)**((mask>>(j+1)).bit_count())
                nxt[k]=add(nxt.get(k,Z),mul(v,row[j]),sgn)
        dp=nxt
    return dp[(1<<r)-1]

def moment_polys(N):
    p=[(1,0,0)]; fs=[ONE]
    for n in range(1,N+1):
        g=[[0]*3 for _ in range(len(p)+1)]
        for j,v in enumerate(p):
            for k,c in enumerate(v):
                for d in range(min(j+1,2-k)+1):
                    g[j+1-d][k+d]+=comb(j+1,d)*c
        for i in range(len(g)-2,-1,-1):
            g[i]=[g[i][k]+(i+2)*g[i+1][k]for k in range(3)]
        p=g
        fs.append(tuple(c for row in (p+[[0]*3]*3)[:3]for c in row))
    return fs

def check_jacobi(fs):
    def zprod(a,b):return tuple(sum(a[i]*b[j-i]for i in range(j+1))for j in range(3))
    row=[(Q(1),Q(0),Q(0))]
    for n in range(len(fs)):
        assert row[0]==fs[n][:3],('Jacobi',n,row[0],fs[n][:3])
        nxt=[(Q(0),)*3 for _ in range(len(row)+1)]
        for i,v in enumerate(row):
            beta=(Q(2),Q(1),Q(0)) if i==0 else (Q(4*i+3),Q(4*i+3,3),Q(i,9))
            nxt[i]=add(nxt[i],zprod(v,beta))
            nxt[i+1]=add(nxt[i+1],v)
            if i:
                lam=2*i*(2*i+1)
                nxt[i-1]=add(nxt[i-1],zprod(v,(Q(lam),Q(2*lam,3),Q(lam,6))))
        row=nxt
    for n in range(2,len(fs)):
        m=fs[n][:3]; p=fs[n-1][:3]; pp=fs[n-2][:3]
        v1=(m[0]/Q(2),(m[1]-p[0])/Q(2),m[2]/Q(2)-p[1]/Q(2)-p[0]/Q(4))
        v2=(m[0]/Q(6)-p[0]/Q(3),m[1]/Q(6)-p[1]/Q(3)-p[0]/Q(2),m[2]/Q(6)-p[2]/Q(3)-p[1]/Q(2)-p[0]/Q(4)+2*pp[0]/Q(3))
        assert tuple(fs[n][3:6])==v1,(n,fs[n],v1)
        assert tuple(fs[n][6:9])==v2,(n,fs[n],v2)
    print('Jacobi moments and low-root identities',len(fs), 'PASS')

def check_cases(fs):
    for r,Nmax in ((2,36),(3,84),(4,49),(5,41),(6,38)):
        Mmax=Nmax-r*(r-1)//2-sum(range(1,r))
        count=0; low=None; arg=None
        for M in combinations(range(1,Mmax+1),r):
            if sum(M)+r*(r-1)//2>Nmax: continue
            D=determinant([[fs[i+j] for j in M]for i in range(r)])
            assert all(v>=0 for v in D),(r,M,D)
            if low is None or D[8]<low:low=D[8];arg=M
            count+=1
        print('finite r=%d N<=%d: %d patterns; min x^2 z^2=%d at %r; PASS'%(r,Nmax,count,low,arg),flush=True)

if __name__=='__main__':
    fs=moment_polys(84)
    check_jacobi(fs)
    check_cases(fs)
