#!/usr/bin/env python3
"""Exact weighted finite covariance separator; no numerical PSD premise."""
from fractions import Fraction
from math import isqrt
import argparse

def ellipse(R):
    A = 2*R*R
    assert R >= 1
    def weight(r,s):
        d = 2*r*r+s*s
        return (A-d)*(5*A-2*d) if d < A else 0
    return {(r,s):weight(r,s) for r in range(-R+1,R)
            for s in range(-isqrt(A-1-2*r*r),isqrt(A-1-2*r*r)+1)}

def correlations(F):
    W=sum(v*v for v in F.values())
    U=sum(v*F.get((r+1,s),0) for (r,s),v in F.items())
    V=sum(v*F.get((r,s+1),0) for (r,s),v in F.items())
    assert W > 0
    return W,U,V

def pell_ratio_below(x):
    assert x>0 and x*x>27
    a,b=26,5
    k=1
    while a>=b*x:
        a,b=26*a+135*b,5*a+26*b
        k+=1
    assert a*a-27*b*b==1 and a < b*x
    return a,b,k

def matmul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)]
            for row in A]

def check_small(F,a,b,tau):
    """Literal quotient matrix, congruence and trace, for modest support."""
    P=sorted(F)
    n=len(P)
    r0=min(r for r,s in P)
    s0=min(s for r,s in P)
    labels=[4**(r-r0)*6**(s-s0) for r,s in P]
    assert len(set(labels))==n
    M=[[0]*n for _ in P]
    for i,x in enumerate(labels):
        for j,y in enumerate(labels):
            ratio,rem=divmod(y,x)
            if rem==0: M[i][j]={4:2,6:4,9:-1}.get(ratio,0)
    for i,(r,s) in enumerate(P):
        for j,(u,v) in enumerate(P):
            assert M[i][j]=={(1,0):2,(0,1):4,(-1,2):-1}.get((u-r,v-s),0)
    K=max(r+s for r,s in P)-min(r+s for r,s in P)
    I=[[int(i==j) for j in range(n)] for i in range(n)]
    Q=[[a**K*x for x in row] for row in I]
    power=I
    for k in range(1,K+1):
        power=matmul(power,M)
        c=(-1)**k*a**(K-k)*b**k
        for i in range(n):
            for j in range(n):
                Q[i][j]+=c*(power[i][j]+power[j][i])
    assert not any(map(any,matmul(power,M)))
    H=[[a*I[i][j]+b*M[i][j] for j in range(n)] for i in range(n)]
    MtM=matmul(list(zip(*M)),M)
    congr=matmul(list(zip(*H)),matmul(Q,H))
    assert congr==[[a**K*(a*a*I[i][j]-b*b*MtM[i][j])
                   for j in range(n)] for i in range(n)]
    B=[[a*a*I[i][j]-b*b*MtM[i][j] for j in range(n)] for i in range(n)]
    prev=1
    for k in range(n):
        p=B[k][k]; assert p>0
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=p*B[i][j]-B[i][k]*B[k][j]
                B[i][j],rem=divmod(num,prev); assert rem==0
        prev=p
    trace=Fraction(0)
    for i,x in enumerate(labels):
        for j,y in enumerate(labels):
            q=F[P[i]]*Q[i][j]*F[P[j]]
            z,rem=divmod(max(x,y),min(x,y))
            if rem:
                assert q==0
            else:
                trace+=q*(1 if i==j else tau if z in (4,6) else 0)
    W,U,V=correlations(F)
    expected=a**K*W-2*a**(K-1)*b*tau*(2*U+4*V)
    assert trace==expected and trace<0
    return n,K,trace

def certify(R,tau,full=False):
    F=ellipse(R)
    W,U,V=correlations(F)
    x=2*tau*(2*U+4*V)/W
    assert x*x>27 and x>0, ("R is too small",R,tau)
    a,b,k=pell_ratio_below(x)
    scaled_gap=Fraction(a*W)-2*b*tau*(2*U+4*V)
    assert scaled_gap<0
    print("tau",tau,"R",R,"indices",len(F),"W,U,V",W,U,V,
          "Pell",a,b,k,"scaled_trace",scaled_gap)
    if full:
        assert len(F)<=100
        print("literal full matrix PASS",check_small(F,a,b,tau))

def rectangle_identity():
    for N in range(1,65):
        f=[j*(N+1-j) for j in range(1,N+1)]
        m=N+1
        W=sum(x*x for x in f)
        V=sum(x*y for x,y in zip(f,f[1:]))
        assert 30*W==m**5-m
        assert Fraction(W-V,W)==Fraction(5,m*m+1)

if __name__=="__main__":
    rectangle_identity()
    ap=argparse.ArgumentParser()
    ap.add_argument("--R",type=int)
    ap.add_argument("--tau",type=Fraction)
    ap.add_argument("--full",action="store_true")
    args=ap.parse_args()
    if args.R is None:
        for R,tau in [(3,Fraction(49,100)),(8,Fraction(11,25)),
                      (70,Fraction(4331,10000))]:
            certify(R,tau,full=(R==3))
    else:
        assert args.tau is not None
        certify(args.R,args.tau,args.full)
