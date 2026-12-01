#!/usr/bin/env python3
"""Exact replay of eight-vertex tuned-digit ports, recurrence, and correction selection."""
from math import isqrt
from itertools import product
import random
import sympy as sp
from verify_coupled_padding_agent2 import core, nt, digits, indicator

# Variant k: (input port, output port, 1^T K input).
BLOCKS={
 1:('03,12,14,15,16,23,25,27,34,45,46,57',24,
    [('2356','2357',2),('346','2357',1),('36','2357',-4),
     ('3','2357',7),('2347','2357',6),('124','2357',11)]),
 2:('13,15,16,17,24,25,26,37,45,46,56,67',16,
    [('1246','1456',2),('456','1456',3),('57','1456',4),
     ('7','1367',7),('0156','1456',10),('156','1456',9)])
}

def block(d,k):
    edges,T,variants=BLOCKS[d]
    u,v,b=variants[k]
    B=sp.eye(8)
    for e in edges.split(','):
        i,j=map(int,e);B[i,j]=B[j,i]=2
    K=B.inv()
    u=indicator(8,tuple(map(int,variants[k][0])))
    v=indicator(8,tuple(map(int,variants[k][1])))
    assert B.det()==1 and all(x.q==1 for x in K)
    assert (u.T*K*u)[0]==-k and (v.T*K*v)[0]==0
    assert (u.T*K*v)[0]==-1
    assert sum(K*u)==b and sum(K*v)==2*d
    assert 8-sum(K*sp.ones(8,1))==T
    return B,K,u,v

def increment(d,k,h):
    return 4*k*h*h+4*(BLOCKS[d][2][k][2]-2)*h

def fine_select(t,R):
    assert 0<=R<nt(t)-nt(t-1) and R%8==0
    if not R:return 0,[],0,'zero'
    a=32*(t-1);z=(R+a-1)//a+1
    ds=digits(z); P=a*z-8*ds.count(1)+16*ds.count(2)-R
    assert P>=0 and P%8==0 and P<=100*t
    ks=[0]*len(ds)
    if z<4*isqrt(t)+20 or t<10000:return z,ks,P,'small'
    eligible=[];h=0
    for i,d in enumerate(ds):
        if h>=100:
            vals=[increment(d,k,h) for k in range(6)]
            assert all(x<y for x,y in zip(vals,vals[1:]))
            if eligible:assert max(y-x for x,y in zip(vals,vals[1:]))<=eligible[-1][2][-1]
            eligible.append((i,h,vals))
            if h*h>=4*t:break
        h=2*h+2*d
    assert eligible and eligible[-1][1]**2>=4*t
    assert eligible[-1][2][-1]>=P
    for i,h,vals in reversed(eligible):
        k=max(j for j,val in enumerate(vals) if val<=P)
        ks[i]=k;P-=vals[k]
    assert 0<=P<=200000 and P%8==0
    return z,ks,P,'fine'

def correction(t,z,ks):
    ds=digits(z);h=T=0
    for d,k in zip(ds,ks):
        T+=BLOCKS[d][1]+8*h+increment(d,k,h)
        h=2*h+2*d
    assert h==2*z
    return (16*t-8)*h-T

def build(z,ks):
    B=K=port=None;h=T=0
    for d,k in zip(digits(z),ks):
        b,j,u,v=block(d,k);T+=BLOCKS[d][1]+8*h+increment(d,k,h);h=2*h+2*d
        if B is None:B,K,port=b,j,v;continue
        zz=K*port;size=B.rows
        assert (port.T*zz)[0]==0
        B=B.row_join(2*port*u.T).col_join((2*u*port.T).row_join(b))
        K=(K-4*k*zz*zz.T).row_join(-2*zz*u.T*j).col_join((-2*j*u*zz.T).row_join(j))
        port=sp.zeros(size,1).col_join(v)
    assert B*K==sp.eye(B.rows)
    assert (port.T*K*port)[0]==0 and sum(K*port)==h
    assert B.rows-sum(K*sp.ones(B.rows,1))==T
    return B,K,port

def main():
    for d,k in product((1,2),range(6)):block(d,k)
    rng=random.Random(23461201);count=0;fine=0;maxpad=0
    for t in (10000,10001,10003,20000,100000,10**6,10**9,10**18,10**50):
        gap=nt(t)-nt(t-1)
        samples=[0,8,gap-8]+[8*rng.randrange(gap//8) for _ in range(1000)]
        for R in samples:
            z,ks,P,mode=fine_select(t,R)
            if z:assert correction(t,z,ks)-P==R
            if mode=='fine':fine+=1;maxpad=max(maxpad,P)
            count+=1
    print('exact correction selections',count,'fine',fine,'max fine pad',maxpad)
    tests=0
    for t,z in [(2,9),(3,17),(5,30),(9,17),(7,51),(11,70)]:
        M,w,x=core(t);J=M.inv()
        for mode in (0,1,2):
            ks=[(i+mode)%6 for i in range(len(digits(z)))]
            B,K,v=build(z,ks);y=K*v
            full=M.row_join(2*w*v.T).col_join((2*v*w.T).row_join(B))
            inv=J.row_join(-2*x*y.T).col_join((-2*y*x.T).row_join(K))
            assert full*inv==sp.eye(full.rows)
            assert full.rows-sum(inv*sp.ones(full.rows,1))==nt(t)-1-correction(t,z,ks)
            tests+=1
    print('exact coupled nonisotropic inverses',tests)
if __name__=='__main__':main()
