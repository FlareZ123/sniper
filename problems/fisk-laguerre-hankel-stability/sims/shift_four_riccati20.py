#!/usr/bin/env python3
"""Exact dyadic continuous-parameter Riccati certificate for transposed shift 4.
All interval and polynomial arithmetic is integer arithmetic; see manuscript.
The optional CLI selects a disjoint subset of parameter cells for reproduction.
"""
from fractions import Fraction as F
from math import comb, factorial, isqrt
import sys

PREC=128
S=1<<PREC
L=14          # parameter polynomial degree
M=14          # time polynomial degree
D=8           # time step 1/D
CELLS=8       # h=(2*c+1+p)/(140*CELLS), |p|<=1
XLO=-60
XHI=40
BITS=2*PREC+24
BASE=1<<BITS
MASK=BASE-1
HALF=BASE>>1

def ceildiv(x,y):
    assert y>0
    return -((-x)//y)

def fracceil(x):
    return ceildiv(x.numerator*S,x.denominator)

def enc(p):
    return sum(a<<(BITS*j) for j,a in enumerate(p))

def dec(x,n):
    p=[]
    for _ in range(n):
        a=x&MASK
        if a>=HALF:a-=BASE
        p.append(a);x=(x-a)>>BITS
    assert x==0
    return p

def rawmul(p,q):
    # The coefficient bound also justifies balanced packed decoding.
    assert min(len(p),len(q))*max(map(abs,p))*max(map(abs,q))<HALF
    return dec(enc(p)*enc(q),len(p)+len(q)-1)

def norm(p):return sum(map(abs,p))

def addp(p,q):return [a+b for a,b in zip(p,q)]

def zerop():return [0]*(L+1)

class Ball:
    # Polynomial p(x)/S, |x|<=1, with uniform error e/S.
    __slots__=('p','e')
    def __init__(self,p,e=0):
        assert len(p)==L+1 and e>=0
        self.p=p;self.e=e
    @staticmethod
    def const(x):
        x=F(x); a=x.numerator*S//x.denominator
        return Ball([a]+[0]*L,int(a*x.denominator!=x.numerator*S))
    def __add__(a,b):
        if not isinstance(b,Ball): b=Ball.const(b)
        return Ball(addp(a.p,b.p),a.e+b.e)
    __radd__=__add__
    def __neg__(a):return Ball([-x for x in a.p],a.e)
    def __sub__(a,b):return a+-b if isinstance(b,Ball) else a+(-F(b))
    def __rsub__(a,b):return (-a)+b
    def scale(a,c):
        c=F(c);num,den=c.numerator,c.denominator
        p=[x*num//den for x in a.p]
        err=sum(int(x*num%den!=0) for x in a.p)
        return Ball(p,err+ceildiv(a.e*abs(num),den))
    def __mul__(a,b):
        if not isinstance(b,Ball):return a.scale(b)
        q=rawmul(a.p,b.p);p=[x//S for x in q[:L+1]]
        err=sum(int(x%S!=0) for x in q[:L+1])
        err+=ceildiv(norm(q[L+1:])+norm(a.p)*b.e+norm(b.p)*a.e+a.e*b.e,S)
        return Ball(p,err)
    __rmul__=__mul__
    def rng(a):
        r=norm(a.p[1:])+a.e;return (a.p[0]-r,a.p[0]+r)
    def mag(a):return norm(a.p)+a.e
    def inv(a):
        lo=a.rng()[0];assert lo>0
        b=[S*S//a.p[0]]
        for j in range(1,L+1):
            b.append(-sum(a.p[i]*b[j-i] for i in range(1,j+1))//a.p[0])
        b0=Ball(b);res=a*b0-1
        return Ball(b,ceildiv(res.mag()*S,lo))
    def sqrt(a):
        assert a.rng()[0]>0
        b=[isqrt(a.p[0]*S)]
        for j in range(1,L+1):
            b.append((a.p[j]*S-sum(b[i]*b[j-i] for i in range(1,j)))//(2*b[0]))
        b0=Ball(b);lo=b0.rng()[0];assert lo>0
        return Ball(b,ceildiv((b0*b0-a).mag()*S,lo))

def init_coeffs(rmax=7):
    # E_r(k) = elementary symmetric polynomial of order r in
    # (1/2)^2,(3/2)^2,...,(k-1/2)^2. Newton forward coefficients.
    K=3*rmax+2
    e=[[F(0)]*(K+1) for _ in range(rmax+1)];e[0]=[F(1)]*(K+1)
    for r in range(1,rmax+1):
        for k in range(1,K+1):e[r][k]=e[r][k-1]+F((2*k-1)**2,4)*e[r-1][k-1]
    out=[]
    for r in range(rmax+1):
        a=e[r][:];row=[]
        for j in range(3*r+1):
            row.append(a[0]*F(comb(2*j,j),4**j))
            a=[a[k+1]-a[k] for k in range(len(a)-1)]
        assert all(x==0 for x in a) and all(x>=0 for x in row)
        out.append(row)
    return out

COEFF=init_coeffs()
ERRS=sum(c*F(1,70)**(21-j)*F(1,40)**j for j,c in enumerate(COEFF[7]))
ERRT=sum(c*F(1,70)**(21-j)*F(1,40)**j*(F(j,70)+F(2*j+1,80)) for j,c in enumerate(COEFF[7]))
assert ERRS<F(1,2**66) and ERRT<F(1,2**66)

def init(cell):
    # True h in [0,1/70]; exact cell parameter represented with dyadic error.
    hc=F(2*cell+1,140*CELLS);hr=F(1,140*CELLS)
    h=Ball([int(hc*S),int(hr*S)]+[0]*(L-1),2)
    # Q=(1-exp(-60h))/h = 60*sum_j (-60h)^j/(j+1)!
    term=Ball.const(60);Q=term
    for j in range(1,33):
        term=(term*h).scale(F(-60,j+1));Q=Q+term
    Q.e+=fracceil(F(120,factorial(34)))  # |60h|<=1; geometric factorial tail
    # Q>=40 on the entire parameter range by exact scalar gate in proof.
    z=1-h*Q;zq=z*Q.inv()
    hp=[Ball.const(1)];zp=[Ball.const(1)]
    for _ in range(21):hp.append(hp[-1]*h);zp.append(zp[-1]*zq)
    SS=Ball.const(0);TT=Ball.const(0)
    for r in range(7):
        for j,c in enumerate(COEFF[r]):
            if not c:continue
            term=(hp[3*r-j]*zp[j]).scale(c*(-1)**r)
            SS=SS+term
            TT=TT+term*(h*j+zq*F(2*j+1,2))
    SS.e+=fracceil(ERRS);TT.e+=fracceil(ERRT)
    inv=SS.inv(); uR=h*F(1,2)+TT*inv;uI=(z.inv()*Q).sqrt()*inv
    return h,-z.inv()*Q,uR.p,uI.p,uR.e+uI.e

# Intervals of reals, endpoints scaled by S.
def ia(a,b):return (a[0]+b[0],a[1]+b[1])
def ins(a):return (-a[1],-a[0])
def isu(a,b):return ia(a,ins(b))
def im(a,b):
    p=[x*y for x in a for y in b];return (min(p)//S,ceildiv(max(p),S))
def isc(a,c):
    c=F(c);p=[x*c.numerator for x in a];return (min(p)//c.denominator,ceildiv(max(p),c.denominator))
def isq(a):
    p=[a[0]**2,a[1]**2];return (0 if a[0]<=0<=a[1] else min(p)//S,ceildiv(max(p),S))
def idiv(a,b):
    assert b[0]>0
    p=[(x*S//y,ceildiv(x*S,y)) for x in a for y in b]
    return (min(x[0] for x in p),max(x[1] for x in p))
def ca(a,b):return (ia(a[0],b[0]),ia(a[1],b[1]))
def cs(a,b):return (isu(a[0],b[0]),isu(a[1],b[1]))
def cm(a,b):return (isu(im(a[0],b[0]),im(a[1],b[1])),ia(im(a[0],b[1]),im(a[1],b[0])))
def cd(a,b):
    d=ia(isq(b[0]),isq(b[1]));assert d[0]>0
    p=cm(a,(b[0],ins(b[1])))
    return (idiv(p[0],d),idiv(p[1],d))

def falling(k,j):return factorial(k)//factorial(k-j) if k>=j else 0
FALL=[[D**j*falling(k,j) for k in range(2*M+1)] for j in range(5)]

def real_range(U,j):
    center=U[j][0]*FALL[j][j];radius=norm(U[j][1:])*FALL[j][j]
    for k in range(j+1,M+1):radius+=norm(U[k])*FALL[j][k]
    return center-radius,center+radius

def mag_deriv(U,j):return sum(norm(U[k])*FALL[j][k] for k in range(j,M+1))

def w_range(U,h,j,E):
    # Polynomial h*d^(j+1)U+2*d^(j+2)U; preserve cancellations.
    center=0;radius=0
    for k in range(M-j):
        a=k+j+1;b=k+j+2
        p=rawmul(h.p,U[a]);pa=FALL[j+1][a]
        p=[v*pa for v in p]
        if b<=M:
            pb=2*S*FALL[j+2][b]
            for i,v in enumerate(U[b]):p[i]+=v*pb
        if k==0:center=p[0];radius+=norm(p[1:])
        else:radius+=norm(p)
    err=ceildiv(h.e*mag_deriv(U,j+1),S)+ceildiv(E[j+1],70)+2*E[j+2]
    return ((center-radius)//S-err,ceildiv(center+radius,S)+err)

def horner(rows,p,v):
    # rows are bivariate coefficient intervals in ascending order in v,p.
    out=(0,0)
    for row in reversed(rows):
        x=(0,0)
        for a in reversed(row): x=ia(im(x,p),a)
        out=ia(im(out,v),x)
    return out

def drows(U,j):
    return [[(a*FALL[j][k],a*FALL[j][k]) for a in U[k]] for k in range(j,M+1)]

def wrows(U,h,j):
    rows=[]
    for k in range(M-j):
        a=k+j+1;b=a+1
        p=[v*FALL[j+1][a] for v in rawmul(h.p,U[a])]
        if b<=M:
            pb=2*S*FALL[j+2][b]
            for i,v in enumerate(U[b]):p[i]+=v*pb
        rows.append([(x//S,ceildiv(x,S)) for x in p])
    return rows

def refined_sign(UR,UI,h,E):
    # The same validated approximant on smaller sign cells; no new ODE steps.
    dR=[drows(UR,j) for j in range(2)]; dI=drows(UI,0)
    wR=[wrows(UR,h,j) for j in range(3)];wI=[wrows(UI,h,j) for j in range(3)]
    wrerr=[ceildiv(h.e*mag_deriv(UR,j+1),S)+ceildiv(E[j+1],70)+2*E[j+2] for j in range(3)]
    wierr=[ceildiv(h.e*mag_deriv(UI,j+1),S)+ceildiv(E[j+1],70)+2*E[j+2] for j in range(3)]
    def widen(x,e):return x[0]-e,x[1]+e
    def sign(p,v):
        uR=widen(horner(dR[0],p,v),E[0]);uI=widen(horner(dI,p,v),E[0]);u1=widen(horner(dR[1],p,v),E[1])
        W=[(widen(horner(wR[j],p,v),wrerr[j]),widen(horner(wI[j],p,v),wierr[j])) for j in range(3)]
        try:
            K=cd(W[1],W[0]);K=cs(cd(W[2],W[0]),cm(K,K))
            H=ia(isc(u1,3),isc(K[0],2));R=isu(im(uR,uI),isc(K[1],F(2,3)))
            return H[0],R[0]
        except AssertionError:return -S,-S
    todo=[((-S,S),(0,S),0)];best=S*100;count=0
    while todo:
        p,v,d=todo.pop();H,R=sign(p,v)
        if max(H,R)>0:
            best=min(best,max(H,R));count+=1;continue
        assert d<12, ('refined failure',p,v,H,R)
        # Prefer refining time; also bisect the parameter every third level.
        if d%3==2:
            m=(p[0]+p[1])//2;todo.extend([((p[0],m),v,d+1),((m,p[1]),v,d+1)])
        else:
            m=(v[0]+v[1])//2;todo.extend([(p,(v[0],m),d+1),(p,(m,v[1]),d+1)])
    return best,count

def step(h,F0,ur,ui,eps):
    # F(v,p) approximates f_h(X0+v/D), 0<=v<=1. Exact f' = 1-h*f.
    ff=[F0,(1-h*F0).scale(F(1,D))]
    for k in range(2,M+1):ff.append((h*ff[-1]).scale(F(-1,D*k)))
    ferr=[]
    for j in range(4):
        # Taylor remainder for jth X derivative: |f^(M+1)|<=3/70^M.
        tail=F(3,70**M*D**(M+1-j)*factorial(M+1-j))
        ferr.append(sum(ff[k].e*FALL[j][k] for k in range(j,M+1))+fracceil(tail))
    Fnext=Ball([sum(f.p[j] for f in ff) for j in range(L+1)],ferr[0])
    UR=[ur];UI=[ui];er=[enc(ur)];ei=[enc(ui)];res=[0]*4
    for k in range(2*M+1):
        lo=max(0,k-M);hi=min(k,len(UR)-1)
        # At construction time for k<M both indices are available. At
        # higher k only coefficients of degree <=M are present.
        # Sum of absolute coefficient bounds certifies no digit carry.
        bound=sum((norm(UR[i])*norm(UR[k-i])+norm(UI[i])*norm(UI[k-i])+2*norm(UR[i])*norm(UI[k-i])) for i in range(lo,hi+1))
        assert bound<HALF
        cr=dec(sum(er[i]*er[k-i]-ei[i]*ei[k-i] for i in range(lo,hi+1)),2*L+1)
        ci=dec(2*sum(er[i]*ei[k-i] for i in range(lo,hi+1)),2*L+1)
        if k<=M:
            for j in range(L+1):cr[j]-=S*ff[k].p[j]
        if k<M:
            den=2*D*(k+1)*S
            rr=[-v//den for v in cr[:L+1]];ii=[-v//den for v in ci[:L+1]]
            UR.append(rr);UI.append(ii);er.append(enc(rr));ei.append(enc(ii))
            for j in range(L+1):cr[j]+=den*rr[j];ci[j]+=den*ii[j]
        nk=norm(cr)+norm(ci)
        for j in range(4):res[j]+=nk*FALL[j][k]
    rho=[ceildiv(res[j],2*S)+ceildiv(ferr[j],2) for j in range(4)]
    # Uniform contraction on the whole step; actual Re u>0 by exact P.
    assert real_range(UR,0)[0]>0, (tuple(v/S for v in real_range(UR,0)), [u[0]/S for u in UR], [norm(u)/S for u in UR])
    E=[eps+ceildiv(rho[0],D)]
    # Differentiate delta'=-U*delta-delta^2/2-rho and use l1 norm bounds.
    for r in range(4):
        a=sum(comb(r,j)*(mag_deriv(UR,j)+mag_deriv(UI,j))*E[r-j] for j in range(r+1))
        b=sum(comb(r,j)*E[j]*E[r-j] for j in range(r+1))
        E.append(rho[r]+ceildiv(2*a+b,2*S))
    def rng(U,j):
        a,b=real_range(U,j);return a-E[j],b+E[j]
    W=[(w_range(UR,h,j,E),w_range(UI,h,j,E)) for j in range(3)]
    # H=3 Re u'+2 Re (W''/W-(W'/W)^2), or
    # R=Re u Im u-(2/3) Im (W''/W-(W'/W)^2).
    try:
        K=cd(W[1],W[0]);K=cs(cd(W[2],W[0]),cm(K,K))
        H=ia(isc(rng(UR,1),3),isc(K[0],2))
        R=isu(im(rng(UR,0),rng(UI,0)),isc(K[1],F(2,3)))
    except AssertionError:
        H=R=(-S,S)
    if max(H[0],R[0])<=0:
        best,count=refined_sign(UR,UI,h,E)
    else:best,count=max(H[0],R[0]),1
    return (Fnext,[sum(v[j] for v in UR) for j in range(L+1)],[sum(v[j] for v in UI) for j in range(L+1)],E[0]),(best,count,E[0],rho[0])

def run(cell):
    h,f,ur,ui,eps=init(cell)
    print('cell',cell,'initial error',eps/S,flush=True)
    best=S*100;mxrho=0;leaves=0;refined=0
    for j in range((XHI-XLO)*D):
        out,info=step(h,f,ur,ui,eps)
        if out is None:
            print('FAIL',cell,XLO+j/D,'error',eps/S,'detail',info,flush=True)
            raise AssertionError('sign/denominator failure')
        f,ur,ui,eps=out;lb,count,E,rho=info
        best=min(best,lb);mxrho=max(mxrho,rho);leaves+=count;refined+=count>1
        if j%160==159:print('at',XLO+(j+1)/D,'eps',eps/S,'min',best/S,'rho',mxrho/S,flush=True)
    print('PASS',cell,'boxes',j+1,'leaves',leaves,'refined',refined,'min',best/S,'error',eps/S,flush=True)

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 0
    hi=int(sys.argv[2]) if len(sys.argv)>2 else CELLS
    assert 0<=lo<hi<=CELLS
    for c in range(lo,hi):run(c)
