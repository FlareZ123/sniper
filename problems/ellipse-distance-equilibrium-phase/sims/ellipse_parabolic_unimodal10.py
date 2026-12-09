#!/usr/bin/env python3
"""Integer intervals for parabolic scale elasticity, crossing maximum and transition ratio.
Uses the A23 positive-obstacle equation on [0,4], support [0,b], 3<b<27/8.
All tests exact, integer fixed-point endpoints and explicit int64 overflow guards.
"""
from math import isqrt
import sys
import numpy as np
D=int(sys.argv[1]) if len(sys.argv)>1 else 512
assert D>=256 and D%256==0 and D<=2048 and (D&(D-1))==0
Q=1<<23
N=4*D
BATCH=64
LIM=2**63-1

def cd(a,b):return -((-a)//b)
def guard(a,b):
    a=int(np.max(np.abs(a))) if isinstance(a,np.ndarray) else abs(int(a))
    b=int(np.max(np.abs(b))) if isinstance(b,np.ndarray) else abs(int(b))
    assert a*b<=LIM,(a,b)

def rat(n,d=1):return n*Q//d,cd(n*Q,d)
def plus(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return plus(a,neg(b))
def mul(a,b):
    for i in a:
        for j in b:guard(i,j)
    t=[i*j for i in a for j in b]
    return np.minimum.reduce(t)//Q,cd(np.maximum.reduce(t),Q)
def scl(a,n,d=1):
    if n<0:return scl(neg(a),-n,d)
    guard(a[0],n);guard(a[1],n)
    return a[0]*n//d,cd(a[1]*n,d)
def square(a):
    guard(a[0],a[0]);guard(a[1],a[1]);
    lo=np.where(a[0]>=0,a[0]**2,np.where(a[1]<=0,a[1]**2,0));hi=np.maximum(a[0]**2,a[1]**2)
    return lo//Q,cd(hi,Q)

def wt(m,p):return isqrt((Q*Q*(2*D)**(2*p))//(((2*D)**2+m*m)**p))
ws={p:np.array([wt(i,p) for i in range(8*D+2)],dtype=np.int64) for p in (3,5,7,9)}
def wi(p,al,ah):return ws[p][ah],ws[p][al]+1

def sval(i):return isqrt((Q*Q*(i*i+D*D))//(D*D))
S=np.array([sval(i) for i in range(N+1)],dtype=np.int64)
def vb(i):
    z=isqrt((Q*Q*(i*i+2*D*D)**2)//(D*D*(i*i+4*D*D)))
    t=Q*i//D
    return (z-t)//2,cd(z+1-t,2)
v=np.array([vb(i) for i in range(N+1)],dtype=np.int64)
def vpb(i):
    z=isqrt((Q*Q*i*i*(i*i+6*D*D)**2)//((i*i+4*D*D)**3))
    return (z-Q)//2,cd(z+1-Q,2)
vp=np.array([vpb(i) for i in range(N+1)],dtype=np.int64)
def vppb(i):
    z=isqrt((144*Q*Q*D**10)//((i*i+4*D*D)**5))
    return z,z+1
vpp=np.array([vppb(i) for i in range(N+1)],dtype=np.int64)

def boxes(first,last,point=False):
    i=np.arange(first,last,dtype=np.int64)[:,None];j=np.arange(N,dtype=np.int64)[None,:]
    # target [i/D,(i+1)/D], or target point i/D
    dl=i-j-1;dh=i-j+(0 if point else 1);sl=i+j;sh=i+j+(1 if point else 2)
    al=np.where(dl>=0,dl,np.where(dh<=0,-dh,0));ah=np.maximum(np.abs(dl),np.abs(dh))
    return dl,dh,sl,sh,al,ah

def kernel(first,last,point=False,order=0):
    dl,dh,sl,sh,al,ah=boxes(first,last,point)
    # Q divisible by D; all coordinate endpoints exact.
    u=(dl*(Q//D),dh*(Q//D));s=(sl*(Q//D),sh*(Q//D));au=(al*(Q//D),ah*(Q//D))
    wu=wi(3,al,ah);wv=wi(3,sl,sh)
    K=sub(mul(s,wu),mul(au,wv));K=(np.maximum(0,K[0]),K[1])
    assert np.all(K[0]<=K[1])
    if not order:return K
    # |u|'=sign(u) outside the diagonal (both signs if cell touches it).
    sig=(np.where(dl>=0,Q,-Q),np.where(dh<=0,-Q,Q))
    # If dl=dh=0 this would be inconsistent, but source cell positive width.
    assert np.all(sig[0]<=sig[1])
    wpu=scl(mul(u,wi(5,al,ah)),-3,4);wpv=scl(mul(s,wi(5,sl,sh)),-3,4)
    Kp=sub(plus(wu,mul(s,wpu)),plus(mul(sig,wv),mul(au,wpv)))
    if order==1:return K,Kp
    wppu=plus(scl(wi(5,al,ah),-3,4),scl(mul(square(u),wi(7,al,ah)),15,16))
    wppv=plus(scl(wi(5,sl,sh),-3,4),scl(mul(square(s),wi(7,sl,sh)),15,16))
    Kpp=sub(plus(scl(wpu,2),mul(s,wppu)),plus(scl(mul(sig,wpv),2),mul(au,wppv)))
    if order==2:return K,Kp,Kpp
    u3=mul(square(u),u);s3=mul(square(s),s)
    wpppu=sub(scl(mul(u,wi(7,al,ah)),45,16),scl(mul(u3,wi(9,al,ah)),105,64))
    wpppv=sub(scl(mul(s,wi(7,sl,sh)),45,16),scl(mul(s3,wi(9,sl,sh)),105,64))
    Kppp=sub(plus(scl(wppu,3),mul(s,wpppu)),plus(scl(mul(sig,wppv),3),mul(au,wpppv)))
    return K,Kp,Kpp,Kppp

def integ(K,lo,hi):
    l,h=K
    # Guard entire signed row sum by max absolute kernel times sum of F upper.
    B=max(int(np.max(np.abs(l))),int(np.max(np.abs(h))))
    assert B*int(np.sum(hi,dtype=np.int64))<=LIM
    den=8*D*Q
    return (np.maximum(l,0)@lo+np.minimum(l,0)@hi)//den,cd(np.maximum(h,0)@hi+np.minimum(h,0)@lo,den)

K0=np.empty((N,N),dtype=np.int64);K1=np.empty_like(K0)
for i in range(0,N,BATCH):
    j=min(N,i+BATCH);K0[i:j],K1[i:j]=kernel(i,j)
lo=np.zeros(N,dtype=np.int64)
hi=np.minimum(Q//2,cd(np.maximum(0,v[:N,1])*Q,S[:N]))
for _ in range(50):
    a,b=integ((K0,K1),lo,hi)
    newlo=(np.maximum(0,v[1:N+1,0]-b)*Q)//(S[1:]+1)
    newhi=cd(np.maximum(0,v[:N,1]-a)*Q,S[:N])
    lo=np.maximum(lo,newlo);hi=np.minimum(hi,newhi)
    assert np.all((0<=lo)&(lo<=hi)&(hi<=Q//2))
print('enclosure max width',int(np.max(hi-lo)), '/',Q,flush=True)
# Evaluate H at grid points in certified cutoff interval.
start=3*D;end=27*D//8
hs=[]
for i in range(start,end+1,BATCH):
    j=min(end+1,i+BATCH);hs.append(sub((v[i:j,0],v[i:j,1]),integ(kernel(i,j,True),lo,hi)))
hl=np.concatenate([h[0] for h in hs]);hh=np.concatenate([h[1] for h in hs]);
a=start+int(np.flatnonzero(hl>0)[-1]);b=start+int(np.flatnonzero(hh<0)[0]);assert a<b
print('cutoff bracket',a,b,'/',D, 'sign endpoints',int(hl[a-start]),int(hh[b-start]), '/',Q,flush=True)
# H'' regular part. At b, cusp term vanishes exactly since F(b)=0.
# H' and H'' on each target cell; v'' decreases, v' increases.
def eval_cells(a,b):
    H=[];Hp=[];Hpp=[]
    for i in range(a,b,BATCH):
        j=min(b,i+BATCH);k,kp,kpp=kernel(i,j,False,2)
        H.append(sub((v[i+1:j+1,0],v[i:j,1]),integ(k,lo,hi)))
        Hp.append(sub((vp[i:j,0],vp[i+1:j+1,1]),integ(kp,lo,hi)))
        Hpp.append(sub((vpp[i+1:j+1,0],vpp[i:j,1]),integ(kpp,lo,hi)))
    def hull(L):return min(int(np.min(x[0])) for x in L),max(int(np.max(x[1])) for x in L)
    return hull(H),hull(Hp),hull(Hpp)
H,Hp,Hpp=eval_cells(a,b)
print('edge H,Hprime,Hsecond regular:',H,Hp,Hpp,'/',Q,flush=True)
assert Hp[1]<0
# Edge G(b)=-H'(b)/S(b). Guard and integer interval division.
def divpos(a,b):
    assert b[0]>0
    l,h=map(int,a);c,d=map(int,b)
    return min(l*Q//c,l*Q//d,h*Q//c,h*Q//d),max(cd(l*Q,c),cd(l*Q,d),cd(h*Q,c),cd(h*Q,d))
def s_range(a,b):return int(S[a]),int(S[b])+1
Gedge=divpos(neg(Hp),s_range(a,b))
# At b, G+b G' = [(2b^2/(1+b^2)-1) H' - b H'']/S.
X=(a*(Q//D),b*(Q//D));X2=square(X)
fac=divpos(sub(X2,rat(1)),plus(X2,rat(1)))
edgeSlopeNum=sub(mul(fac,Hp),mul(X,Hpp))
print('edge G interval',tuple(map(int,Gedge)),'/',Q,'edge slope numerator',tuple(map(int,edgeSlopeNum)),'/',Q,flush=True)
assert edgeSlopeNum[1]<0
# Test candidate ratios k: on [a/(D*k),b/(D*k)] inside support.
def G_range(aa,bb):
    H,Hp,_=eval_cells(aa,bb)
    assert H[0]>0
    X=(aa*(Q//D),bb*(Q//D));sr=s_range(aa,bb)
    # G=-H'/S+H*x/S^3.
    S3=mul(mul(sr,sr),sr)
    return plus(divpos(neg(Hp),sr),divpos(mul(H,X),S3))
for k in ((256,340,380,512) if D==2048 else (256,512)):
    aa=a//k;bb=cd(b,k);G=G_range(aa,bb)
    gap=sub(scl(Gedge,k),G)
    print('k',k,'G',tuple(map(int,G)),'kGedge-G',tuple(map(int,gap)),'/',Q,flush=True)
    if k==256: assert gap[1]<0
    if k==512: assert gap[0]>0
    if D==2048 and k==340: assert gap[1]<0
    if D==2048 and k==380: assert gap[0]>0
print('PASS exact edge negative scale slope and ratio bracket',flush=True)
if '--edge-only' in sys.argv:sys.exit(0)

# Independent scale-unimodality and log-elasticity certificate on all active cells.
# For v''' = -60*x/(x^2+4)^(7/2), bound the two factors separately.
def invS_pow(m):
    return np.array([isqrt((Q*Q*D**(2*m))//((i*i+D*D)**m)) for i in range(N+1)],dtype=np.int64)
si={m:invS_pow(m) for m in (1,3,5,7)}
def Ipow(m,i,j):return si[m][i+1:j+1],si[m][i:j]+1
vr=np.array([isqrt((Q*Q*D**14)//((i*i+4*D*D)**7)) for i in range(N+1)],dtype=np.int64)
JpL=[];JpU=[];JppL=[];JppU=[];EL=[];EU=[];GppU=[];GL=[]
for i in range(0,b,BATCH):
    j=min(b,i+BATCH);k,kp,kpp,kppp=kernel(i,j,False,3)
    H=sub((v[i+1:j+1,0],v[i:j,1]),integ(k,lo,hi))
    Hp=sub((vp[i:j,0],vp[i+1:j+1,1]),integ(kp,lo,hi))
    Hrpp=sub((vpp[i+1:j+1,0],vpp[i:j,1]),integ(kpp,lo,hi))
    ind=np.arange(i,j,dtype=np.int64);X=(ind*(Q//D),(ind+1)*(Q//D));X2=square(X)
    F=(lo[i:j],hi[i:j])
    m=Ipow(1,i,j);mp=neg(mul(X,Ipow(3,i,j)));mpp=mul(sub(scl(X2,2),rat(1)),Ipow(5,i,j))
    mppp=mul(sub(scl(X,9),scl(mul(X2,X),6)),Ipow(7,i,j))
    Fp=plus(mul(Hp,m),mul(H,mp))
    # K has cusp -|x-y|w(x+y), giving +F(x)w(2x)/4 to H''.
    diag=wi(3,2*ind,2*(ind+1));diagp=scl(mul(scl(X,2),wi(5,2*ind,2*(ind+1))),-3,4)
    Hpp=plus(Hrpp,scl(mul(diag,F),1,4))
    Fpp=plus(plus(mul(Hpp,m),scl(mul(Hp,mp),2)),mul(H,mpp))
    vthird=scl(mul(X,(vr[i+1:j+1],vr[i:j]+1)),-60)
    Hrppp=sub(vthird,integ(kppp,lo,hi))
    # Distributional third derivative: H''' correction w'(2x)F+w(2x)F'/4.
    Hppp=plus(Hrppp,plus(mul(diagp,F),scl(mul(diag,Fp),1,4)))
    Fppp=plus(plus(mul(Hppp,m),scl(mul(Hpp,mp),3)),plus(scl(mul(Hp,mpp),3),mul(H,mppp)))
    Jp=neg(plus(Fp,mul(X,Fpp)));Jpp=neg(plus(scl(Fpp,2),mul(X,Fppp)))
    E=plus(mul(Fp,Fpp),mul(X,sub(mul(Fp,Fppp),square(Fpp))))
    JpL.extend(map(int,Jp[0]));JpU.extend(map(int,Jp[1]));JppL.extend(map(int,Jpp[0]));JppU.extend(map(int,Jpp[1]));EL.extend(map(int,E[0]));EU.extend(map(int,E[1]));GppU.extend(map(int,neg(Fppp)[1]));GL.extend(map(int,neg(Fp)[0]))
# All sign-uncertain J' cells must lie in one short bracket; outside signs strict.
L=next(i for i,j in enumerate(JpL) if j<=0)
U=max(i for i,j in enumerate(JpU) if j>=0)+1
assert 0<L<U<a
assert min(JpL[:L])>0 and max(JpU[U:])<0
assert max(JppU[L:U])<0
print('scale maximum bracket',L,U,'/',D,'Jprime positive lower',min(JpL[:L]),'negative upper',max(JpU[U:]),'Jsecond upper',max(JppU[L:U]),'/',Q,flush=True)
# Optional stronger elasticity check. Near x=0 use G''<0 and G'(0)=0,
# hence both G G' and x(G G''-G'^2) strictly negative for x>0.
T=0
while T<len(GppU) and GppU[T]<0:T+=1
bad=[i for i in range(T,len(EU)) if EU[i]>=0]
print('tip Gsecond strictly negative cells',T,'/',D,'elasticity inconclusive cells',len(bad),'first,last', (bad[0],bad[-1]) if bad else None,'max upper outside tip',max(EU[T:]),'/',Q,flush=True)
assert T>0 and T<len(GppU) and not bad
assert min(GL)>0
print('tip Gsecond maximum upper',max(GppU[:T]),'minimum density lower',min(GL),'/',Q,flush=True)
print('PASS exact strict log-scale elasticity',flush=True)
print('PASS exact scale unimodality',flush=True)
