#!/usr/bin/env python3
"""Exact second-derivative and crossing certificate, Agent 10.
Float solves/root locations only propose; acceptance uses outward fixed-point
intervals, rational tails and closed Bernstein domains.
Pinned base: ellipse_angular_order90.py (75ae1695c059b36382f720018fce54e22b22bf91).
"""
import ellipse_angular_order90 as a
from ellipse_angular_order90 import F,box,add,sub,mul,scale,neg,hullabs,up,require,Z,S,comb
import numpy as np
from scipy.optimize import brentq
import sys

a.RHO=F(4,5);a.I=40;a.J=120;a.M=72;a.N=60;a.P=9
rho=a.RHO

def fall(n,k):
    p=1
    for j in range(k):p*=max(0,n-j)
    return p

def q_models2(c,d,p):
    R=c+d;K=2*a.J;M=a.M
    b=[box(1),box(F(1,2))]
    for n in range(1,K+M):b.append(scale(b[-1],F(2*n-1,2*n+2)))
    pw=[[box(1)]+[Z]*p];er=[(0,0,0)]
    for n in range(1,K+2*M+1):
        prev=pw[-1];v=[add(scale(prev[k],c),scale(prev[k-1],d) if k else Z) for k in range(p+1)]
        e=[]
        for k in range(3):
            target=fall(n,k)*d**k*R**max(0,n-k)
            e.append(max(0,up(target)-sum(fall(j,k)*x[0] for j,x in enumerate(v))))
        pw.append(v);er.append(tuple(e))
    result=[]
    for k in range(K+1):
        if k==0:v=[box(1)]+[Z]*p;e=[0]*3
        else:
            v=[neg(mul(b[k],x)) for x in pw[k]]
            e=[mul(b[k],(0,t))[1] for t in er[k]]
        for m in range(1,M+1):
            w=mul(b[m],b[m+k]);n=2*m+k
            v=[add(x,mul(w,y)) for x,y in zip(v,pw[n])]
            for k0 in range(3):e[k0]+=mul(w,(0,er[n][k0]))[1]
        n=2*(M+1)+k;t=R*R;v0=1-t
        e[0]+=up(R**n/(4*v0))
        e[1]+=up(d*R**(n-1)/4*(F(n)/v0+2*t/v0**2))
        e[2]+=up(d*d*R**(n-2)/4*(F(n*(n-1))/v0+(4*n-2)*t/v0**2+4*t*(1+t)/v0**3))
        result.append((v,*e))
    return result

def mscale2(a0,v):
    x,*e=a0
    return ([scale(y,v) for y in x],*(scale((0,t),abs(v))[1] for t in e))
def madd2(a0,b0):
    x,*e=a0;y,*f=b0
    return ([add(u,v) for u,v in zip(x,y)],*(t+s for t,s in zip(e,f)))
def amodel2(q,i,j):
    p=16*i*i-1
    return madd2(mscale2(q[abs(i-j)],F(p,4*(i+j)**2-1)),mscale2(q[i+j],F(p,4*(i-j)**2-1)))
def bmodel2(q,i):return mscale2(q[i],F(-(16*i*i-1),4*i*i-1))

def second_bound(R):
    u=R/rho;v=R*rho
    # |q0''|<=2; for k>=1, |qk''|<=(k+1)^2 R^(k-2), uniform r<=R.
    b2=lambda t:(1+t)/(1-t)**3-1
    b1=lambda t:t*(2-t)/(1-t)**2
    s2=u*(1+u)/(1-u)**3;s3=u*(1+4*u+u*u)/(1-u)**4
    s4=u*(1+11*u+11*u*u+u**3)/(1-u)**5
    return 4*(2+(b2(u)+b2(v))/R**2)+16/R**2*(s4*v/(1-v)+2*s3*b1(v)+s2*b2(v))

def poly_residual2(q,c,d,H,p):
    R=c+d;n=len(H);u=R/rho;v=R*rho
    hh=[[sum(fall(k,l)*abs(y) for k,y in enumerate(h)) for h in H] for l in range(3)]
    norms=[0]*3
    for i in range(1,a.J+1):
        v0,*e=bmodel2(q,i);v0=v0+[Z]*p
        for j,h in enumerate(H,1):
            if not hh[0][j-1]:continue
            v1,*er=amodel2(q,i,j)
            for l in range(3):
                e[l]+=sum(scale((0,er[k]),comb(l,k)*hh[l-k][j-1])[1] for k in range(l+1))
            for k,x in enumerate(v1):
                for l,y in enumerate(h):
                    if y:v0[k+l]=sub(v0[k+l],scale(x,y))
        for l in range(3):
            T=sum(fall(k,l)*hullabs(x) for k,x in enumerate(v0))+e[l]
            norms[l]=max(norms[l],scale((0,T),rho**(-i))[1])
    i=a.J+1;require(i>n);require(F((i+1)**4,i**4)*u<1,'tail monotone')
    alpha=[sum(x*R**(-j) for j,x in enumerate(hh[l],1)) for l in range(3)]
    beta=[sum(x*R**j for j,x in enumerate(hh[l],1)) for l in range(3)]
    t=d/R
    cb=[F(5,2),5*t*(i+1),5*t*t*(i+1)**2]
    ct=[F(2),4*t*(i+1),4*t*t*(i+1)**2]
    ch=[F(8,3)*i*i,F(16,3)*i*i*t*(2*i+1),F(16,3)*i*i*t*t*(2*i+1)**2]
    for l in range(3):
        T=u**i*(cb[l]+sum(comb(l,k)*(ct[k]*alpha[l-k]+ch[k]*beta[l-k]) for k in range(l+1)))
        norms[l]=max(norms[l],up(T))
    return [F(x,S) for x in norms]

