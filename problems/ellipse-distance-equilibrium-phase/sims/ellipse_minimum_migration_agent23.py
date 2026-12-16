"""Exact certificate of unique minimum, strict migration, and sign topology
through aspect ratio 9. Run in the same directory as the pinned preceding
checker ellipse_minimum_bifurcation_agent23.py (blob fa06cf501b2bbde98fd465f1448516ef05302c40).
NumPy is used only for proposals. Every acceptance is exact; use assertions.
Usage: OPENBLAS_NUM_THREADS=1 python3 ellipse_minimum_migration_agent23.py [cell ...]
With no arguments, checks old cells 16,17 and new cells 24,...,31.
"""
import math,time,sys
from fractions import Fraction as F
from math import comb
import ellipse_minimum_bifurcation_agent23 as B
ceildiv,ceilf=B.ceildiv,B.ceilf
split_int,bern_poly=B.split_int,B.bern_poly
local_H,local_residual,errs=B.local_H,B.local_residual,B.errs
weights3={
24:[],25:[],26:[],27:[10000,10000,10054],
28:[10000,10000,10481,10452,10107],
29:[10000,10330,11328,11747,11602,11100,10476],
30:[10000,10837,12484,13614,14101,14032,13573,12885,12098,11311,10606,10080],
31:[10000,11472,13980,16148,17704,18598,18906,18761,18297,17629,16843,15999,15137,14285,13459,12674,11942,11277,10698,10239]}
strips_table={
16:[(0,1),(0,3),(2,6),(5,9)],
17:[(8,12),(11,15),(14,18),(17,21)],
24:[(20,24),(22,26),(25,29),(27,31)],
25:[(30,34),(33,36),(35,39),(38,42)],
26:[(40,44),(43,47),(46,50),(48,52)],
27:[(51,55),(54,58),(56,60),(59,63)],
28:[(61,65),(64,68),(67,70),(69,73)],
29:[(72,75),(74,78),(76,80),(79,82)],
30:[(81,85),(83,87),(86,89),(88,91)],
31:[(90,93),(92,95),(94,97),(96,99)]}
RHO3,DEL3=F(9,10),F(1,25)
# Preserve original base configuration for the two older cells.
PARAMS=("NN","JJ","DD","QQ","MM","SS","rr","rh","width","uu","vv",
        "WW","delta","Ader","S0w","S2w","S4w","bc")
OLD={k:getattr(B,k) for k in PARAMS}
def sync(cfg,K):
    global K3,T13,T23,LC13,LC23
    for k,v in cfg.items():
        setattr(B,k,v);globals()[k]=v
    K3=K
    (T13,LC13),(T23,LC23)=bern_derivs3(K3)
def config3(m):
    if m in (16,17):
        sync(OLD,64)
        return
    if m<=27:N,J,K=150,240,96
    elif m<=29:N,J,K=190,310,120
    elif m==30:N,J,K=225,370,132
    else:N,J,K=260,430,144
    R=F(m+1,40);rho=RHO3;wd=F(1,40);u=R/rho;v=R*rho
    W=[F(1)]+[F(k,10000) for k in weights3[m]]
    wmax=max(W)
    m2=max(i*i*u**i for i in range(1,60))
    m3=max(i**3*u**i for i in range(1,60))
    assert F(60,59)**3*u<1
    # q'_k <= (width/R)(k+1)R^k for R<=4/5.
    sk=lambda t:1/(1-t)**2-1
    C=wd/R*(4*wmax*(1+sk(u)+sk(v))+16*wmax*((m3+m2)*v/(1-v)+m2*v/(1-v)**2))
    b=[F(0),F(1,2)]
    for n in range(1,J+N+2*100+2):
        b.append(b[-1]*F(2*n-1,2*n+2))
    cfg=dict(NN=N,JJ=J,DD=18,QQ=26,MM=100,SS=10**55,
             rr=R,rh=rho,width=wd,uu=u,vv=v,WW=W,delta=DEL3,Ader=C,
             S0w=wmax*rho/(1-rho),S2w=wmax*rho*(1+rho)/(1-rho)**3,
             S4w=wmax*rho*(1+11*rho+11*rho*rho+rho**3)/(1-rho)**5,bc=b)
    sync(cfg,K)
