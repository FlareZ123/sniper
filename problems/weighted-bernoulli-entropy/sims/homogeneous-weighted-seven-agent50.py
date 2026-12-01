#!/usr/bin/env python3
"""Exact certificates for the weighted homogeneous fibre-size-seven theorem."""
from math import comb, factorial
from fractions import Fraction as F
import sys

def constants():
    assert 2*F(157,50)*F(2718,1000)*F(3,4)*(1+F(5,128))**2*F(269,1000)**2>1
    assert F(269,1000)+F(244,1000)==F(513,1000)
    assert sum(F(973,500)**i/factorial(i) for i in range(17))>7
    assert sum(F(7,10)**i/factorial(i) for i in range(6))>2
    assert F(513,1000)*F(973,500)==F(499149,500000)
    assert F(973,500)*F(46,100)+F(7,10)*(F(557,1000)-F(46,100))<F(499149,500000)
    assert F(49,50)<F(499149,500000)
    assert F(29,15625)>F(851,500000)

def large():
    D=2000;S=10**12;M=8
    LIMIT=513*S//1000
    def ceil(a,b):return (a+b-1)//b
    powD=[D**m for m in range(29)]
    fac=[factorial(j) for j in range(27)]
    sums=[[sum(i**m for i in range(j)) for m in range(M+1)] for j in range(27)]
    md=[powD[m+1]*m*(m+1)*100**m for m in range(1,M+1)]
    def exp_lower(A):
        z=S;v=S
        for i in range(1,61):
            z=z*A//(D*i);v+=z
        return v
    def ratio_upper(j,X,B):
        # X is the endpoint maximizing each coefficient; B bounds mu above.
        P=X;v=0
        for m in range(1,M+1):
            num=(m+1)*(j*P*D-sums[j][m]*powD[m+1])-m*P*X
            if num>0:v+=ceil(S*num,md[m-1])
            P*=X
        v+=ceil(S*j*B**(M+1),(D*100)**M*(M+1)*(D*100-B))
        assert 0<=v<S
        return S+v+ceil(3*v*v,2*(3*S-v))
    maxval=0;loc=None;count=0
    for A in range(D,20*D):
        B=A+1;left=[];right=[]
        for k in range(1,16):
            if k*D>A:break
            if A>=(k+1)*D and (A-(k+1)*D)**2>=(k+1)*D**2:continue
            if k!=1 and 100*(B-k*D)**2+B*B<100*k*D*D:continue
            left.append(k)
        if not left:continue
        for j in range((B+D-1)//D,27):
            if (j*D-B)**2<j*D*D:right.append(j)
        el=exp_lower(A)
        def bound(j,X,delta):
            pmf=ceil(S*S*B**j,powD[j]*fac[j]*el)
            r=ratio_upper(j,X,B)
            return ceil(delta*pmf*r,D*S)
        L=max(bound(k,A,B-k*D) for k in left)
        R=max([0]+[bound(j,B,j*D-A) for j in right])
        z=L+R
        assert z<=LIMIT,(A,left,right,z)
        count+=1
        if z>maxval:maxval,loc=z,A
    assert (count,maxval,loc)==(38000,510439898214,5050)
    print("large N small-left intervals",count,"max scaled",maxval,"location",loc)

def small(N0,N1):
    D=1000
    # Positive affine factor times binomial mass is log-concave in the index.
    def bestleft(N,A,B):
        l,r=1,A//D
        if r<l:return None
        Q=N*D-A
        while l<r:
            k=(l+r)//2
            if (B-(k+1)*D)*(N-k)*A >= (B-k*D)*(k+1)*Q:l=k+1
            else:r=k
        return l
    def bestright(N,A,B):
        l,r=(B+D-1)//D,N
        if l>r:return None
        Q=N*D-B
        while l<r:
            k=(l+r)//2
            if ((k+1)*D-A)*(N-k)*B >= (k*D-A)*(k+1)*Q:l=k+1
            else:r=k
        return l
    assert 1<=N0<=N1<=99
    mx=F(0);loc=None;cnt=0
    for N in range(N0,N1+1):
        den=(N*D)**N*D
        c=[comb(N,k) for k in range(N+1)]
        for A in range(N*D//2):
            B=A+1;L=0;R=0
            k=bestleft(N,A,B)
            if k is not None:L=(B-k*D)*c[k]*A**k*(N*D-A)**(N-k)
            j=bestright(N,A,B)
            if j is not None:R=(j*D-A)*c[j]*B**j*(N*D-B)**(N-j)
            num=L+R
            assert num*1000<=513*den,(N,A,k,j)
            cnt+=1
            if num*mx.denominator>mx.numerator*den:mx=F(num,den);loc=N,A,k,j
    assert cnt==sum(N*D//2 for N in range(N0,N1+1))
    print("small N",N0,N1,"intervals",cnt,"max approx",float(mx),"location",loc)
    if N1==99:
        assert F(5083,10000)<mx<F(5084,10000) and loc==(99,2512,1,4)

def endpoint():
    D=2000
    mx=F(0);loc=None;cnt=0
    for N in range(7,100):
        c=[comb(N,b) for b in range(1,4)];den=(N*D)**N*D
        for A in range(D,(2*N*D+N)//(N+1)):
            B=A+1;Q=N*D-A;z=Q**(N-3)
            L=(B-D)*N*B*z*Q**2
            for b,cb in enumerate(c,1):
                if b*D<=A:continue
                R=(b*D-A)*cb*B**b*z*Q**(3-b)
                num=L+R
                assert 100*num<=46*den,(N,A,b)
                cnt+=1
                if num*mx.denominator>mx.numerator*den:mx=F(num,den);loc=N,A,b
    assert cnt==351330 and F(4547,10000)<mx<F(4548,10000) and loc==(14,3733,3)
    print("finite endpoint checks",cnt)
    mx=F(0);loc=None;cnt=0
    for b in (2,3):
        for A in range(D,2*D):
            a=F(A,D);bb=F(A+1,D)
            v=((bb-1)*bb+(b-a)*bb**b/factorial(b))/sum(a**j/factorial(j) for j in range(13))
            assert v<=F(452,1000),(b,A,v)
            cnt+=1
            if v>mx:mx,loc=v,(b,A)
    assert cnt==4000 and F(4514,10000)<mx<F(4515,10000) and loc==(3,3999)
    assert F(452,1000)*F(1016,1000)<F(46,100)
    print("Poisson endpoint checks",cnt)
    mx=F(0);loc=None
    for n in range(5,8):
        for A in range(D//2):
            B=A+1;z=F(0)
            for k in range(1,n):
                def f(x):return (k-k*k)*D*D+2*k*(n-1)*D*x-n*(n-1)*x*x
                Fhi=max(0,f(A),f(B))
                if n*A<=k*D<=n*B:Fhi=max(Fhi,(k*(n-k)*D*D+n-1)//n)
                g=F(28,5*n) if k in (1,n-1) else F(973,500)
                z+=g*F(comb(n,k)*B**(k-1)*(D-A)**(n-k-1)*Fhi,D**n*n)
            assert z<F(49,50),(n,A,z)
            if z>mx:mx,loc=z,(n,A)
    assert F(9754,10000)<mx<F(9755,10000) and loc==(5,999)
    print("small n weighted checks",3000)

if __name__=="__main__":
    constants()
    cmd=sys.argv[1]
    if cmd=="large":large()
    elif cmd=="small":small(int(sys.argv[2]),int(sys.argv[3]))
    elif cmd=="endpoint":endpoint()
    else:raise ValueError(cmd)
