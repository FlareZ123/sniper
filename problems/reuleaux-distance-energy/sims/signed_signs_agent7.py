"""Computer-assisted finite sign alternation for the signed Reuleaux equilibrium.
Candidate discovery uses SciPy/NumPy. Verification uses rational polynomial identities
and binary64 outward intervals, assuming IEEE 754 round-to-nearest + correctly rounded sqrt.
"""
import numpy as np
from fractions import Fraction as F
from scipy.linalg import solve
from time import monotonic
N=22; EPS=1e-32
if not __debug__: raise RuntimeError('Run without -O')

def mulpoly(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def polydiff(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]-=x
    return c

def prod(nodes):
    p=[F(1)]
    for z in nodes:p=mulpoly(p,[-z,F(1)])
    return p

def down(x):return np.nextafter(x,-np.inf)
def up(x):return np.nextafter(x,np.inf)
def iv(x):return (np.asarray(x,dtype=np.float64),)*2

def qiv(x):
    y=float(x);q=F.from_float(y)
    return (np.nextafter(y,-np.inf) if q>x else y,np.nextafter(y,np.inf) if q<x else y)

def qarr(xs):
    a=np.asarray([qiv(x) for x in xs]);return a[:,0],a[:,1]

def add(a,b):return down(a[0]+b[0]),up(a[1]+b[1])
def sub(a,b):return down(a[0]-b[1]),up(a[1]-b[0])
def pmul(a,b):
    assert np.all(a[0]>=0) and np.all(b[0]>=0)
    return np.maximum(0,down(a[0]*b[0])),up(a[1]*b[1])
def mul(a,b):
    x=a[0]*b[0];y=a[0]*b[1];z=a[1]*b[0];w=a[1]*b[1]
    return down(np.minimum(np.minimum(x,y),np.minimum(z,w))),up(np.maximum(np.maximum(x,y),np.maximum(z,w)))
def pdiv(a,b):
    assert np.all(a[0]>=0) and np.all(b[0]>0)
    return np.maximum(0,down(a[0]/b[1])),up(a[1]/b[0])
def clamp(a):return np.maximum(a[0],0),np.maximum(a[1],0)
def psqrt(a):
    assert np.all(a[0]>=0)
    return np.maximum(0,down(np.sqrt(a[0]))),up(np.sqrt(a[1]))
def cubehalf(a):return pmul(a,psqrt(a))
def pair_sum(a,axis=-1):
    l,h=a;l=np.moveaxis(l,axis,-1);h=np.moveaxis(h,axis,-1)
    while l.shape[-1]>1:
        m=l.shape[-1]//2;ll=down(l[...,:2*m:2]+l[...,1:2*m:2]);hh=up(h[...,:2*m:2]+h[...,1:2*m:2])
        if l.shape[-1]%2:ll=np.concatenate((ll,l[...,-1:]),axis=-1);hh=np.concatenate((hh,h[...,-1:]),axis=-1)
        l,h=ll,hh
    return l[...,0],h[...,0]

# Rational interpolation nodes approximate Chebyshev roots; validity checked algebraically.
zs=[F(round(10**15*np.cos((2*j+1)*np.pi/(2*N))),10**15) for j in range(N)]
P=prod(zs);T0=[F(1)];T1=[F(0),F(1)]
for j in range(2,N+1):T0,T1=T1,polydiff([F(0)]+[2*x for x in T1],T0)
assert sum(abs(x) for x in polydiff(P,[x*F(1,2**(N-1)) for x in T1]))<=F(1,2**(N-1))
L=[]
for i,z in enumerate(zs):
    p=prod(zs[:i]+zs[i+1:]);d=F(1)
    for j,w in enumerate(zs):
        if i!=j:d*=z-w
    L.append([x/d for x in p])
# Markov inequality gives sup bound from dyadic samples: nearest sample distance 1/2048.
xx=iv(np.arange(-2048,2049)/2048)
leb=np.zeros(4097)
for p in L:
    a=iv(np.zeros(4097))
    for c in reversed(p):a=add(mul(a,xx),qiv(c))
    bound=max(np.max(abs(a[0])),np.max(abs(a[1])))
    assert bound < 2*(1-(N-1)**2/2048)
    leb=up(leb+np.maximum(abs(a[0]),abs(a[1])))
assert np.max(leb)<5*(1-(N-1)**2/2048)
LEB=5
M=[]
for p in L:
    row=[]
    for q in L:
        v=mulpoly(p,q);row.append(sum((2*c/F(j+1) for j,c in enumerate(v) if j%2==0),F(0)))
    M.append(row)
MF=np.asarray([[float(x) for x in row] for row in M]);MI=tuple(z.reshape(N,N) for z in qarr([x for row in M for x in row]))
# Exact dyadic cell grid. Ratio <=5/4 checked rationally; round toward zero.
e=[EPS]
while e[-1]<1:
    e.append(min(1.,np.nextafter(e[-1]*1.25,0.)))
e=list(map(F.from_float,e));assert e[-1]==1 and all(a<b and 4*b<=5*a for a,b in zip(e[:-1],e[1:]))
mid=[(a+b)/2 for a,b in zip(e[:-1],e[1:])];rad=[(b-a)/2 for a,b in zip(e[:-1],e[1:])]
X=[m+d*z for m,d in zip(mid,rad) for z in zs];xf=np.array(list(map(float,X)));xi=qarr(X);di=qarr(rad);df=np.array(list(map(float,rad)))
C=len(mid);K=C*N
print('nodes',K,'cells',C,flush=True)
# Real half-angle kernel in normalized coordinate x=p/(2-sqrt(3)).
r=np.sqrt(3.);h=2-r

def refl(p):return (1-r*p)/(r+p)
def jac(p):return 4/(r+p)**2

def J(p,q):
    B=p*p*(1-r*q+q*q)+p*q*(1-r*q)+q*q
    return q*q*(r-q)**2*(1+p*p)**1.5/(8*(1+q*q)**1.5*B**1.5)
def kern(x,y):
    p=h*x;q=h*y;pr=refl(p);qr=refl(q)
    return h*(J(p,q)+J(pr,q)+jac(q)*(J(p,qr)+J(pr,qr)))

def discover():
    A=np.empty((K,K),order='F')
    for i in range(0,K,64):
        v=kern(xf[i:i+64,None],xf[None,:]).reshape(-1,C,N)
        A[i:i+64]=(v@MF*df[None,:,None]).reshape(-1,K)
    A.flat[::K+1]+=1
    z=solve(A,np.ones(K),overwrite_a=True,check_finite=True)
    return z

# Interval kernel. Binary64 IEEE operations are outward rounded by nextafter.
RI=psqrt(iv(3.));HI=sub(iv(2.),RI)
def refi(p):return pdiv(clamp(sub(iv(1.),pmul(RI,p))),add(RI,p))
def jaci(p):return pdiv(iv(4.),pmul(add(RI,p),add(RI,p)))
def qfactors(q):
    q2=pmul(q,q);v=sub(iv(1.),pmul(RI,q));aa=add(v,q2);assert np.all(aa[0]>0)
    dd=pmul(q,clamp(v));nn=pmul(q2,pmul(sub(RI,q),sub(RI,q)));den=pmul(iv(8.),cubehalf(add(iv(1.),q2)))
    return aa,dd,q2,pdiv(nn,den)
def pfactors(p):
    p2=pmul(p,p);return p,p2,cubehalf(add(iv(1.),p2))
def Ji(P,Q):
    p,p2,n=P;a,d,q2,v=Q
    B=add(add(pmul(p2,a),pmul(p,d)),q2)
    return pdiv(pmul(n,v),cubehalf(B))
def shape(a,kind):return tuple(x[:,None] if kind=='p' else x[None,:] for x in a)
q=pmul(HI,xi);qr=refi(q);qj=jaci(q)
Q=tuple(shape(a,'q') for a in qfactors(q));Qr=tuple(shape(a,'q') for a in qfactors(qr));Qj=shape(qj,'q')
def ki(x):
    p=pmul(HI,x);pr=refi(p);P=tuple(shape(a,'p') for a in pfactors(p));Pr=tuple(shape(a,'p') for a in pfactors(pr))
    return pmul(HI,add(add(Ji(P,Q),Ji(Pr,Q)),pmul(Qj,add(Ji(P,Qr),Ji(Pr,Qr)))))

def verify(z):
    assert len(z)==K and np.all(np.isfinite(z))
    zz=z.reshape(C,N);z0=zz[:,:1]
    diff=sub(iv(zz),iv(z0));diffmax=np.max(np.maximum(abs(diff[0]),abs(diff[1])),axis=1)
    sup=np.max(up(abs(z0[:,0])+up(LEB*diffmax)))
    print('candidate sup bound',sup,flush=True);assert sup<2
    # Product integration weights: integral of l_i*l_j times candidate node values and cell halfwidth.
    a=mul(iv(zz[:,None,:]),(MI[0][None,:,:],MI[1][None,:,:]));a=pair_sum(a);a=mul(a,(di[0][:,None],di[1][:,None]));weights=tuple(v.reshape(1,K) for v in a)
    maxerr=0.;start=monotonic()
    for i in range(0,K,32):
        j=min(K,i+32);k=ki((xi[0][i:j],xi[1][i:j]));s=pair_sum(mul(k,weights));err=sub(add(iv(z[i:j]),s),iv(1.));r=pmul((np.maximum(abs(err[0]),abs(err[1])),)*2,psqrt((xi[0][i:j],xi[1][i:j])))
        maxerr=max(maxerr,np.max(r[1]))
        if i%1024==0:print('node residual',i,K,maxerr,'seconds',monotonic()-start,flush=True)
    print('max weighted node residual',maxerr,flush=True)
    # q interpolation error <= 32768/7^N relative to real K, row norm <= 4/5.
    # Approx sup <2, so ||approx||_w <=2. Node true weighted residual <= maxerr + 2*(4/5)*32768/7^N.
    # p interpolation error <= 8/7^N * (1+125*(4/5)*2) w(center).
    # Weight comparison within cell <= sqrt(5/4)< 6/5, and w(center)/w(x) < 6/5.
    # On truncated tail x<=epsilon, residual <= sqrt(epsilon)*(1+2*(3*100+11)) <1.3e-13.
    bound=F.from_float(float(maxerr))+F(8,5)*F(32768,7**N)
    residual=max(F(13,10**14),F(6,5)*(LEB*bound+F(8*201,7**N)))
    error=5*residual
    print('weighted residual <=',float(residual),'weighted h error <=',float(error),flush=True)
    # Sign witnesses are actual collocation values; all errors certified in weighted norm.
    ranges=[(1e-12,1e-11),(1e-8,8e-8),(1e-5,3e-4),(.05,1)]
    signs=[]
    for lo,hi in ranges:
        ids=np.where((xf>lo)&(xf<hi))[0];i=ids[np.argmax(abs(z[ids])*np.sqrt(xf[ids]))]
        v=F.from_float(float(z[i]));absweighted=v*v*X[i];assert absweighted>error*error,(lo,hi,float(v),float(error),float(absweighted))
        signs.append(v>0);print('certified sign',float(X[i]),float(v),'weighted magnitude',float(absweighted)**.5,flush=True)
    assert all(a!=b for a,b in zip(signs,signs[1:]))
    print('PASS: at least three sign changes',flush=True)
    return error

if __name__=='__main__':
    verify(discover())
