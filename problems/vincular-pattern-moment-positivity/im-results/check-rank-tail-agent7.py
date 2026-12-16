#!/usr/bin/env python3
"""Exact finite-head certificate for Class 1 x>=144/49.
Requires numpy only for proposing factors; acceptance is exact integer arithmetic.
"""
from fractions import Fraction as Q
from functools import lru_cache
import numpy as np

S=10**16
B=10**8
N=48
T=Q(7,12)
R=Q(10,29)

def ceildiv(x,y):
    return -(-x//y)

def analytic_checks():
    assert 1+R+7*R**2+15*R**3<3
    assert 1+5*R<3
    v=R**3*(4-3*R)/(1-R)**2
    assert 0<v<1 and 3/(1-v)<5
    assert R/(1-R)**2<1
    assert 5+15*R/(1-R)<13
    assert 13*R+15*R**2/(2*(1-R))<6
    assert 6*(1/(1-R)+R/(2*(1-R)**2))<12
    assert 28*16*R**14<Q(1,6000)
    assert 1+2*(T+T**4/(1-T**5))<3
    assert 4*T**3<1
    assert 1-2*T+2*T**4-2*T**9/(1-T**7)>Q(1,25)
    assert 5/T<9
    assert Q(25,16)*T**9<Q(1,50)
    assert sum(d*d*T**(d*d) for d in range(1,4))+16*T**16/(1-Q(1,50))<Q(6,5)
    assert Q(39,1000)-Q(27,1600)>0

@lru_cache(maxsize=None)
def head_bounds(t):
    a,b=t.numerator,t.denominator
    pmax=max((N-1)**2,4*N)
    lp=[S];up=[S]
    for _ in range(pmax):
        lp.append(lp[-1]*a//b)
        up.append(ceildiv(up[-1]*a,b))
    l=[S];u=[S]
    al=[S,S];au=[S,S]
    for n in range(1,2*N):
        lprod=[lp[2*d]*l[d]//S for d in range(n)]
        uprod=[ceildiv(up[2*d]*u[d],S) for d in range(n)]
        ls=sum(lprod);us=sum(uprod);lpre=upre=0
        ln=[];un=[]
        for e in range(n+1):
            ln.append(ls+lp[2*(n-1)]*lpre//S)
            un.append(us+ceildiv(up[2*(n-1)]*upre,S))
            if e<n:
                ls-=lprod[e];us-=uprod[e]
                lpre+=l[e];upre+=u[e]
        l,u=ln,un
        al.append(sum(l));au.append(sum(u))
    res=[]
    for s in (0,1):
        low=[];high=[]
        for i in range(N):
            rowl=[];rowu=[]
            for j in range(N):
                if s==0 and i==j==0:
                    rowl.append(S);rowu.append(S);continue
                k=(i-j)**2-(1 if s==0 and min(i,j)==0 else 0)
                rowl.append(al[i+j+s]*lp[k]//S)
                rowu.append(ceildiv(au[i+j+s]*up[k],S))
            low.append(rowl);high.append(rowu)
        res.append((low,high))
    return res

def cert_factor(low,shift):
    # Floating factor is only a proposal. Exact residual check below is decisive.
    mat=np.array(low,dtype=float)/S
    mat[np.diag_indices(N)]-=shift/S
    try:
        f=np.linalg.cholesky(mat)
    except np.linalg.LinAlgError:
        return False
    f=[[int(round(y*B)) for y in row] for row in f.tolist()]
    assert S==B*B
    rowerr=[0]*N
    for i in range(N):
        for j in range(i+1):
            assert low[i][j]==low[j][i]
            e=abs(low[i][j]-(shift if i==j else 0)
                  -sum(f[i][k]*f[j][k] for k in range(j+1)))
            rowerr[i]+=e
            if j!=i:rowerr[j]+=e
    return max(rowerr)<=S//1000

def verify_interval(l,r):
    lh=head_bounds(l);rh=head_bounds(r)
    for s in (0,1):
        low=lh[s][0];high=rh[s][1]
        assert all(b>=a for x,y in zip(low,high) for a,b in zip(x,y))
        delta=max(sum(b-a for a,b in zip(x,y)) for x,y in zip(low,high))
        if not cert_factor(low,S//20+delta+S//1000):
            return False
    return True

def main():
    analytic_checks()
    stack=[(Q(0),T,0)]
    accepted=bisected=depth=0
    while stack:
        l,r,d=stack.pop()
        if verify_interval(l,r):
            accepted+=1;depth=max(depth,d)
        else:
            bisected+=1
            if d>=20:
                raise RuntimeError(("uncertified",l,r))
            m=(l+r)/2
            stack.extend([(m,r,d+1),(l,m,d+1)])
    print("PASS:",accepted,"certified intervals,",bisected,"bisections, depth",depth)

if __name__=="__main__":
    main()
