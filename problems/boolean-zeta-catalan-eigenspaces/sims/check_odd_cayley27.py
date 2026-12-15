#!/usr/bin/env python3
"""Exact regressions for the four odd-reversal Cayley/Hankel blocks.

No numerical eigenvalues. All calculations use integer/Fraction arithmetic.
The unbounded spectral assertion is proved in the companion manuscript.
"""
from fractions import Fraction as F
from math import comb, factorial as fac
import argparse
import json


def moments(last):
    # tau(z) = (sin(sqrt(z)/2)/(sqrt(z)/2))/cos(sqrt(z)/2).
    a = [F((-1)**j, 4**j*fac(2*j+1)) for j in range(last+1)]
    b = [F((-1)**j, 4**j*fac(2*j)) for j in range(last+1)]
    t = []
    for i in range(last+1):
        t.append(a[i]-sum((b[j]*t[i-j] for j in range(1,i+1)),F(0)))
    return t


def mm(A,B):
    return [[sum((a*b for a,b in zip(row,col)),F(0)) for col in zip(*B)] for row in A]


def tr(A):
    return list(map(list,zip(*A)))


def eye(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]


def moment(t,k):
    return t[k] if k>=0 else F(0)


def Hentry(m,i,j):
    return (comb(j,i) if i<=j else 0)+(comb(m-j,m-i) if i>=j else 0)


def literal_block(n,p):
    m=2*n+1
    eps=2*p-1
    # Coordinates are exactly coefficients of input-parity monomials.
    return [[F(Hentry(m,2*i+p,2*j+p)+eps*Hentry(m,2*i+p,m-2*j-p))
             for j in range(n+1)] for i in range(n+1)]


def cayley(n,p,t):
    m=2*n+1
    r=n+1-p
    return [[(-1)**(n+i+j)*F(fac(2*j+p),fac(m-2*i-p))*moment(t,i+j-r)
             for j in range(n+1)] for i in range(n+1)]


def check_cayley(n,p,t):
    H=literal_block(n,p)
    G=cayley(n,p,t)
    I=eye(n+1)
    left=mm([[H[i][j]+I[i][j] for j in range(n+1)] for i in range(n+1)],G)
    right=[[2*(H[i][j]-I[i][j]) for j in range(n+1)] for i in range(n+1)]
    assert left==right,('Cayley identity',n,p)


def pade_poly(j,delta):
    s=2*j+delta
    c=F(fac(s),fac(2*s))
    return [(-1)**(j-h)*c*F(fac(s+2*h+delta),fac(2*h+delta)*fac(2*j-2*h)) for h in range(j+1)]


def Fprod(i,a):
    return fac(i+a)//fac(i-a) if a<=i else 0


def dleg(i,a):
    return F(Fprod(i,a),2**a*fac(a))


def racah(n):
    # Rational, unnormalized Racah involution C W C = W^-1.
    C=[[sum(((-1)**a*F(fac(n-a)*Fprod(i,a)*Fprod(j,a),fac(n+a+1)*fac(a)**2)
             for a in range(min(i,j)+1)),F(0)) for j in range(n+1)] for i in range(n+1)]
    CW=[[C[i][j]*(2*j+1) for j in range(n+1)] for i in range(n+1)]
    ans=mm(CW,C)
    assert ans==[[F(i==j,2*i+1) for j in range(n+1)] for i in range(n+1)],('Racah',n)


def check_pade(j,delta,t):
    s=2*j+delta
    c=F(fac(s),fac(2*s))
    P=pade_poly(j,delta)
    assert P[-1]==1
    for a in range(j+1):
        val=sum((P[h]*t[h+a+delta] for h in range(j+1)),F(0))
        assert val==(c*c/F(2*s+1) if a==j else 0),('shifted moment',j,delta,a)
    for l in range(1-delta,j+1):
        val=sum((P[h]*t[h-l] for h in range(l,j+1)),F(0))
        derivative=delta+2*l-1
        expect=(-1)**(j+l)*2**(derivative+1)*c*dleg(s,derivative)
        assert val==expect,('Padé numerator',j,delta,l)


