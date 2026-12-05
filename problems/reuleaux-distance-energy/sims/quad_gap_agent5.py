#!/usr/bin/env python3
"""High-precision independent Finch Q1 interval certificate, Agent5.
The binary128 C++ verifier checks every nodal residual (LU only proposes).
Python checks exact rational moments, analytic constants, antiderivatives,
all final scalar intervals and the strict rational endpoint comparisons.
Run without -O. Requires g++/libquadmath/OpenMP and scipy OpenBLAS (proposal).
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','4')
os.environ.setdefault('OMP_NUM_THREADS','4')
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import subprocess, sys, bisect, time
import mpmath as mp
import scipy

N=68; Q=82; M=2*Q-N; DEN=1<<350; DEL=F(1,1<<300)
EPS=F(1,3**134); A0=F('0.0007708517254161'); B0=F('0.0007708517254169')
RHO=F(13,4); RPOS=F(16); LEB=3*N; LH=2*3**(N-1)
DIR=Path(__file__).resolve().parent
WORK=DIR/'quad_agent5_work'; WORK.mkdir(exist_ok=True)
EXE=WORK/'quad_gap_agent5'
LIB=next((Path(scipy.__file__).resolve().parent.parent/'scipy.libs').glob('libscipy_openblas*.so'))

# All scalar interval arithmetic below is exact rational. Only square roots
# are enclosed by integer square roots at a fixed absolute dyadic precision.
class RI:
    def __init__(self,a,b=None):self.a=F(a); self.b=F(a if b is None else b);assert self.a<=self.b
    def __add__(x,y):y=ri(y);return RI(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return RI(-x.b,-x.a)
    def __sub__(x,y):return x+-ri(y)
    def __rsub__(x,y):return ri(y)+-x
    def __mul__(x,y):
        y=ri(y);p=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b];return RI(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(x,y):y=ri(y);assert y.a>0;return x*RI(1/y.b,1/y.a)
    def __rtruediv__(x,y):return ri(y)/x
    def sq(x):return RI(0 if x.a<=0<=x.b else min(x.a*x.a,x.b*x.b),max(x.a*x.a,x.b*x.b))
    def sqrt(x):
        assert x.a>=0
        def floor(q):return isqrt((q.numerator<<640)//q.denominator)
        return RI(F(floor(x.a),1<<320),F(floor(x.b)+1,1<<320))
    def absmax(x):return max(abs(x.a),abs(x.b))
    def widen(x,e):e=ri(e);assert e.a>=0;return RI(x.a-e.b,x.b+e.b)
    def mid(x):return (x.a+x.b)/2
    def __repr__(x):return '['+show(x.a)+', '+show(x.b)+']'
def ri(x):return x if isinstance(x,RI) else RI(x)
def show(x,n=42):
    # Display only; exact comparisons are made before reporting.
    return mp.nstr(mp.mpf(x.numerator)/x.denominator,n)

# Exact hex transfer to/from IEEE binary128. Every sent endpoint is itself
# representable; no arbitrary decimal-to-float rounding assumption.
def dyadic_hex(n,e):
    if n==0:return '0x0p+0'
    return ('-' if n<0 else '')+'0x'+format(abs(n),'x')+'p'+('%+d'%e)
def qpair(x):
    x=F(x)
    if x==0:return ('0x0p+0','0x0p+0')
    if x<0:
        a,b=qpair(-x);return ('-'+b,'-'+a)
    a,b=x.numerator,x.denominator;e=a.bit_length()-b.bit_length()
    if (e>=0 and a<(b<<e)) or (e<0 and (a<<(-e))<b):e-=1
    p=e-112;assert -16382<e<16383
    if p>=0:k,r=divmod(a,b<<p)
    else:k,r=divmod(a<<(-p),b)
    assert (1<<112)<=k<(1<<113)
    return dyadic_hex(k,p),dyadic_hex(k+bool(r),p)
def qhex(s):
    sign=-1 if s.startswith('-') else 1
    if sign<0:s=s[1:]
    m,p=s.lower().split('p'); assert m.startswith('0x');m=m[2:];w=m.split('.')
    f=w[1] if len(w)>1 else '';n=sign*int(w[0]+f,16);e=int(p)-4*len(f)
    return F(n<<e) if e>=0 else F(n,1<<(-e))
def putq(f,x):
    if isinstance(x,RI):a=qpair(x.a)[0];b=qpair(x.b)[1]
    else:a,b=qpair(x)
    f.write(a+' '+b+'\n')

# Rationalized proposals; exact integer moment tests, no trust in mp quadrature.
def nodes():
    mp.mp.dps=145
    rnd=lambda v:int(mp.nint(v*DEN))
    zn=[rnd(mp.cos(mp.pi*(2*i+1)/(2*N))) for i in range(N)]
    uu,ww=mp.gauss_quadrature(Q,'legendre');un=[rnd(x) for x in uu];wn=[rnd(x) for x in ww]
    assert len(set(zn))==N and all(abs(x)<DEN for x in zn+un) and all(x>0 for x in wn)
    powers=[1]*Q;dk=DEN
    for k in range(2*Q):
        S=sum(w*p for w,p in zip(wn,powers))
        err=abs((k+1)*S-(0 if k%2 else 2)*dk)
        assert (err<<300)<(k+1)*dk,(k,err)
        powers=[p*u for p,u in zip(powers,un)];dk*=DEN
    print('PASS exact moments',2*Q,'delta=2^-300',flush=True)
    return [F(x,DEN) for x in zn],[F(x,DEN) for x in un],[F(x,DEN) for x in wn]

def check_constants():
    # A23's algebraic enlarged disks: C roots have modulus >=1/sqrt(3),
    # whereas B roots have nonpositive real part. Use rational H<.268,
    # 1/sqrt(3)>.577, r-H>1.464; all strict numerical inequalities below exact.
    h=F(268,1000); sep=F(577,1000)-h; rh=F(1464,1000)
    assert F(9,10)*h/sep<F(4,5)
    assert (1+F(9,10)*h)**3/(1-F(9,10))**3<2048
    assert (1+F(9,10))**2*(1+F(9,10)*h/rh)**2/((1-F(9,10)*h)**3*(1-F(9,10))**3)<16384
    assert (1+F(4,5))**4/((1-F(9,10)*h)**3*(1-F(4,5))**3)<16384
    assert h/2/sep<F(44,100) and h/2/rh<F(1,10) and h/2<F(14,100)
    # New ratio-3 real cell comparisons; q perturbation <=q_center/2.
    assert F(1,4)*F(9,10)**2/((1+F(14,100))**3*F(3,2)**3)>F(1,256)
    assert (1-F(44,100))**4/((1+F(14,100))**3*(1+F(44,100))**3)>F(1,256)
    assert (RHO+1/RHO)/4<F(9,10) and (RPOS+1/RPOS)/18<F(9,10)
    assert (F(14)+F(1,14))/32<F(1,2)
    # D,DV,Dw disk bounds. |p|<1.9H and sqrt|1+p^2|>.86.
    P=F(19,10)*h; assert 1-P*P>F(86,100)**2
    assert 2*h/(1-P*P)<1
    assert 2+2*(1+h*P)/F(86,100)<5
    assert (1+P)/F(86,100)<2
    print('PASS enlarged analytic disk constants and ratio-3 real bounds',flush=True)

REL=128*16384*(20*RHO**(-M-1)/(1-1/RHO)+2*DEL*LH/(1-3/RHO))
QERR=10*RHO**(-M-1)/(1-1/RHO)+DEL*LH/(1-3/RHO)
OBS=lambda rho:2*(1+LEB)*2600*rho**(-N)/(1-1/rho)
GAPOBS=2*(1+LEB)*5000*F(14)**(-N)/(1-F(1,14))
assert REL<F(1,10**38)
# Signed tail: log(1/EPS)=134 log3<148, K<=3/y+11.
TAIL=RI(EPS).sqrt()*(1+2*(3*148+11))

def geom(d,ratio):
    a=[d]
    while a[-1]<1:a.append(min(F(1),a[-1]*ratio))
    return a

def mesh(d,pos,z,u,w):
    cs=geom(d,F(5,4) if pos else F(3));m=[(a+b)/2 for a,b in zip(cs,cs[1:])];b=[(bb-aa)/2 for aa,bb in zip(cs,cs[1:])]
    assert all(bb<=mm/(9 if pos else 2) for mm,bb in zip(m,b))
    xx=[mm+bb*v for mm,bb in zip(m,b) for v in z];yy=[mm+bb*v for mm,bb in zip(m,b) for v in u];ww=[bb*v for bb in b for v in w]
    return cs,xx,yy,ww

def readout(path):
    lines=path.read_text().splitlines();i=0;v={}
    while i<len(lines):
        p=lines[i].split();i+=1;k=p[0]
        if k=='DONE':assert i==len(lines);return v
        if k in ('COEFF','PCOEFF'):
            count=int(p[1]);v[k]=[qhex(x) for x in lines[i:i+count]];i+=count
        else:assert len(p)==3;v[k]=RI(qhex(p[1]),qhex(p[2]))
    raise ValueError('incomplete output')

def solve(tag,d,pos,z,u,w):
    cs,x,y,W=mesh(d,pos,z,u,w);inp=WORK/(tag+'.in');out=WORK/(tag+'.out')
    with inp.open('w') as f:
        f.write(f'{N} {Q} {len(cs)-1} {int(pos)}\n')
        for vals in (z,u,x,y,W):
            for v in vals:putq(f,v)
        for v in (REL,OBS(RPOS if pos else RHO),0 if pos else TAIL,QERR,GAPOBS,d):putq(f,v)
    print('BEGIN',tag,'d=',show(d),'cells',len(cs)-1,flush=True)
    subprocess.run([str(EXE),'solve',str(inp),str(out),str(LIB)],check=True)
    a=readout(out);a['cells']=cs;a['d']=d
    # Independently check all coefficient norms and exact polynomial-degree premises.
    a['norms']=[sum(abs(v) for v in a['COEFF'][i:i+N]) for i in range(0,len(a['COEFF']),N)]
    assert len(a['norms'])==len(cs)-1 and max(a['norms'])<2
    if pos:
        a['Fpoly']=antiderivative(a['PCOEFF']);a['Fnorms']=[sum(abs(x) for x in p) for p in a['Fpoly']]
        assert max(a['Fnorms'])<1
        phi=sum(v*(-1)**k for k,v in enumerate(a['Fpoly'][0]));a['phi']=RI(phi).widen(a['Perror']/2)
        print('Phi',tag,a['phi'],'Fnorm max',show(max(a['Fnorms'])),flush=True)
    k=8-a['V'];a['C']=1/(3*k+6*a['B']);a['atom']=a['C']*k;a['W']=6*a['C']*a['W0'];assert a['C'].a>0 and a['atom'].a>0
    return a

# Exact Chebyshev-to-monomial conversion and cellwise F(v)=int_v^1(t-v)P(t)dt.
T=[[F(1)],[F(0),F(1)]]
for k in range(2,N):
    a=[F(0)]+[2*x for x in T[-1]]
    for i,x in enumerate(T[-2]):a[i]-=x
    T.append(a)
assert max(sum(abs(x) for x in p) for p in T)<=3**(N-1)
def antiderivative(cp):
    assert len(cp)==8*N
    P=[]
    for j in range(8):
        p=[F(0)]*N
        for k,c in enumerate(cp[j*N:(j+1)*N]):
            for i,t in enumerate(T[k]):p[i]+=c*t
        P.append(p)
    polys=[None]*8;mass=moment=F(0);b=F(1,16)
    for j in range(7,-1,-1):
        p=P[j];m=F(2*j+1,16);h=[F(0)]*(N+2)
        h[0]=b*b*sum(p[k]/(k+2) for k in range(N))+moment-m*mass
        h[1]=-b*b*sum(p[k]/(k+1) for k in range(N))-b*mass
        for k in range(N):h[k+2]=b*b*p[k]/((k+1)*(k+2))
        polys[j]=h
        mp0=sum(2*p[k]/(k+1) for k in range(0,N,2));mp1=sum(2*p[k]/(k+2) for k in range(1,N,2))
        moment+=b*m*mp0+b*b*mp1;mass+=b*mp0
    return polys

def gap_integral(s,p,u,w):
    A=p['d'];cs=s['cells'];polys=p['Fpoly'];norms=p['Fnorms'];e=s['error'];pe=p['Perror']
    bounds=sorted(set([v for v in cs if v<A]+[A*j/8 for j in range(1,9)]));inp=WORK/'integral.in';out=WORK/'integral.out';hab=F(0)
    with inp.open('w') as f:
        f.write(f'{N} {Q} {len(cs)-1} {len(bounds)-1}\n')
        for c in s['COEFF']:
            aa,bb=qpair(c);assert aa==bb;f.write(aa+'\n')
        f.write(str(N+2)+'\n')
        for pol in polys:
            for v in pol:putq(f,v)
        for l,h in zip(bounds,bounds[1:]):
            m=(l+h)/2;b=(h-l)/2;i=bisect.bisect_right(cs,m)-1;j=min(7,int(8*m/A));cm=(cs[i]+cs[i+1])/2;cr=(cs[i+1]-cs[i])/2;fm=A*F(2*j+1,16);fr=A/16
            assert abs(m-cm)+b<=cr and abs(m-fm)+b<=fr
            f.write(f'{i} {j}\n')
            for v,weight in zip(u,w):
                x=m+b*v
                for q in (x,b*weight,(x-cm)/cr,(x-fm)/fr):putq(f,q)
            hab+=(h-l)*s['norms'][i]
    subprocess.run([str(EXE),'integrate',str(inp),str(out)],check=True)
    J=readout(out)['Jraw'];assert (N-1)+(N+1)+14<=2*Q-1
    # Exact moments with binomial weight through x^14; norm <=2, tail <1e-48.
    H=2-RI(3).sqrt();assert (H*A).sq().b<F(1,10**7)
    qerr=A*(F(6,10**48)+2*DEL*LH)
    wnorm=sum(2*norms[j]*(RI(A*F(j+1,8)).sqrt()-RI(A*F(j,8)).sqrt()) for j in range(8))
    herr=e*wnorm;perr=pe/2*(hab+2*e*RI(A).sqrt());J=J.widen(qerr+herr+perr)
    print('J full',J,'signed error',herr,'forcing error',perr,'quadrature error',show(qerr),flush=True)
    return J

def main():
    check_constants();z,u,w=nodes()
    # Already verified weighted Schur bound. Recompute the pinned independent
    # Q3 rectangle + analytic tail certificate unless explicit debugging mode.
    from free_boundary_agent16 import schur
    schur()
    subprocess.run(['g++','-O3','-std=c++17','-fopenmp','-fno-fast-math','-ffp-contract=off',str(DIR/'quad_gap_agent5.cpp'),'-lquadmath','-ldl','-o',str(EXE)],check=True)
    print('REL',show(REL),'QERR',show(QERR),'OBS signed',show(OBS(RHO)),'tail',TAIL,flush=True)
    # Secant proposal ONLY. The actual bracket is proved by endpoint signs.
    p0=solve('old_left',A0,True,z,u,w);p1=solve('old_right',B0,True,z,u,w)
    assert p0['phi'].b<0<p1['phi'].a
    f0=p0['phi'].mid();f1=p1['phi'].mid();center=(A0*f1-B0*f0)/(f1-f0)
    grid=10**30;center=F(round(center*grid),grid);step=F(1,10**23);A=center-step;B=center+step
    assert A0<A<B<B0;print('PROPOSE new rational bracket',A,B,flush=True)
    p=solve('new_left',A,True,z,u,w);q=solve('new_right',B,True,z,u,w)
    assert p['phi'].b<0<q['phi'].a
    first=p['norms'][0]+(p['error']/RI(A).sqrt()).b;t=first*(B-A);E=F(8,3)*45*t
    assert p['lowerpoly'].a>(p['error']+E).b/RI(A).sqrt().a
    tv=14*E+7*t;print('PASS refined root bracket',show(A),show(B),'TV upper',show(tv),flush=True)
    s=solve('signed',EPS,False,z,u,w);J=gap_integral(s,p,u,w)
    H=2-RI(3).sqrt();cos15=(RI(6).sqrt()+RI(2).sqrt())/4
    b=-8*p['C']*H.sq()*A*A*p['phi']/cos15
    trial=b*(p['W']-s['W'])-96*p['C']*s['C']*H.sq()*H*A*A*J
    correction=2*b.absmax()*tv;gap=trial-RI(0,correction)
    print('b',b,'Wdiff',p['W']-s['W'],'optimality correction',show(correction),flush=True)
    assert F('6.08990627737e-18')<gap.a<=gap.b<F('6.08990627758e-18')
    print('PASS binary128 continuum gap',gap,'relative width',show((gap.b-gap.a)/gap.a),flush=True)
    # Machine-readable exact endpoints for independent checks.
    (WORK/'final.txt').write_text(str(gap.a)+'\n'+str(gap.b)+'\n')
if __name__=='__main__':main()