def qbound_rational(L,R,Nmax=400,M=24):
    b=[F(0),F(1,2)]
    for i in range(1,Nmax+M+1):b.append(b[-1]*F(2*i-1,2*i+2))
    q0=1+sum(b[l]**2*L**(2*l) for l in range(1,M+1))
    qs=[F(0)]+[(b[k]-sum(b[l]*b[l+k]*L**(2*l) for l in range(1,M+1)))*R**k for k in range(1,Nmax+1)]
    return b,q0,qs

def margin3(m):
    L,R=F(m,40),F(m+1,40)
    rh=RHO3;u=R/rh;v=R*rh
    W=[10000]+weights3[m]
    def wi(i):return W[i] if i<len(W) else 10000
    I,K,N=151,50,260
    b,q0,qs=qbound_rational(L,R,N+I,24)
    sqrtlower=F(math.isqrt(((1-R*R)*10**12).numerator//((1-R*R)*10**12).denominator),10**6)
    assert sqrtlower**2<=1-R*R
    assert max(W)<=30000 and len(W)<=I-K
    # q upper bounds at S scale; per-row alpha, beta factor rounding exact.
    S=10**70
    up=[ceilf(qs[k]*rh**(-k)*S) for k in range(len(qs))]
    down=[ceilf(qs[k]*rh**k*S) for k in range(len(qs))]
    minmar=F(100)
    for i in range(1,I):
        nr=(10**(2*i));dr=9**(2*i)
        s=0
        for j in range(1,N+1):
            if j==i:continue
            k=abs(i-j);a=16*i*i-1
            q1=up[k] if j<i else down[k]
            s+=ceildiv(a*q1*wi(j),(4*(i+j)**2-1)*wi(i))
            s+=ceildiv(a*down[i+j]*nr*wi(j),(4*(i-j)**2-1)*dr*wi(i))
        tail=F(5000,wi(i))*rh**(-i)*(R**(-i)+F(16*i*i,3)*R**i)*v**(N+1)/(1-v)
        diag=q0+(16*i*i-1)*b[2*i]*L**(2*i)*sqrtlower
        mm=diag-F(s,S)-tail
        minmar=min(minmar,mm)
        assert mm>DEL3,(m,i,float(mm))
    s=sum(F(16*I*I,4*(2*I-k)**2-1)*qs[k]*rh**(-k) for k in range(1,K+1))
    s+=12*b[K+1]*u**(K+1)/(1-u)
    s+=sum(qs[k]*rh**k for k in range(1,K+1))+b[K+1]*v**(K+1)/(1-v)
    s+=I**2*u**I*v/(1-v)
    assert F(I+1,I)**2*u<1 and q0-s>DEL3
    return minmar,q0-s

def local_q3(m):
    t0=time.perf_counter(); maxp=JJ+NN+2*MM
    mp=[m**p for p in range(maxp+1)];dp=[40**p for p in range(maxp+1)]
    right=F(m+1,40)
    RP=[right**p for p in range(maxp+1)]
    P=[[SS*comb(p,d)*mp[p-d]//dp[p] if d<=p else 0 for d in range(QQ+1)] for p in range(maxp+1)]
    P0=[RP[p]-F(sum(P[p]),SS) for p in range(maxp+1)]
    P1=[(p*width*RP[p-1] if p else F(0))-F(sum(d*x for d,x in enumerate(P[p])),SS) for p in range(maxp+1)]
    assert min(P0)>=0 and min(P1)>=0
    Qs=[];E0=[];E1=[]
    for k in range(JJ+NN+1):
        row=[0]*(QQ+1); e0=F((MM+1)*(QQ+1),SS);e1=F((MM+1)*QQ*(QQ+1)//2,SS)
        for l in range(MM+1):
            c=(F(1) if k==0 else -bc[k]) if l==0 else bc[l]*bc[l+k]
            p=k+2*l
            e0+=abs(c)*P0[p];e1+=abs(c)*P1[p]
            cn,cd=c.numerator,c.denominator
            row=[a+cn*x//cd for a,x in zip(row,P[p])]
        p=k+2*(MM+1)
        # p can exceed maxp by 2; direct exact bound
        tail=right**p/(4*(1-right**2))
        e0+=tail
        e1+=width/right*tail*(p+2*right**2/(1-right**2))
        Qs.append(row);E0.append(ceilf(e0*SS));E1.append(ceilf(e1*SS))
    print("q cell",m,"sec",round(time.perf_counter()-t0,2),"e0",float(F(max(E0),SS)),"e1",float(F(max(E1),SS)))
    return Qs,E0,E1

def bern_derivs3(K):
    binom=[[comb(n,k) for k in range(n+1)] for n in range(2*K+1)]
    T=[]
    for j in range(K+1):
        cs=[(-1)**(j-k)*binom[2*j][2*k] for k in range(j+1)]
        T.append([F(sum(cs[k]*binom[K-j][l-k] for k in range(max(0,l-(K-j)),min(j,l)+1)),binom[K][l]) for l in range(K+1)])
    T1=[[F(K,2)*(b-a) for a,b in zip(row,row[1:])] for row in T]
    T2=[[F(K-1,2)*(b-a) for a,b in zip(row,row[1:])] for row in T1]
    out=[]
    for Tn in [T1,T2]:
        LC=math.lcm(*(x.denominator for row in Tn for x in row))
        out.append(([[int(x*LC) for x in row] for row in Tn],LC))
    return out

def tensor3(H,order,mixed=False):
    T,LC=(T13,LC13) if order==1 else (T23,LC23)
    n=K3-order+1
    Y=[[2*sum(H[j][d]*T[j][l] for j in range(1,K3+1)) for l in range(n)] for d in range(DD+1)]
    if mixed:Y=[[(d+1)*v for v in Y[d+1]] for d in range(DD)]+[[0]*n]
    LCX=math.lcm(*(comb(DD,k) for k in range(DD+1)))
    BX=[[comb(a,k)*(LCX//comb(DD,k)) if k<=a else 0 for k in range(DD+1)] for a in range(DD+1)]
    C=[[sum(BX[a][d]*Y[d][l] for d in range(a+1)) for l in range(n)] for a in range(DD+1)]
    return C,SS*LC*LCX

def split_x3(C,den):
    n=len(C)-1
    L=[[v<<n for v in C[0]]];R=[[v<<n for v in C[-1]]]
    for k in range(1,n+1):
        C=[[x+y for x,y in zip(a,b)] for a,b in zip(C,C[1:])]
        L.append([v<<(n-k) for v in C[0]]);R.append([v<<(n-k) for v in C[-1]])
    return (L,den<<n),(R[::-1],den<<n)

def x_subcells3(C,den,depth=2):
    todo=[(C,den)]
    for _ in range(depth):
        todo=[child for a,b in todo for child in split_x3(a,b)]
    return todo

def verify_band3(c,den,l,u,sign,err,grid=128,depth=0,a=0,b=None):
    if b is None:b=grid
    # Return positive margin over error; skip disjoint pieces.
    if b<=l or u<=a:return None,0
    if l<=a and b<=u:
        v=F(min(c) if sign>0 else -max(c),den)-err
        if v>0:return v,1
        if depth>=14:return v,1
    # If noninteger endpoints due to subdivision, use Fraction
    (c0,d0),(c1,d1)=split_int(c,den)
    mid=F(a+b,2)
    p,n=verify_band3(c0,d0,l,u,sign,err,grid,depth+1,a,mid)
    q,m=verify_band3(c1,d1,l,u,sign,err,grid,depth+1,mid,b)
    if p is None:return q,n+m
    if q is None:return p,n+m
    return min(p,q),n+m

def test_subcell3(C,den,l,u,sign,err,grid=128):
    out=[verify_band3(c,den,l,u,sign,err,grid) for c in C]
    mn=min(x[0] for x in out if x[0] is not None)
    return mn,sum(x[1] for x in out)

def errors3(R0,R1,L0,L1):
    e=errs(R0,R1)
    return (e[1]+2*sum(j*j*L0[j] for j in range(K3+1,NN+1)),
            e[2]+F(2,3)*sum((j**4-j*j)*L0[j] for j in range(K3+1,NN+1)),
            e[3]+2*sum(j*j*L1[j] for j in range(K3+1,NN+1)))

def minor_h_check3(H,R0,R1):
    p=[F(1) if d==0 else F(0) for d in range(DD+1)]
    for d in range(DD+1):
        p[d]+=F(2,SS)*sum((-1)**j*H[j][d] for j in range(1,NN+1))
    return max(bern_poly(p))+errs(R0,R1)[0]

def restrict_power(p,a,b):
    # p(a+(b-a)t)
    n=len(p)-1
    return [sum(p[j]*comb(j,k)*a**(j-k)*(b-a)**k for j in range(k,n+1)) for k in range(n+1)]

def run_cell(m):
    config3(m)
    if m>=24:
        ma,mb=margin3(m)
        print("row margins",float(ma),float(mb))
        Q,E0,E1=local_q3(m)
    else:
        Q,E0,E1=B.local_q(m)
    H=local_H(Q)
    R0,R1,L0,L1=local_residual(Q,E0,E1,H)
    e1,e2,ex=errors3(R0,R1,L0,L1)
    strips=strips_table[m]
    X1=x_subcells3(*tensor3(H,1));X2=x_subcells3(*tensor3(H,2))
    Xx=x_subcells3(*tensor3(H,1,True))
    for s,(l,u) in enumerate(strips):
        a=test_subcell3(*X1[s],0,l,-1,e1)[0] if l>0 else None
        b=test_subcell3(*X1[s],u,128,1,e1)[0]
        c=test_subcell3(*X2[s],l,u,1,e2)[0]
        d=test_subcell3(*Xx[s],l,u,-1,ex)[0]
        print("strip",m,s,l,u, None if a is None else float(a),float(b),float(c),float(d))
        assert (a is None or a>0) and b>0 and c>0 and d>0
    assert minor_h_check3(H,R0,R1)<0
    if m==16:
        p=B.g_poly(H);dp=[(d+1)*p[d+1] for d in range(DD)]
        q=[F(2,3*SS)*sum((-1)**j*(j**4-j*j)*H[j][d] for j in range(1,NN+1)) for d in range(DD+1)]
        lo,hi=F(5433585,10**7),F(5433587,10**7)
        xl,xh=30*lo-16,30*hi-16
        bd=bern_poly(restrict_power(dp,xl,xh));bq=bern_poly(restrict_power(q,xl,xh))
        _,_,e2,ex=errs(R0,R1)
        dlo,dhi=30*(min(bd)-ex),30*(max(bd)+ex)
        qlo,qhi=min(bq)-e2,max(bq)+e2
        assert dhi<0 and qlo>0
        cmin,cmax=-dhi/qhi,-dlo/qlo
        assert F(539,100)<cmin<=cmax<F(548,100)
        print("bifurcation slope interval",float(cmin),float(cmax))
    print("PASS cell",m)
if __name__=="__main__":
    cells=list(map(int,sys.argv[1:])) or [16,17,*range(24,32)]
    assert all(m in strips_table for m in cells)
    for m in cells:run_cell(m)
    print("PASS selected cells",cells)
