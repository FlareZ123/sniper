#!/usr/bin/env python3
"""Exact certificate for the critical Mellin kernel and second-order coefficient.
Float elimination only proposes a dyadic vector; all accepted inequalities
use rational arithmetic, integer square roots and Bareiss elimination.
"""
from fractions import Fraction as Q
from math import factorial,isqrt
B=80; S=1<<B
RLO=Q("3.727911492473126"); RHI=Q("3.727911492473127")
u=Q(10,19)
h=lambda d: 2*4**d*u**(d*d)
assert h(11)<Q(1,S) and 4*u**23<1

def matrix(R,n,shift=0):
 f=[factorial(i) for i in range(2*n+shift)]
 ps=[R.numerator**(d*d) for d in range(11)]
 qs=[R.denominator**(d*d) for d in range(11)]
 a=[[0]*n for _ in range(n)]
 for i in range(n):
  a[i][i]=S
  for d in range(1,min(11,i+1)):
   j=i-d
   num=qs[d]*f[2*i+shift]*f[2*i+shift+1]*f[2*j+shift]*f[2*j+shift+1]
   den=ps[d]*(f[i+j+shift]*f[i+j+shift+1])**2
   a[i][j]=a[j][i]=isqrt((num<<(2*B))//den)
 return a

def bareiss(A):
 A=[r[:] for r in A]; n=len(A); old=1
 for k in range(n):
  p=A[k][k]
  if p<=0:return k+1
  for i in range(k+1,n):
   for j in range(k+1,i+1):
    z,r=divmod(p*A[i][j]-A[i][k]*A[k][j],old); assert r==0
    A[i][j]=A[j][i]=z
  old=p
 return 0

def ceilq(x):return -(-x.numerator//x.denominator)
def check_threshold_and_coercivity():
    v=Q(8,15)
    assert Q(37,10)<=RLO<RHI<4 and u*u*Q(37,10)>1
    assert 4*u**3<1
    assert 1-2*u+2*u**4-2*u**9/(1-u**7)>Q(9,100)
    assert u*Q(96,95)<v and Q(6,5)**2*v**11<Q(1,100)
    assert sum(d*d*v**(d*d) for d in range(1,5))+25*v**25/Q(99,100)<1
    assert 3<Q(37,10) and 60<Q(37,10)**4 and 700<Q(37,10)**9/Q(64)
    assert h(4)<Q(1,50) and h(5)<Q(1,4000)
    assert Q(6,5)**2*4*u**11<Q(1,100)
    assert 2*(1+4+Q(9,8)+Q(16,50)+Q(25,4000)/Q(99,100))<14
    assert Q(10*14,8*32**2)<Q(1,50)
    assert 4*u**21<Q(1,100) and 4*h(10)/Q(99,100)<Q(1,10**18)
    assert Q(1,97)+Q(1,98)<Q(1,48)
    assert Q(9,100)-Q(1,48)>Q(1,50)+Q(6,125)
    n=40; M=matrix(RLO,n)
    for i in range(n):M[i][i]+=n
    fail=bareiss(M);assert fail==30
    print('tight RLO: first negative leading determinant',fail)
    n=80; M=matrix(RHI,n)
    for i in range(n):M[i][i]-=n+ceilq(S*(Q(1,10**18) if i<40 else Q(1,50)))
    assert bareiss(M)==0
    print('tight RHI: all 80 penalized pivots positive')
    M=matrix(RLO,n,2)
    for i in range(n):M[i][i]-=n+ceilq(S*((Q(1,10**18) if i<40 else Q(1,50))+Q(6,125)))
    assert bareiss(M)==0
    print('shift 2: all 80 penalized pivots positive, coercivity >= 6/125')

def approx_solve(A,b):
    n=len(b); A=[list(map(float,row))+[float(bb)] for row,bb in zip(A,b)]
    for i in range(n):
        pivot=A[i][i]; assert pivot>0
        for j in range(i+1,n):
            c=A[j][i]/pivot
            if c:
                for k in range(i+1,n+1):A[j][k]-=c*A[i][k]
    x=[0.0]*n
    for i in range(n-1,-1,-1):x[i]=(A[i][-1]-sum(A[i][j]*x[j] for j in range(i+1,n)))/A[i][i]
    return x

rho=Q(201,200)
H=lambda d: {1:Q(1),2:Q(1),3:Q(1,8),4:Q(1,50),5:Q(1,4000)}.get(d,h(d))
assert 4*rho*u**21<Q(1,100)

def tail_weighted(d):
    # sum_{l>=d} rho^l H(l), use d>=10 bound independent of d
    return sum((rho**l*H(l) for l in range(d,10)),Q(0))+rho**10*h(10)/Q(99,100)

def check_kappa():
    assert 2*(sum(H(d)*(rho**d-1) for d in range(1,10))+rho**10*h(10)/Q(99,100))<Q(7,200)
    assert 1+2*tail_weighted(1)<6
    n=80
    Rlo,Rhi=RLO,RHI;Rmid=(Rlo+Rhi)/2
    L=matrix(Rhi,n); U=matrix(Rlo,n)
    for i in range(n):
        for j in range(n):
            if i!=j:U[i][j]+=1
    D=matrix(Rmid,n)
    y=[Q(1)]+[Q(round(x*(1<<60)),1<<60) for x in approx_solve([row[1:] for row in D[1:]],[-row[0] for row in D[1:]])]
    def dot_interval(a,b):
        lo=hi=Q(0)
        for i in range(n):
            for j in range(n):
                c=a[i]*b[j]/S
                if c>=0:lo+=c*L[i][j];hi+=c*U[i][j]
                else:lo+=c*U[i][j];hi+=c*L[i][j]
        return lo,hi
    r=Q(0)
    for i in range(1,n):
        lo=hi=Q(0)
        for j in range(n):
            c=y[j]/S
            if c>=0:lo+=c*L[i][j];hi+=c*U[i][j]
            else:lo+=c*U[i][j];hi+=c*L[i][j]
        r+=rho**i*max(abs(lo),abs(hi))
    r+=sum(abs(y[j])*rho**j*tail_weighted(n-j) for j in range(n))
    print('weighted residual upper',float(r),flush=True)
    assert r<Q(1,10**13)
    w=[i*z for i,z in enumerate(y)]; t=[i*z for i,z in enumerate(w)]
    assert sum(z*z for z in w)<16 and sum(z*z for z in t)<100
    dlo,dhi=dot_interval(w,w);nlo,nhi=dot_interval(t,w)
    # bound ||I e||,||I^2 e|| using log rho>=1/201, e>27/10
    r1=75*77*r;r2=22500*77*r
    ed=6*(8*r1+r1*r1);en=6*(4*r2+10*r1+r1*r2)
    dlo-=ed;dhi+=ed;nlo-=en;nhi+=en
    assert dlo>0 and nlo>0
    klo,khi=nlo/dhi,nhi/dlo
    print('D interval',float(dlo),float(dhi),'N interval',float(nlo),float(nhi),'kappa interval',float(klo),float(khi),flush=True)
    assert Q('1.60751')<klo<=khi<Q('1.60753')

if __name__=='__main__':
    check_threshold_and_coercivity()
    check_kappa()
