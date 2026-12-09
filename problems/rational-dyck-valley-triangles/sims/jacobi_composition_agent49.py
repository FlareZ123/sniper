"""Exact rational certificate: all-multiplicity Jacobi composition bound.
Python 3 standard library only. All divisions in the finite majorant round UP.
"""
from fractions import Fraction as F
from math import gcd, isqrt, factorial

Q = 10**12
N = 216

def ceildiv(a,b):
    return (a+b-1)//b

def ceilroot3(a,b):
    # smallest integer x with b*x^3 >= a
    lo,hi=0,1
    while b*hi**3<a: hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if b*m**3>=a:hi=m
        else:lo=m
    return hi if a else 0

def ceilroot2(a,b):
    x=isqrt(a//b)
    return x if b*x*x>=a else x+1

# Old frontier: identical exact rational guards to Sonin checker.
def old(a,c):
    M=a*c*(a*a-c*c); B=F(2,a+c)
    T=F(2,11) if c==1 else F(19,100)
    if c>=2 and F(1024,M)<=T**3:return True
    H=F(0)
    for R in range(1,10):
        H+=F(1,R)
        d=T-B*(H-(F(2,5) if c==1 else 0))
        if d>0 and F(432,M*R)<=d**3:return True
    return False

# Precompute scale-Q upper bounds for (n/r)^(3/2).
ratio=[[0]*(N+1) for _ in range(N+1)]
for r in range(1,N+1):
    for n in range(r+1,N+1):
        ratio[r][n]=ceilroot2(Q*Q*n**3,r**3)

def expupper(s):
    assert 0<=s<14
    return sum(s**j/factorial(j) for j in range(13)) + (s**13/factorial(13))/(1-s/14)

def certify(a,c):
    M=a*c*(a*a-c*c); B=F(2,a+c)
    D=F(51,35) if c>=2 else F(11,7)
    A=F(ceilroot3(16*Q**3,M),Q)
    w=[0]+[min(ceildiv(2*Q,(a+c)*r),ceilroot3(16*Q**3,M*r**4)) for r in range(1,N+1)]
    if c==1:
        w[1]=ceildiv(6*Q,5*(a+1))
        assert (F(3,5)*B)**3<=F(16,M)
    S=F(sum(w),Q)+3*A/6
    if S>=14:return False,None,None
    X=expupper(S)
    tail=D*(X-1+F(3,2)*A/6*X*(S*S+5*S+4))
    if tail>=1:return False,None,tail
    f=[0]*(N+1);f[0]=Q
    err=[0]*(N+1)
    for r in range(1,N+1):
        q=[0]*(N+1);v=Q
        for k in range(1,N//r+1):
            if k>1:v=ceildiv(v*w[r],Q*k)
            offset=k*r
            for i in range(N+1-offset):
                if f[i]:q[offset+i]+=ceildiv(v*f[i],Q)
        for n in range(r+1,N+1):
            if q[n]:err[n]+=ceildiv(ratio[r][n]*q[n],Q)
        for n in range(r,N+1):
            if q[n]:f[n]+=ceildiv(w[r]*q[n],Q)
    finite=D*F(max(err[5:]),Q)
    return finite<1,finite,tail

if __name__=='__main__':
    initial=[(a,c) for c in range(1,30) for a in range(c+1,45) if gcd(a,c)==1 and not old(a,c)]
    assert len(initial)==248
    left=[];worst=F(0);count=0
    for a,c in initial:
        ok,finite,tail=certify(a,c)
        if ok:
            count+=1;worst=max(worst,finite,tail)
        else:left.append((a,c))
    assert count==173 and len(left)==75
    assert worst<F(993,1000)
    print('Certified new pairs:',count,'remaining:',len(left),'max bound < 0.993')
    print('Remaining:',left)
