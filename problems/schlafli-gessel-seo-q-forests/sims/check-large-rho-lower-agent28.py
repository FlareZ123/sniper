#!/usr/bin/env python3
"""Exact identities and dyadic Galerkin all-order positivity checks for q=2.

Approximate tail solutions are allowed: all certificate inequalities are
checked with integer/rational enclosures and the analytic tail gap.
"""
from fractions import Fraction as F
from math import isqrt
import argparse
import mpmath as mp
import numpy as np


def prod(seq):
    z=1
    for a in seq: z*=a
    return z


def qbin(q,n,k):
    return prod((q**(n-i)-1)/(q**(k-i)-1) for i in range(k))


def identities():
    ncases=0
    for q in map(F,['3/2','2','5/2','3']):
        for t in map(F,['1/32','1/3','1','7/3']):
            N=9
            s=[F(prod(1+t*q**i for i in range(1,n+1))) for n in range(2*N)]
            norms=[s[k]*t**k*q**(k*(k+1)//2)*prod(q**k-q**i for i in range(k)) for k in range(N)]
            A=[[s[i]/s[j]*qbin(q,i,j) if j<=i else F(0) for j in range(N)] for i in range(N)]
            B=[[s[i]/s[j]*(-1)**(i-j)*q**((i-j)*(i-j-1)//2)*qbin(q,i,j) if j<=i else F(0) for j in range(N)] for i in range(N)]
            for i in range(N):
                for j in range(N):
                    assert sum(A[i][k]*norms[k]*A[j][k] for k in range(N))==s[i+j]
                    assert sum(A[i][k]*B[k][j] for k in range(N))==int(i==j)
                    ncases+=2
    ns=0
    for q in map(F,['3/2','2','5/2']):
        for rho in map(F,['0','1/3','3','100']):
            for z in map(F,['0','1','9']):
                def h(n,z):return prod(z+rho*q**i+q**n for i in range(1,n))
                for s in range(1,7):
                    for n in range(8):
                        assert h(s+n,z)/h(s,z)==q**((s-1)*n)*h(n+1,q**(1-s)*z)*prod((z+rho*q**i+q**(s+n))/(z+rho*q**i+q**s) for i in range(1,s))
                        ns+=1
    print('Exact LDL/inverse identities:',ncases,'exact shift descent:',ns,flush=True)


def pd_fraction(M):
    M=[list(map(F,row)) for row in M]
    for i in range(len(M)):
        d=M[i][i]
        if d<=0:return False
        for j in range(i+1,len(M)):
            for k in range(j,len(M)):
                M[k][j]-=M[k][i]*M[j][i]/d
                M[j][k]=M[k][j]
    return True


def normsq(A):
    return sum(int(a)**2 for a in A.flat)


def certificate(B,L,extra,shifts=(0,1)):
    rho=1<<B;z=rho*(1<<L);K=1+rho
    bits=max(128,2*L*L+64);Q=1<<bits;r=F(2,3);gamma=F(1,1<<14)
    results=[]
    for s in shifts:
        m=max(1,(L+19-s+1)//2);N=m+extra;n=N-m
        P=[1]+[K*prod(z+rho*(1<<i)+(1<<k) for i in range(1,k)) for k in range(1,2*N+s+1)]
        # True normalized entries in [M_ij/Q,(M_ij+1)/Q].
        M=np.empty((N,N),dtype=object)
        for i in range(N):
            for j in range(i,N):
                M[i,j]=M[j,i]=isqrt(((P[s+i+j]*Q)**2)//(P[s+2*i]*P[s+2*j]))
        A=M[:m,:m];C=M[m:,:m];D=M[m:,m:]
        # Arbitrary approximate minimizer X. No floating point conclusion.
        with mp.workprec(bits+32):
            # Banded Cholesky only proposes a trial solution. The exact
            # residual below includes EVERY finite entry, so truncation
            # here cannot create a false certificate.
            width=min(n-1,max(16,2*isqrt(bits)+8))
            H=[[mp.mpf(0)]*(min(i,width)+1) for i in range(n)]
            for i in range(n):
                for j in range(max(0,i-width),i+1):
                    v=mp.mpf(int(D[i,j]))/Q
                    v-=sum(H[i][i-k]*H[j][j-k] for k in range(max(0,i-width,j-width),j))
                    H[i][i-j]=mp.sqrt(v) if i==j else v/H[j][0]
            Y=[[mp.mpf(0)]*m for _ in range(n)]
            for i in range(n):
                for j in range(m):
                    Y[i][j]=(mp.mpf(int(C[i,j]))/Q-sum(H[i][i-k]*Y[k][j] for k in range(max(0,i-width),i)))/H[i][0]
            Xf=[[mp.mpf(0)]*m for _ in range(n)]
            for i in reversed(range(n)):
                for j in range(m):
                    Xf[i][j]=(Y[i][j]-sum(H[k][k-i]*Xf[k][j] for k in range(i+1,min(n,i+width+1))))/H[i][0]
            X=np.array([[int(mp.nint(Xf[i][j]*Q)) for j in range(m)] for i in range(n)],dtype=object)
        Xnorm=F(normsq(X),Q*Q)
        S=A*Q**2-(C.T@X+X.T@C)*Q+X.T@D@X
        Serr=F(N,Q)*(1+Xnorm)
        R=C*Q-D@X
        finite=2*F(normsq(R),Q**4)+4*F(m*n,Q*Q)+4*F(n*n,Q*Q)*Xnorm
        # All rows after N: C_ji^2 <= r^((j-m)(j-m+1)/2),
        # D_jk <= r^floor((j-k)^2/2), row/column tail sum <=3.
        far=6*m*r**(extra*(extra+1)//2)+18*sum(r**((N-k)**2//2)*F(sum(int(x)**2 for x in X[k-m,:]),Q*Q) for k in range(m,N))
        err=Serr+(finite+far)/gamma
        lo=[[F(int(S[i,j]),Q**3)-(err if i==j else 0) for j in range(m)] for i in range(m)]
        ok=pd_fraction(lo)
        print(f'B={B} L={L} s={s} head={m} N={N} bits={bits} error_bound={float(err):.6g} certified={ok}',flush=True)
        results.append(ok)
    return all(results)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--B',type=int);p.add_argument('--L',type=int);p.add_argument('--extra',type=int,default=48);p.add_argument('--shift',type=int,choices=[0,1]);args=p.parse_args()
    if args.B is None:identities()
    else:raise SystemExit(0 if certificate(args.B,args.L,args.extra,(args.shift,) if args.shift is not None else (0,1)) else 1)
