#!/usr/bin/env python3
"""Exact local slope and no-valley scalar certificate for 75 <= N <= 399."""
from fractions import Fraction as F

def add(*ps):
    z=[0]*max(map(len,ps))
    for p in ps:
        for i,c in enumerate(p):z[i]+=c
    return z
def sh(p,k=1):return [0]*k+p
def at(p,i):return p[i] if 0<=i<len(p) else 0
H=[[1],[1,1],[1,2]]
for L in range(3,400):H.append(add(H[L-1],sh(H[L-2]),sh(H[L-3],2)))
K=[[1],[1]]+[add(H[L-1],sh(H[L-2])) for L in range(2,400)]
alpha=F(7,3)
local_checks=0
for L in range(1,400):
    for p in (H[L],K[L]):
        assert all(c>0 for c in p)
        for j in range(len(p)-1):
            num=(j+1)*p[j+1]**2-(j+2)*p[j]*at(p,j+2)
            den=p[j]*p[j+1]
            assert 0<=3*num<=7*den,(L,j,p)
            local_checks+=1
def exp_lower(z,terms=12):
    assert z>=0
    t=s=F(1)
    for k in range(1,terms+1):
        t=t*z/k;s+=t
    return s
scalar_checks=0
worst=(F(0),0,0)
for n in range(75,400):
    for j in range(max(2,3*(n+2)//11-1),(n-5)//2+1):
        A=F((j+1)*(n-j-1),(j+2)*(n-j))
        B=F((j+2)*(n-j-2),(j+3)*(n-j-1))
        C=1+alpha*A*B
        b=2*C*(j+1)/((j-1)*(j+2))
        d=C/(j+2)
        lbar=(2-A*B-A)/2
        z=2-(d-lbar)/b
        ratio=4*b*b*B/(A*(1-B)*exp_lower(z))
        assert ratio<1,(n,j,ratio)
        scalar_checks+=1
        worst=max(worst,(ratio,n,j))
print('PASS',f'local_slope_inequalities={local_checks}',f'scalar_inequalities={scalar_checks}',f'worst_n={worst[1]}',f'worst_j={worst[2]}',f'worst_upper_bound={float(worst[0]):.12f}')