def poly_hull(poly):
    e=sum(map(hullabs,poly[1:]));return (poly[0][0]-e,poly[0][1]+e)

def make_bern(H,d,l):
    N=len(H);P=len(H[0])-1;table=a.bern_table(N)
    out=[[Z]*(P-l+1) for _ in range(N+1)]
    for i,h in enumerate(H,1):
        coeff=[2*fall(k,l)*h[k]/d**l for k in range(l,P+1)]
        for j,b in enumerate(table[i]):
            for k,v in enumerate(coeff):
                if v:out[j][k]=add(out[j][k],box(b*v))
    return out

def derivz(B):
    m=len(B)-1
    return [[scale(sub(v,u),F(m,2)) for u,v in zip(B[i],B[i+1])] for i in range(m)]

def split(B,t):
    L=[B[0]];R=[B[-1]]
    while len(B)>1:
        B=[[add(scale(x,1-t),scale(y,t)) for x,y in zip(b,c)] for b,c in zip(B,B[1:])]
        L.append(B[0]);R.append(B[-1])
    return L,R[::-1]

def restriction(B,L,R):
    # z=2*y-1: restrict full z interval [-1,1] to [L,R].
    require(-1<=L<R<=1,'bad z interval')
    u=(L+1)/2;v=(R+1)/2
    if u>0:B=split(B,u)[1]
    if v<1:B=split(B,(v-u)/(1-u))[0]
    return B

def positivity(B,L,R,error,sign):
    B=restriction(B,L,R)
    ranges=[poly_hull(row) for row in B]
    if sign<0:ranges=[neg(x) for x in ranges]
    return a.bern_positive(ranges,error)

def cell(l,R,brad=F(1,25)):
    c=(l+R)/2;d=(R-l)/2;require(d>0 and 0<=l<R<=a.RMAX)
    q=q_models2(c,d,a.P);q0=[t[:3] for t in q]
    margin=a.row_check([a.poly_box(q0,k) for k in range(len(q0))],R)
    H=a.solve_poly(q0,a.N,a.P)
    e0,e1,e2=poly_residual2(q,c,d,H,a.P)
    D1=a.derivative_bound(R);D2=second_bound(R)
    E=10*e0;Ed=10*(e1/d+D1*E);Edd=10*(e2/d**2+2*D1*Ed+D2*E)
    err1=2*Ed*rho/(1-rho);err2=2*Edd*rho/(1-rho)
    errz=2*Ed*rho*(1+rho)/(1-rho)**3
    # Numerical bracket proposal only. Require all four exact continuum signs.
    hh=np.array([0]+[float(2*h[1]/d) for h in H]);z=brentq(lambda z:np.polynomial.chebyshev.chebval(z,hh),-1,1)
    z0=F(round(4096*z),4096);L=max(F(-1),z0-brad);U=min(F(1),z0+brad)
    require(-1<L<U<1,'proposal bracket too wide')
    B1=make_bern(H,d,1);B2=make_bern(H,d,2);Bz=derivz(B1)
    tests=[positivity(B1,F(-1),L,err1,-1),positivity(B1,U,F(1),err1,1),positivity(Bz,L,U,errz,1),positivity(B2,L,U,err2,-1)]
    vals=[float(t[1]) for t in tests]
    print(str(l),str(R),'bracket',str(L),str(U),'margins',*vals,'leaves',*[t[0] for t in tests],'E',float(E),'Ed',float(Ed),'Edd',float(Edd),'row',float(margin),flush=True)
    return min(t[1] for t in tests)

if __name__=='__main__':
    a.high_rows();R=a.RMAX
    require((1+3*R*R)/(2*(1-R*R)**3)<2,'q0 second derivative')
    require(F(1,2)+R*R*(1+R*R)/(1-R*R)**3<1,'qk second derivative')
    count=int(sys.argv[1]) if len(sys.argv)>1 else 90
    start=int(sys.argv[2]) if len(sys.argv)>2 else 0;stop=int(sys.argv[3]) if len(sys.argv)>3 else count
    require(count>0 and 0<=start<stop<=count)
    low=min(cell(R*i/count,R*(i+1)/count) for i in range(start,stop))
    print('PASS',start,stop,count,'min',float(low),flush=True)
