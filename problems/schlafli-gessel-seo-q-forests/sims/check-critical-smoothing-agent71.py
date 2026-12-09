"""Exact rational all-order certificate for Agent71's smoothing example."""
from fractions import Fraction as F
from math import prod
p,r,rho,M=F(1,4),F(5,8),F(3),F(1,4)
N=9
eta=F(1,10000)
J=32
lamlo=prod(1+rho*p**j for j in range(1,J+1))
lamhi=lamlo/(1-rho*p**(J+1)/(1-p))
C_hi=prod(1-r**(2*j) for j in range(1,J+1))
C_lo=C_hi*(1-r**(2*(J+1))/(1-r*r))
P_lo=prod(1-r**(2*j+1) for j in range(J))*(1-r**(2*J+1)/(1-r*r))
g=C_lo*P_lo**2
assert 0<C_lo<=C_hi and P_lo>0 and g>0 and 0<lamlo<=lamhi
G=[[r**((i-j)**2) for j in range(N)] for i in range(N)]
c=[F(1)]
for j in range(1,N):
    c.append(c[-1]*r**(2*j-1)/(1-r**(2*j)))
T=[[sum(c[k-i]*c[k-j] for k in range(max(i,j),N)) for j in range(N)] for i in range(N)]
def L(n,z):
    return M if n==0 else prod((1+rho*p**j+z*p**n for j in range(1,n)),start=F(1))
def ldl(A):
    A=[a[:] for a in A]
    piv=[]
    for k in range(len(A)):
        a=A[k][k]
        piv.append(a)
        if a<=0:
            break
        for i in range(k+1,len(A)):
            for j in range(k+1,i+1):
                A[i][j]-=A[i][k]*A[j][k]/a
                A[j][i]=A[i][j]
    return piv
assert (3*N+1)*p**N<F(1,2)
assert (3*(N+1)+1)*p < 3*N+1
assert (6*(N+1)+7)*p**2 < 6*N+7
ratio=r**7/p
assert ratio<1
row=1+2*sum(r**(d*d)/p**d for d in range(1,3))+2*r**9/p**3/(1-ratio)
assert row<20
err=40*lamhi*(6*N+7)*p**(2*N)
assert err<eta*lamlo*g
for z,ss in [(0,[1,2]),(3,[0,1,2])]:
    for s in ss:
        A=[[(1-eta)*lamlo*C_lo*T[i][j]+G[i][j]*(L(s+i+j,z)-lamhi) for j in range(N)] for i in range(N)]
        piv=ldl(A)
        assert len(piv)==N and min(piv)>0
        print("PASS infinite coercivity",z,s,N)
for z,s in [(0,0),(10,1)]:
    piv=ldl([[G[i][j]*L(s+i+j,z) for j in range(3)] for i in range(3)])
    assert len(piv)==3 and piv[0]>0 and piv[1]>0 and piv[2]<0
    print("PASS negative third pivot",z,s)
print("All exact checks passed.")