def positive_ldl(Q):
    A=[row[:] for row in Q]
    for i in range(len(A)):
        d=A[i][i]
        if d<=0:
            return False
        for j in range(i+1,len(A)):
            for k in range(i+1,len(A)):
                A[j][k]-=A[j][i]*A[i][k]/d
    return True


def schur(n,p,t):
    r=n+1-p
    h0=(r+1)//2
    K=n-h0
    delta=2*h0-r
    if K<0:
        return 0
    # Q in the high coefficients of the rescaled Hankel block.
    A={l:F(fac(n+1-delta-2*l),fac(n+delta+2*l)) for l in range(1-delta,K+1)}
    D=[F(fac(n-delta-2*h),fac(n+delta+2*h+1)) for h in range(K+1)]
    Q=[[t[h+j+delta]+sum((A[l]*moment(t,h-l)*moment(t,j-l) for l in A),F(0))-(D[h] if h==j else 0)
        for j in range(K+1)] for h in range(K+1)]
    # Independently build it in the Legendre coordinates of the Padé basis.
    P=[[pade_poly(j,delta)[h] if h<=j else F(0) for j in range(K+1)] for h in range(K+1)]
    Qp=mm(mm(tr(P),Q),P)
    L=[2*j+delta for j in range(K+1)]
    c=[(-1)**j*F(fac(s),fac(2*s)) for j,s in enumerate(L)]
    w=[F(4**a*fac(n-a),fac(n+a+1)) for a in range(n+1)]
    rhs=[[c[i]*c[j]*(F(i==j,2*L[i]+1)+sum(((-1 if a%2==delta else 4)*w[a]*dleg(L[i],a)*dleg(L[j],a)
            for a in range(n+1)),F(0))) for j in range(K+1)] for i in range(K+1)]
    assert Qp==rhs,('Schur congruence',n,p)
    if n:
        assert positive_ldl(Q),('positive Schur complement',n,p)
    else:
        assert Q==[[F(0)]],('m=1 exception',n,p)
    return K+1


def check_reciprocal(n,t):
    # Reverse the inverse of the positive block, using 1/tau.
    # The signed rational matrices differ from the symmetric ones by
    # the same binomial normalization and diagonal signs.
    m=2*n+1
    c=[F(1)]
    for a in range(1,n+1):
        c.append(-sum((t[j]*c[a-j] for j in range(1,a+1)),F(0)))
        assert 4*(1-4**a)*c[-1]==t[a-1],('cotangent identity',a)
    # Work with unsigned rational diagonal similarities of the Hankel forms.
    def U(p):
        return [[F(fac(2*j+p),fac(m-2*i-p))*moment(t,i+j-n-1+p)
                 for j in range(n+1)] for i in range(n+1)]
    # Reversed inverse of U(1) has denominator (m-2i)! after reversal;
    # its factorial weight is the same as U(0), with moments c_a.
    M=[[F(fac(2*j),fac(m-2*i))*moment(c,i+j-n) for j in range(n+1)] for i in range(n+1)]
    JMJ=[row[::-1] for row in M[::-1]]
    assert mm(U(1),JMJ)==eye(n+1),('reciprocal inverse',n)
    assert U(0)==[[4*(1-F(4)**(i+j-n))*M[i][j] for j in range(n+1)] for i in range(n+1)],('dyadic inverse relation',n)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=24)
    args=ap.parse_args()
    N=args.max_n
    t=moments(2*N+3)
    stats={'max_n':N,'max_degree':2*N+1,'cayley_blocks':0,'pade_polynomials':0,'racah_matrices':0,'schur_forms':0,'positive_pivots':0,'reciprocal_relations':0}
    for j in range(N+1):
        for delta in (0,1):
            check_pade(j,delta,t)
            stats['pade_polynomials']+=1
    for n in range(N+1):
        check_reciprocal(n,t)
        stats['reciprocal_relations']+=1
        racah(n)
        stats['racah_matrices']+=1
        for p in (0,1):
            check_cayley(n,p,t)
            stats['cayley_blocks']+=1
            k=schur(n,p,t)
            if k:
                stats['schur_forms']+=1
                if n:
                    stats['positive_pivots']+=k
    print(json.dumps(stats,sort_keys=True))

if __name__=='__main__':
    main()
