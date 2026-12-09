#!/usr/bin/env python3
"""Outward rational Fourier certificate for subcritical angular stochastic order.
NumPy/SciPy propose polynomials only; all acceptance uses exact integers/Fractions.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
import numpy as np
from scipy.linalg import solve
import sys
S=1<<112
RHO=F(3,4); RMAX=F(9,20); I=40; J=76; M=52; N=36; P=5
Z=(0,0)
def box(x):
    x=F(x); a=x.numerator*S; b=x.denominator
    return a//b, -((-a)//b)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    p=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]);return min(p)//S,-((-max(p))//S)
def scale(a,x):
    x=F(x); n,d=x.numerator,x.denominator
    lo,hi=(a if n>=0 else a[::-1]);return lo*n//d,-((-hi*n)//d)
def hullabs(a):return max(abs(a[0]),abs(a[1]))
def up(x):return box(x)[1]
def approx(a):return (a[0]+a[1])/(2*S)
def require(p,msg=''):
    if not p:raise RuntimeError('FAIL '+msg)

def high_rows():
    r=RMAX;u=r/RHO;v=r*RHO
    # q0<= 1+r^2/(4(1-r^2)) < 11/10; Laurent value >= 1/2.
    require(1+r*r/(4*(1-r*r))<F(11,10))
    require((1-u)*(1-v)>F(1,4))
    # Near first summand, |i-j|<=8 and i>=40.
    require(F(16*I*I,4*(2*I-8)**2-1)<F(5,4))
    # q0 - (5/4)*(q0-1/2) > 7/20.
    tail=2*(u**9/(1-u)+v**9/(1-v))
    hank=F(8,3)*I*I*u**I*v/(1-v)
    require(F((I+1)**2,I*I)*u<1)
    require(F(7,20)-tail-hank>F(1,10),'high row margin')

def q_models(c,d,p):
    r=c+d;K=2*J;Kpow=K+2*M
    b=[box(1),box(F(1,2))]
    for n in range(1,K+M):b.append(scale(b[-1],F(2*n-1,2*n+2)))
    pw=[[box(1)]+[Z]*p];er=[(0,0)];rp=F(1)
    for n in range(1,Kpow+1):
        prev=pw[-1];a=[add(scale(prev[k],c),scale(prev[k-1],d) if k else Z) for k in range(p+1)]
        dp=n*d*rp;rp*=r
        e0=max(0,up(rp)-sum(x[0] for x in a));e1=max(0,up(dp)-sum(k*x[0] for k,x in enumerate(a)))
        pw.append(a);er.append((e0,e1))
    result=[]
    for k in range(K+1):
        if k==0:a=[box(1)]+[Z]*p;e0=e1=0
        else:
            a=[neg(mul(b[k],x)) for x in pw[k]];e0=mul(b[k],(0,er[k][0]))[1];e1=mul(b[k],(0,er[k][1]))[1]
        for m in range(1,M+1):
            v=mul(b[m],b[m+k]);n=2*m+k
            a=[add(x,mul(v,y)) for x,y in zip(a,pw[n])]
            e0+=mul(v,(0,er[n][0]))[1];e1+=mul(v,(0,er[n][1]))[1]
        n=2*(M+1)+k
        e0+=up(r**n/(4*(1-r*r)))
        e1+=up(d*r**(n-1)/4*(F(n)/(1-r*r)+2*r*r/(1-r*r)**2))
        result.append((a,e0,e1))
    return result

def poly_box(q,k):
    a,e0,_=q[k];v=sum(map(hullabs,a[1:]))+e0
    return max(a[0][0]-v,S if k==0 else -(1<<200)),min(a[0][1]+v,0 if k else (1<<200))
def aij(q,i,j):
    p=16*i*i-1
    return add(scale(q[abs(i-j)],F(p,4*(i+j)**2-1)),scale(q[i+j],F(p,4*(i-j)**2-1)))
def row_check(q,ru):
    v=ru*RHO;u=ru/RHO;best=1<<200
    for i in range(1,I):
        margin=aij(q,i,i)[0]
        for j in range(1,J+1):
            if i!=j:margin+=scale(aij(q,i,j),RHO**(j-i))[0]
        tail=2*v**(J+1-i)/(1-v)+F(8,3)*i*i*u**i*v**(J+1)/(1-v)
        best=min(best,margin-up(tail))
    require(best>S//10,'low row margin '+str(best/S));return F(best,S)

def mscale(a,v):
    x,e0,e1=a
    return [scale(y,v) for y in x],scale((0,e0),abs(v))[1],scale((0,e1),abs(v))[1]
def madd(a,b):
    x,e0,e1=a;y,f0,f1=b
    return [add(u,v) for u,v in zip(x,y)],e0+f0,e1+f1
def amodel(q,i,j):
    p=16*i*i-1
    return madd(mscale(q[abs(i-j)],F(p,4*(i+j)**2-1)),mscale(q[i+j],F(p,4*(i-j)**2-1)))
def bmodel(q,i):return mscale(q[i],F(-(16*i*i-1),4*i*i-1))
def derivative_bound(r):
    u=r/RHO;v=r*RHO
    a=4*(2+(u*(2-u)/(1-u)**2+v*(2-v)/(1-v)**2)/r)
    s2=u*(1+u)/(1-u)**3;s3=u*(1+4*u+u*u)/(1-u)**4
    return a+16/r*((s3+s2)*v/(1-v)+s2*v/(1-v)**2)
def solve_poly(q,n,p):
    A=np.empty((p+1,n,n));B=np.empty((p+1,n))
    for i in range(1,n+1):
        B[:,i-1]=[approx(x)*float(RHO**(-i)) for x in bmodel(q,i)[0]]
        for j in range(1,n+1):A[:,i-1,j-1]=[approx(x)*float(RHO**(j-i)) for x in amodel(q,i,j)[0]]
    H=[]
    for k in range(p+1):
        rhs=B[k].copy()
        for l in range(1,k+1):rhs-=A[l]@H[k-l]
        H.append(solve(A[0],rhs))
    return [[F(float(H[k][j-1]))*RHO**j for k in range(p+1)] for j in range(1,n+1)]
def poly_residual(q,c,d,H,p):
    r=c+d;n=len(H);u=r/RHO;v=r*RHO
    hh=[sum(map(abs,x)) for x in H];hd=[sum(k*abs(y) for k,y in enumerate(x)) for x in H]
    norm0=0;norm1=0
    for i in range(1,J+1):
        a,e0,e1=bmodel(q,i);a=a+[Z]*p
        for j,h in enumerate(H,1):
            if not hh[j-1]:continue
            v0,z0,z1=amodel(q,i,j)
            e0+=scale((0,z0),hh[j-1])[1]
            e1+=scale((0,z1),hh[j-1])[1]+scale((0,z0),hd[j-1])[1]
            for k,vv in enumerate(v0):
                for l,y in enumerate(h):
                    if y:a[k+l]=sub(a[k+l],scale(vv,y))
        t0=sum(map(hullabs,a))+e0;t1=sum(k*hullabs(x) for k,x in enumerate(a))+e1
        norm0=max(norm0,scale((0,t0),RHO**(-i))[1]);norm1=max(norm1,scale((0,t1),RHO**(-i))[1])
    k=J+1;require(k>n);require(F((k+1)**3,k**3)*u<1)
    a0=sum(x*r**(-j) for j,x in enumerate(hh,1));b0=sum(x*r**j for j,x in enumerate(hh,1))
    a1=sum(x*r**(-j) for j,x in enumerate(hd,1));b1=sum(x*r**j for j,x in enumerate(hd,1))
    tail0=u**k*(F(5,2)+2*a0+F(8,3)*k*k*b0)
    tail1=u**k*(2*a1+F(8,3)*k*k*b1+d/r*(5*(k+1)+4*(k+1)*a0+F(16,3)*k*k*(2*k+1)*b0))
    return F(max(norm0,up(tail0)),S),F(max(norm1,up(tail1)),S)
@lru_cache(None)
def bern_table(m):
    return [[F(sum((-1)**(j-k)*comb(2*j,2*k)*comb(m-j,l-k) for k in range(max(0,l-m+j),min(j,l)+1)),comb(m,l)) for l in range(m+1)] for j in range(m+1)]
def bern_positive(a,threshold,depth=0):
    if min(x[0] for x in a)>up(threshold):return 1,F(min(x[0] for x in a),S)-threshold
    require(depth<20 and min(a[0][1],a[-1][1])>up(threshold),'Bernstein '+str([float(F(a[0][0],S)-threshold),float(F(a[-1][0],S)-threshold),depth]))
    left=[a[0]];right=[a[-1]]
    while len(a)>1:
        a=[((u[0]+v[0])//2,-((-(u[1]+v[1]))//2)) for u,v in zip(a,a[1:])]
        left.append(a[0]);right.append(a[-1])
    n,x=bern_positive(left,threshold,depth+1);m,y=bern_positive(right[::-1],threshold,depth+1);return n+m,min(x,y)
def check_cell(l,r):
    c=(l+r)/2;d=(r-l)/2;require(d>0 and 0<=l<r<=RMAX)
    q=q_models(c,d,P);margin=row_check([poly_box(q,k) for k in range(len(q))],r)
    H=solve_poly(q,N,P);res,resd=poly_residual(q,c,d,H,P)
    E=10*res;Ed=10*(resd/d+derivative_bound(r)*E)
    # U_(i-1)/i = (1/i) sum_{k=0}^{i-1} T_|i-1-2k|.  |U_(i-1)/i|<=1.
    # First differentiate in r, then convert the full polynomial before enclosing x.
    m=N-1;table=bern_table(m);out=[[Z]*P for _ in range(m+1)]
    for i,h in enumerate(H,1):
        coeff=[sum(table[abs(i-1-2*k)][j] for k in range(i))/i for j in range(m+1)]
        for j,bb in enumerate(coeff):
            for k in range(P):out[j][k]=add(out[j][k],box(bb*(k+1)*h[k+1]/d))
    ranges=[]
    for a in out:
        e=sum(map(hullabs,a[1:]));ranges.append((a[0][0]-e,a[0][1]+e))
    leaves,lower=bern_positive(ranges,Ed*RHO/(1-RHO))
    print(str(l),str(r),'leaves',leaves,'lower',float(lower),'Ed',float(Ed),'margin',float(margin),flush=True)
    return lower
if __name__=='__main__':
    high_rows(); count=int(sys.argv[1]) if len(sys.argv)>1 else 45
    start=int(sys.argv[2]) if len(sys.argv)>2 else 0;stop=int(sys.argv[3]) if len(sys.argv)>3 else count
    require(count>0 and 0<=start<stop<=count)
    low=min(check_cell(RMAX*i/count,RMAX*(i+1)/count) for i in range(start,stop))
    print('PASS',start,stop,count,'min',float(low),flush=True)
