#!/usr/bin/env python3
"""Exact scalar base cases and independent projection diagnostics."""
from fractions import Fraction
from math import comb, factorial, prod

def H(n):
    return sum((Fraction(1,j) for j in range(1,n+1)),Fraction(0))

def check_scalar_bases():
    # P_m = m! E(m); D_m=(m!)^2 E^dup(m).
    # A_n and Z_n are both stored times (n!)^3.
    degree=16
    P=[1]+[0]*degree
    D=P.copy()
    A=[0]*(degree+1)
    Z=A.copy()
    fact=1
    ac=zc=sc=0
    for n in range(2,1025):
        m=n-1
        P=[m*P[k]+(P[k-1] if k else 0) for k in range(degree+1)]
        # D is still at m-1, P has advanced to m.
        for k in range(degree+1):
            v=max(0,D[k]-(D[k-1] if k else 0))
            A[k]=n**3*A[k]+m*n*n*P[1]*v
            # Z increment = 2v / (((m-1)!)^2*m*(m+1));
            # after scaling by (n!)^3 the multiplier is 2*m*n*n*m!.
            Z[k]=n**3*Z[k]+2*m*n*n*(fact*m)*v
        fact*=m
        D=[m*m*D[k]+(2*m*D[k-1] if k>=1 else 0)+(D[k-2] if k>=2 else 0) for k in range(degree+1)]
        factor=n**3*fact**2
        for k in range(degree):
            rhs=(n-k-2)*P[k+1]*factor
            if n>=5:
                assert A[k]<=rhs, ('A',n,k)
                ac+=1
            if n>=7:
                assert 4*Z[k]<=rhs, ('Z',n,k)
                zc+=1
            if 9<=n<=11:
                assert 3*Z[k]<=2*P[k+1]*factor, ('Z small',n,k)
                sc+=1
    assert 2*H(1023)<16
    assert H(1023)>6
    print('scalar exact:',ac,'A bounds,',zc,'Z bounds,',sc,'small-rank Z bounds')

def check_budgets():
    for r in range(9,13):
        residual=Fraction(2*r,3) if r<=11 else Fraction(r*(r-2),4)
        total=Fraction(r*(r-1),2)-3
        spent=r-2+H(r-2)+3*H(3*r)+3+H(r-1)+residual
        assert total>=spent, (r,total-spent)
        print('budget',r,'gap',total-spent)

# Independent integer-evaluation checks of the projection identity. These are
# diagnostics, not the proof of the unbounded theorem.
C=lambda a,b: comb(a,b) if a>=b>=0 else 0
F=Fraction

def rising(x,n):
    return prod(range(x,x+n))

def laguerre(i,y):
    return [(-1)**(i-k)*C(i,k)*rising(y+k,i-k) for k in range(i+1)]

def boundary(x,n):
    return sum(factorial(q-1)*rising(x,n-q) for q in range(1,n+1))

def cross(r,i,s,x,bc):
    p=laguerre(r,x+s); q=laguerre(i,x+s+1)
    return F((-1)**(r-i+1)*sum(v*w*bc[s+j+k] for j,v in enumerate(p) for k,w in enumerate(q)),factorial(r)*factorial(i))

def weights(r,K,L):
    q=L-K
    d=[F(K*L,(r+1)*q)*(F(C(i,K-1),C(r,K-1))-F(C(i,L-1),C(r,L-1))) for i in range(r)]
    w=[(F((r+1-K)*C(i,L-2),C(r+1,L))-F((r+1-L)*C(i,K-2),C(r+1,K)))/q for i in range(r)]
    gamma=F(r+1-L,L)
    assert sum(d)==sum(w)==1 and min(d)>=0
    assert sum(max(-v,0) for v in w)<=1 and max(gamma*v for v in d)<=1
    assert all(w[i]==F(C(i,L-2),C(r,L-1))+gamma*(d[i]-(d[i+1] if i+1<r else 0)) for i in range(r))
    return d,w

def det(A):
    A=[list(row) for row in A]; n=len(A); prev=1; sign=1
    for k in range(n-1):
        if A[k][k]==0:
            j=next((j for j in range(k+1,n) if A[j][k]!=0),None)
            if j is None:return 0
            A[k],A[j]=A[j],A[k]; sign=-sign
        pivot=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=A[i][j]*pivot-A[i][k]*A[k][j]
                assert v%prev==0
                A[i][j]=v//prev
            A[i][k]=0
        prev=pivot
    return sign*A[-1][-1]

def check_projections():
    count=0
    for r in range(3,10):
        for s in (0,1,3,7):
            N=s+r
            for x in (1,2,5):
                R=[rising(x,n) for n in range(s+2*r+2)]
                Rprime=[sum(R[n]//(x+j) for j in range(n)) for n in range(len(R))]
                bc=[boundary(x,n) for n in range(len(R))]
                tangent=[n*R[n]+(1-x)*Rprime[n]-bc[n] for n in range(len(R))]
                G0=[cross(r,i,s,x,bc) for i in range(r)]
                G1=[cross(r,i,s+1,x,bc) for i in range(r)]
                diagonal=F(0)
                for i in range(r):
                    p=laguerre(i,x+s+2)
                    boundary_value=sum(v*w*bc[s+2+j+k] for j,v in enumerate(p) for k,w in enumerate(p))
                    h=factorial(i)*R[s+2+i]
                    hp=factorial(i)*Rprime[s+2+i]
                    diagonal+=F((s+2+2*i)*h+(1-x)*hp-boundary_value,h)
                for K in range(2,r):
                    for L in range(K+1,r+1):
                        d,w=weights(r,K,L)
                        M=[s+j for j in range(r+2) if j not in (K,L)]
                        A=[[R[i+j] for j in M] for i in range(r)]
                        D0=det(A)
                        direct=sum(det(A[:i]+[[tangent[i+j] for j in M]]+A[i+1:]) for i in range(r))
                        proper=-sum(F(s+j+1,x+s+j) for j in range(K))-sum(F(s+j+1,x+s+j) for j in range(L))+F(s+1,x+s)
                        predicted=diagonal+proper+F(factorial(r),R[N+1])*((x+N)*sum(v*g for v,g in zip(d,G0))+sum(v*g for v,g in zip(w,G1)))
                        assert F(direct,D0)==predicted, (r,s,x,K,L)
                        count+=1
    print('independent exact determinant/projection comparisons:',count)

if __name__=='__main__':
    check_scalar_bases()
    check_budgets()
    check_projections()
