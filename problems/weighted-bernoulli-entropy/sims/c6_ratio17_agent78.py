#!/usr/bin/env python3
"""Exact all-shift C6 omitted-pair certificate, n=17, p in [1/16,1/4]."""
from fractions import Fraction as F
from math import comb, gcd

N=17
D=(15,15)
P=(1,5)
def mul_lin(f, x):
    g=[0]*(len(f)+1)
    for i,a in enumerate(f):
        g[i]+=a*x[0]; g[i+1]+=a*x[1]
    return g

def mul_deg(f, x, d):
    for _ in range(d): f=mul_lin(f,x)
    return f

nodes=full=proper=skip=cols=0
def walk(f, labels, last, g):
    global nodes,full,proper,skip,cols
    nodes+=1
    n=len(labels)
    if n==N:
        assert [sum(f[z][i] for z in range(6)) for i in range(n+1)] == [comb(n,i)*16**(n-i)*20**i for i in range(n+1)]
        assert all(not any(f[z]) for z in range(6) if z%g)
        if g==1 and n-labels.count(3)<3:
            skip+=1; return
        if g==1:
            d,A,B=2,20,31;full+=1
        else:
            d,A,B=1,1,2;proper+=1
        left=[mul_deg(f[z],D,d) for z in range(0,6,g)]
        right=[mul_deg(f[z],P,d) for z in range(0,6,g)]
        for i in range(n+d+1):
            assert A*min(v[i] for v in left)>=B*max(v[i] for v in right),(labels,i,g)
            cols+=1
        return
    for a in range(last,6):
        g1=[]
        for z in range(6):
            x=mul_lin(f[z],D);y=mul_lin(f[(z-a)%6],P)
            g1.append([u+v for u,v in zip(x,y)])
        walk(g1,labels+(a,),a,gcd(g,a))
walk([[1]]+[[0] for _ in range(5)],(),1,6)
assert nodes==comb(N+5,5) and full+proper+skip==comb(N+4,4)
assert proper==N+2 and skip==14
assert cols==full*(N+3)+proper*(N+2)
n=N-1
f=[sum(comb(n,k)*15**(n-k) for k in range(z,n+1,6)) for z in range(6)]
assert 20*225*min(f)<31*max(f)
p=F(1,16);q=1-p;s=1-2*p;U=1-3*p*q
for k in (2,3,4):
    r=18-k
    bd=s**(2*r)/((1-s**(2*r))**2*U**k)*2*(r*k/((r-1)*p*q)+9*s*s*k*(k-1)/(32*r*(r-1)*(p*q)**2))
    assert bd<F(2,3)*k*k
print('PASS',f'n={N}',f'nodes={nodes}',f'full={full}',f'proper={proper}',f'skipped={skip}',f'columns={cols}',f'n16_negative={20*225*min(f)-31*max(f)}', 'sparse_n18_PASS')
