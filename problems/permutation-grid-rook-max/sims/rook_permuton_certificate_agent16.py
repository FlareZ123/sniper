#!/usr/bin/env python3
"""Exact arithmetic certificate for a nonuniform balanced-permuton improvement.
SciPy/NumPy float64 proposes potentials only; all acceptance tests use integers/Fraction.
"""
from fractions import Fraction as Q
from math import factorial
import numpy as np
from scipy.sparse.linalg import cg, LinearOperator

M = 240
SUB = 16
EPS_DEN = 100000
K = 1 << 60
P_SCALE = 1 << 48
AB_SCALE = 1 << 40
RES_SCALE = 10**40
ETA_DEN = 10**8
PI_LO = Q(314159265358979323846,10**20)
PI_HI = Q(314159265358979323847,10**20)

def ceilq(x): return -(-x.numerator//x.denominator)
def cdiv(a,b): return -(-a//b)

def atan_bounds(x, n):
    p=sum(((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n)),Q(0))
    q=p+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(p,q),max(p,q)

def check_pi():
    l5,u5=atan_bounds(Q(1,5),18); l239,u239=atan_bounds(Q(1,239),6)
    # Machin identity, standard tangent addition; both sides in (0,pi/2).
    assert PI_LO<16*l5-4*u239<16*u5-4*l239<PI_HI

def trig(x):
    """Return sin(pi*x) lower, cos(pi*x) lower/upper, exact."""
    refl=x>Q(1,2)
    if refl: x=1-x
    t=PI_LO*x; v=PI_HI*x
    sl=sum(((-1)**j*t**(2*j+1)/factorial(2*j+1) for j in range(8)),Q(0))
    cl=sum(((-1)**j*v**(2*j)/factorial(2*j) for j in range(10)),Q(0))
    cu=sum(((-1)**j*t**(2*j)/factorial(2*j) for j in range(11)),Q(0))
    assert sl>0
    return (sl,-cu,-cl) if refl else (sl,cl,cu)

def exact_matrix():
    check_pi()
    m=M; E=EPS_DEN*m*m
    e=[m*m+2*(EPS_DEN-2)*i*i if i<=m//2 else E-(m*m+2*(EPS_DEN-2)*(m-i)**2) for i in range(m+1)]
    w=[e[i+1]-e[i] for i in range(m)]
    u=[e[i]+e[i+1]-E for i in range(m)];u[0]=u[-1]=0
    z=[w[i]*u[i] for i in range(m)]; assert sum(z)==0
    aa=[];bb=[];amax=[];bmin=[]
    for i in range(m//2):
        vals=[trig(Q(e[i]*SUB+w[i]*j,E*SUB)) for j in range(SUB+1)]
        # psi_i=1/ell_i. Upper Riemann sums; 1/sin decreases on the first half.
        a0=sum((1-vals[j][1] for j in range(1,SUB+1)),Q(0))*Q(E,SUB*w[i])
        a1=sum((1+vals[j][2] for j in range(SUB)),Q(0))*Q(E,SUB*w[i])
        b0=sum((2/(PI_LO*vals[j][0]) for j in range(SUB)),Q(0))*Q(E,SUB*w[i])
        aa.append((ceilq(a0*AB_SCALE),ceilq(a1*AB_SCALE)))
        bb.append(ceilq(b0*AB_SCALE))
        amax.append((ceilq((1-vals[-1][1])*AB_SCALE),ceilq((1+vals[0][2])*AB_SCALE)))
        bmin.append(int(PI_LO*vals[0][0]*AB_SCALE/2))
    aa += [(b,a) for a,b in aa[::-1]]; bb += bb[::-1]
    amax += [(b,a) for a,b in amax[::-1]]; bmin += bmin[::-1]
    assert min(bmin)>0
    ports=[(s,h) for s in range(m) for h in range(2) if (s>0 if h==0 else s<m-1)]
    f=np.array([[K*AB_SCALE**2//(aa[s][h]*bb[y]) if (y<s if h==0 else y>s) else 0 for y in range(m)] for s,h in ports],dtype=object)
    assert all(f[i,y]>0 for i,(s,h) in enumerate(ports) for y in range(m) if (y<s if h==0 else y>s))
    assert all(int(f[i,y])*amax[s][h]*E*E < 5*K*w[s]*w[y]*bmin[y]
               for i,(s,h) in enumerate(ports) for y in range(m) if f[i,y])
    rz=f.sum(axis=1); cz=f.sum(axis=0)
    anchor=m//2
    for y in range(m):
        assert any(ETA_DEN*f[i,y]*f[i,anchor]>=cz[y]*rz[i] for i in range(len(ports)))
    Bnum=np.array([[z[x]*z[s] for s,h in ports] for x in range(m)],dtype=object)
    Bden=8*E**4
    Norma=Q(sum(w[i]*u[i]**2 for i in range(m)),4*E**3)**2
    return f,rz,cz,Bnum,Bden,Norma,e,E

def candidate(f,rz,cz,Bnum,Bden):
    F=np.array(f,dtype=float)/K
    D=np.array(np.outer(cz,rz),dtype=float)/K**2
    b=np.array(Bnum,dtype=float)/Bden
    inv=1/np.sqrt(D); G=F.T.copy(); shape=b.shape
    def mv(v):
        p=v.reshape(shape)*inv
        return v+(G@p.T@G*inv).ravel()
    op=LinearOperator((b.size,b.size),matvec=mv,dtype=float)
    p,info=cg(op,(b*inv).ravel(),rtol=1e-13,maxiter=3000)
    assert info==0
    p=p.reshape(shape)*inv
    return np.array([[int(round(x*P_SCALE)) for x in row] for row in p],dtype=object)

def certify():
    f,rz,cz,Bnum,Bden,Norma,e,E=exact_matrix()
    print('exact factor and anchor check PASS',flush=True)
    q=candidate(f,rz,cz,Bnum,Bden)
    Dnum=np.outer(cz,rz)
    # Exact object/integer matrix products, no floating computations below.
    Mnum=f.T@q.T@f.T
    Anum=Dnum*q+Mnum
    Rnum=Bnum*(K*K*P_SCALE)-Anum*Bden
    Rden=Bden*K*K*P_SCALE
    psb=Q(sum((int(a)*int(b) for a,b in zip(q.flat,Bnum.flat))),P_SCALE*Bden)
    psr=Q(sum((int(a)*int(b) for a,b in zip(q.flat,Rnum.flat))),P_SCALE*Rden)
    v=sum(cdiv(int(r)**2*K*K*RES_SCALE,Rden**2*int(d)) for r,d in zip(Rnum.flat,Dnum.flat))
    resid=Q(v,RES_SCALE)
    upper=2*psb+2*psr+4*ETA_DEN*resid
    assert upper < Q(99,100)*2*Norma
    # Bound exact potentials by weighted residual correction: gap>=1/(2 ETA_DEN).
    dmin=Q(int(min(Dnum.flat)),K*K)
    pmax=Q(max(abs(int(a)) for a in q.flat),P_SCALE)
    assert pmax < 9
    # ||p*-p||_infty <= 2 ETA_DEN sqrt(resid/dmin).
    assert 4*ETA_DEN**2*resid < dmin
    assert Norma>Q(1,200)
    # Exact factor-to-point-density ratios < 5, so |h| < 2*10*5^2.
    print('exact energy ratio < 99/100; exact potential sup < 10; norma > 1/200',flush=True)
    print('ratio (display only):',float(upper/(2*Norma)),'resid upper:',float(resid),'dmin:',float(dmin),'pmax:',float(pmax),flush=True)
    # Explicit perturbation t=1/200000: |t*h|<.5; second-order gain dominates cubic.
    H=500; t=Q(1,200000)
    assert t*H<Q(1,2)
    # J-J0 <= -(1/100)*Norma*t^2 + (2/3)*t^3*(H*2*Norma+2*Norma/4)
    # since |a|<=1/4 and E<=2 Norma. Bound <= -Norma*t^2/200.
    assert Q(2,3)*t*(2*H+Q(1,2))<Q(1,200)
    # 2*(J0-J) > 2*(1/200)*(1/200)*t^2 = 1.25e-15.
    assert Q(2,200*200)*t*t==Q(1,800000000000000)
    print('certified strict improvement in C by > 1.25e-15')

if __name__=='__main__': certify()
