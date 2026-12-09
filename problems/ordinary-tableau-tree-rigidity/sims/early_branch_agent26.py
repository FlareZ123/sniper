#!/usr/bin/env python3
"""Exact diagnostics of the early scalar-census branch (no external packages)."""
from fractions import Fraction as F
from math import comb, factorial, gcd, isqrt, lcm
from collections import Counter
import argparse

def corners(gaps, mult):
    """Strict descending addable/removable contents for row-block parameters."""
    w = sum(gaps)
    h = 0
    x, y = [w], []
    for a, b in zip(gaps, mult):
        h += b
        y.append(w-h)
        w -= a
        x.append(w-h)
    assert all(x[i] > y[i] > x[i+1] for i in range(len(y)))
    return x, y

def moments(x, y, degree=8):
    S = [sum(a**k for a in x)-sum(b**k for b in y) for k in range(degree+1)]
    C = []
    for k in range(2,degree+1):
        num = S[k]-2*sum(comb(k,h)*C[k-h] for h in range(4,k+1,2))
        den = k*(k-1)
        assert num % den == 0
        C.append(num//den)
    m = [1]
    for k in range(1,degree+1):
        num = sum(S[i]*m[k-i] for i in range(1,k+1))
        assert num % k == 0
        m.append(num//k)
    return C,m

def arithmetic(C,k):
    n=C[0]; a=k+1; b=k+3; j=k+2
    H=2*a*n+a*a*(5*a+12)-a*(a+1)**2*(a+2)//12
    c=C[k]; d=H*c-2*C[j]
    step=lcm(factorial(j),factorial(2*k+4)//gcd(factorial(2*k+4),4*a*b*c))
    assert c % factorial(k)==0
    if not d:return 'fixed'
    if d % step:return 'factorial'
    A=C[2*k-2]; B=C[2*k]; E=C[2*k+2]
    assert A>0
    cp=C[j]+d
    if (A*cp-B*c)**2 > (A*C[2]-c*c)*(A*E-B*B):return 'projection'
    return 'possible'

def m8zero(n,B,u,Z,K):
    """8th transition moment with trace zero and beta3=K-Z^2."""
    X=Z-B; w=K-Z*Z
    J=((0,n,0,0),(1,B,u,0),(0,1,X,w),(0,0,1,-Z))
    row=[1,0,0,0]
    for _ in range(8):row=[sum(row[k]*J[k][j] for k in range(4)) for j in range(4)]
    return row[0]

def poly4(n,B,u,Z,K,t):
    """Monic characteristic polynomial, coefficient list low-to-high."""
    X=Z-B; w=K-Z*Z; Y=t-Z
    def step(P,Q,a,b):
        R=[-a*i for i in P]+[0]
        for i,x in enumerate(P):R[i+1]+=x
        for i,x in enumerate(Q):R[i]-=b*x
        return R
    A=[0,1]; D=step(A,[1],B,n); E=step(D,A,X,u); Q=step(E,D,Y,w)
    A=[-B,1]; D=step(A,[1],X,u); P=step(D,A,Y,w)
    return P,Q

def integer_roots(P,n):
    if any(F(a).denominator!=1 for a in P):return None
    p=[int(a) for a in P]
    roots=[]
    for x in range(-n,n+1):
        v=0
        for a in reversed(p):v=v*x+a
        if v==0:roots.append(x)
    return roots if len(roots)==len(p)-1 else None

def early(x,y, check_arithmetic=True):
    C,m=moments(x,y); n=C[0]; r=len(y)
    if C[1]==0:return 'late'
    if r<3:return 'two-corner'
    if n<8:return 'small'
    a=arithmetic(C,1)
    if a=='fixed':return a
    if check_arithmetic and a!='possible':return a
    B=F(m[3],n); u=F(m[4],n)-n-B*B
    assert u>0
    X=(F(m[5],n)-B**3-2*B*u-2*B*n)/u
    Z=X+B
    K=(F(m[6],n)-B**4-2*B*B*u-3*B*B*n-u*u-2*u*n-n*n)/u
    w=K-Z*Z
    assert w>0
    if r==3:
        t=sum(x)
        P,Q=poly4(n,B,u,Z,K,t)
        assert sorted(integer_roots(P,n))==sorted(y)
        assert sorted(integer_roots(Q,n))==sorted(x)
        assert m[8]==m8zero(n,B,u,Z,K)+n*u*w*t*t
    Zp=2*B*(3*n+83-B*B-u)/u-Z
    wp=K-Zp*Zp
    if wp<=0:return 'beta3'
    C3p=(4*n+82)*C[1]-C[3]
    m8p=m[8]+120*C[1]*(C3p-C[3])
    T2=(m8p-m8zero(n,B,u,Zp,K))/(n*u*wp)
    if r>=4:return 'moment8' if T2<=0 else 'possible'
    if T2<0 or T2.denominator!=1 or isqrt(T2.numerator)**2!=T2:
        return 'trace-square'
    t=isqrt(T2.numerator)
    for t in {t,-t}:
        P,Q=poly4(n,B,u,Zp,K,t)
        xx=integer_roots(Q,n); yy=integer_roots(P,n)
        if xx is not None and yy is not None and all(xx[i]<yy[i]<xx[i+1] for i in range(3)):
            return ('interlacing survivor',tuple(xx),tuple(yy))
    return 'integer-interlacing'

def three_corners(N):
    for b in range(1,N):
        for d in range(1,N):
            for f in range(1,N):
                if 3*b+2*d+f>N:break
                for c in range(1,(N-b-(b+d))//(b+d+f)+1):
                    for a2 in range(1,(N-c*(b+d+f)-b)//(b+d)+1):
                        for a1 in range(1,(N-c*(b+d+f)-a2*(b+d))//b+1):
                            yield corners((a1,a2,c),(b,d,f))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=48);args=ap.parse_args()
    ctr=Counter(); total=0
    for x,y in three_corners(args.max_n):
        result=early(x,y)
        ctr[result]+=1;total+=1
        if isinstance(result,tuple):print('SURVIVOR',x,y,result,flush=True)
    print('max_n',args.max_n,'three-corner shapes',total,dict(ctr),flush=True)
    assert not any(isinstance(k,tuple) for k in ctr)

if __name__=='__main__':main()
