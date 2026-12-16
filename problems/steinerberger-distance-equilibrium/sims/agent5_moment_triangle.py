#!/usr/bin/env python3
"""Certified Radon-moment upper bounds for circumradius-one equilateral triangle.
Uses exact interval arithmetic and Laurent/polynomial routines in agent5_moment_square.py.
"""
from agent5_moment_square import I, Q, S, BITS, add, scale, mul, shift, legendre
from math import comb,isqrt
import argparse

def power(p,n):
    z={0:Q(1)}
    for _ in range(n):z=mul(z,p)
    return z

def certified(N):
    # v = cot(theta+pi/3)/sqrt(3) in [0,1/3].
    # J_l = sqrt(3)*integral v^(2l)/(1+3v^2)^(3/2) dv.
    M=BITS//2+32
    ln3=sum((I(Q(1,(1<<(2*n))*(2*n+1))) for n in range(M)),I(0))
    ln3=ln3+I(0,Q(4,3*(1<<(2*M))*(2*M+1)))
    J=[I(Q(1,2)),(ln3-I(1))/6]
    for l in range(2,N+1):
        J.append((I(Q(1,2*3**(2*l-2)))-J[-1]*(2*l-1))/(6*(l-1)))
    # A homogeneous D3 invariant of degree j has basis (x²+y²)^a Re(z³)^b.
    idx=[(j,a,b) for j in range(1,N+1) for b in range(j//3+1) if (j-3*b)%2==0 for a in [(j-3*b)//2]]
    radial={0:Q(4,3),2:Q(4)}; cubic={1:Q(8),3:Q(-8)}
    base=[mul(power(radial,a),power(cubic,b)) for j,a,b in idx]
    nvar=len(idx); G=[[I(0) for _ in range(nvar+1)] for _ in range(nvar+1)]
    for n in range(N):
        coeff={k+1:q/(k+1) for k,q in legendre(n).items()}
        P=[]
        for (j,a,b),B in zip(idx,base):
            v={}
            for k,c in coeff.items():
                if j<=k:v=add(v,scale(shift(B,k-j),-c*comb(k,j)*(-1)**(k-j)))
            P.append(v)
        constant={}
        for k,c in coeff.items():
            constant=add(constant,{0:c if k%2==0 else Q(0),k:-c*(-1)**k})
        P.append(constant)
        for i in range(nvar+1):
            if not P[i]:continue
            for j in range(i,nvar+1):
                if not P[j]:continue
                poly=mul(P[i],P[j]);assert all(l%2==0 for l in poly)
                G[i][j]=G[i][j]+sum((J[l//2]*q for l,q in poly.items()),I(0))*Q(3*(2*n+1),2)
    for i in range(nvar):
        pivot=G[i][i];assert pivot.l>0,(N,i,pivot)
        for j in range(i+1,nvar+1):
            for k in range(j,nvar+1):G[j][k]=G[j][k]-G[i][j]*G[i][k]/pivot
    rt3=I(isqrt(3*S*S),isqrt(3*S*S)+1,True)
    return nvar,G[-1][-1]*rt3,(I(Q(3,4))-G[-1][-1])*rt3

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-degree',type=int,default=16);a=p.parse_args()
    for n in range(1,a.max_degree+1):
        m,g,u=certified(n);D=10**12;up=-((-u.h*D)//S)
        print(f'degree={n:2d} variables={m:3d} gap={g} upper <= {up//D}.{up%D:012d}',flush=True)
if __name__=='__main__':main()
