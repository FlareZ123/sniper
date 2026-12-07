#!/usr/bin/env python3
"""Exact beta raw-derivative lattices; standard library, no numeric fitting."""
from fractions import Fraction as Q
from math import comb, lcm, prod
from collections import Counter
from itertools import combinations_with_replacement
import random

N=3

def mul(p,q,n=N):
    return [sum((p[i]*q[k-i] for i in range(k+1) if i<len(p) and k-i<len(q)),Q(0)) for k in range(n+1)]

def div(p,q,n=N):
    a=[]
    for k in range(n+1):
        a.append((p[k]-sum(q[i]*a[k-i] for i in range(1,k+1)))/q[0])
    return a

def moments(a,j):
    # E V^i, then E[(Y-1/3)^r] = E[(2/3-2V)^r]
    v=[[Q(1),Q(0),Q(0),Q(0)]]
    for i in range(2*N):
        inv=[Q((-a-2-i)**k,3**(k+1)) for k in range(N+1)]
        v.append(mul(v[-1],mul([Q(1),Q(j+1+i)],inv)))
    return [[sum(comb(r,i)*Q(2,3)**(r-i)*(-2)**i*v[i][k] for i in range(r+1)) for k in range(N+1)] for r in range(2*N+1)]

def taylor(rho):
    out=[Q(1),Q(3)]+[Q(0)]*(2*N-1)
    for l in rho:
        sig=(-1)**(l+1); t=2**l+sig
        p=[Q(3,2)**i*comb(l,i)*Q(2**(l-i)+sig*(-1)**i,t) if i<=l else Q(0) for i in range(2*N+1)]
        out=mul(out,p,2*N)
    return out

def pseries(a,j,w):
    cm=moments(a,j)
    for r in range(2*N+1):
        for k in range(N+1):
            assert (3**(r+k)*cm[r][k]).denominator==1
            if r>2*k: assert cm[r][k]==0
    return [sum(w[r]*cm[r][k] for r in range(2*N+1)) for k in range(N+1)]

def rseries(a,j):
    r=[Q(1)]+[Q(0)]*N
    for i in range(1,j+1):
        r=mul(r,mul([Q(1),Q(i)],[Q(i-a-1,2)**k for k in range(N+1)]))
    return r

def one(rho,e):
    counts=Counter(rho); t={l:2**l+(-1)**(l+1) for l in counts}; A=lcm(*t.values())
    B=[prod(t[l]**min(m,k) for l,m in counts.items()) for k in range(2*N+1)]
    assert all(B[k]%A==0 for k in range(1,2*N+1))
    w=taylor(rho)
    for r in range(2*N+1): assert (2**r*B[r]*w[r]).denominator==1
    a=e+4; K=Q(2,3)*w[1]; H=e+1+2*K; Hp=A*H
    assert Hp.denominator==1
    P={j:pseries(a,j,w) for j in (0,1,2,e,e+3)}
    R={j:mul(rseries(a,j),P[j]) for j in P}
    for j in P:
        cm=moments(a,j); cm0=moments(a,0)
        for k in range(1,N+1):
            assert cm[2*k][k]==cm0[2*k][k]
            assert (2**(2*k)*3**(3*k)*B[2*k]*R[j][k]).denominator==1
    U=[P[0][k]-(R[1][k]+R[2][k])/2 for k in range(N+1)]
    V=[(8*R[e][k]+R[e+3][k])/9 for k in range(N+1)]
    assert U[0]==0 and U[1]==3*H/4 and V[0]==1
    for k in range(1,N+1):
        assert (2**(2*k+1)*3**(3*k)*B[2*k-1]*U[k]).denominator==1
        assert (2**(2*k)*3**(3*k+2)*B[2*k]*V[k]).denominator==1
    G=[4*U[k+1]/(3*H) for k in range(N)]
    assert G[0]==1
    c=G[1]-V[1]; L0=Q(2**(e+1),3)*H; Z=L0+c
    Q1=lcm(B[2],B[3]//A); Q2=lcm(B[4],B[5]//A)
    assert (2**5*3**7*Q1*Hp*Z).denominator==1
    # General second-correction identity using the direct normalized series.
    h2=G[2]-V[2]-c*V[1]
    D2=h2-c*c
    assert D2==G[2]-V[2]-c*G[1]
    # On an integer center, c=z-L0. Check lattice for every integer z,
    # rather than cherry-picking the rare cases where Z is integral.
    for z in (0,1,Z.numerator//Z.denominator,10**20+e):
        cz=z-L0
        assert (3*A*cz).denominator==1
        D2z=G[2]-V[2]-cz*G[1]
        assert (2**7*3**10*Q2*Hp*D2z).denominator==1
    # Independent quotient by P0 reproduces the original g/f coefficients.
    P0=P[0][:N]
    g=div(G,P0,N-1); f=div(V[:N],P0,N-1)
    assert g[1]-f[1]==c
    assert g[2]+g[1]*f[1]-g[1]**2-f[2]==D2
    return Z.denominator==1

def main():
    rng=random.Random(714107)
    cases=[()] + [r for n in range(1,5) for r in combinations_with_replacement(range(2,10),n)]
    cases += [tuple(rng.randrange(2,81) for _ in range(rng.randrange(1,40))) for _ in range(160)]
    cases += [(2,)*m+(l,)*k for m in (1,7,30) for l in (3,10,37,100,199) for k in (1,2,5)]
    integral=0
    for i,rho in enumerate(cases): integral+=one(rho,2+2*(i%20))
    print('PASS:',len(cases),'exact mixed tails; integer center cases',integral,'; raw beta and conditional second-correction grids')
if __name__=='__main__':main()
