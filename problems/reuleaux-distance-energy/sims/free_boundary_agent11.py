"""Independent finite-cutoff Reuleaux certificate. Python 3, NumPy/SciPy.
Floating solve proposes nodal data; all assertions use rational or outward intervals.
No reliance on exact author witness. Run without -O, IEEE-754 round-to-nearest.
"""
from fractions import Fraction as Q
from math import comb,cos,pi
import numpy as np
from scipy.linalg import solve
assert __debug__
np.seterr(over='raise',invalid='raise',divide='raise',under='ignore')
D=lambda x:np.nextafter(x,-np.inf)
U=lambda x:np.nextafter(x,np.inf)
class I:
    def __init__(self,l,h=None):self.l=np.asarray(l,dtype=float);self.h=self.l if h is None else np.asarray(h,dtype=float)
    def __add__(a,b):
        b=ii(b);return I(D(a.l+b.l),U(a.h+b.h))
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-ii(b)
    def __rsub__(a,b):return ii(b)+-a
    def __mul__(a,b):
        b=ii(b);p=np.broadcast_arrays(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h);return I(D(np.minimum.reduce(p)),U(np.maximum.reduce(p)))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=ii(b);assert np.all(b.l>0);return a*I(D(1/b.h),U(1/b.l))
    def __rtruediv__(a,b):return ii(b)/a
    def sq(a):
        low=np.where((a.l<=0)&(a.h>=0),0,np.minimum(a.l*a.l,a.h*a.h));return I(np.maximum(0,D(low)),U(np.maximum(a.l*a.l,a.h*a.h)))
    def sqrt(a):
        assert np.all(a.l>=0);return I(np.maximum(0,D(np.sqrt(a.l))),U(np.sqrt(a.h)))
    def p32(a):return a*a.sqrt()
    def absmax(a):return np.maximum(abs(a.l),abs(a.h))
    def __getitem__(a,k):return I(a.l[k],a.h[k])
    def sum(a,axis=-1):
        l=np.moveaxis(a.l,axis,-1);h=np.moveaxis(a.h,axis,-1)
        while l.shape[-1]>1:
            n=l.shape[-1];m=n//2
            ll=D(l[...,:2*m:2]+l[...,1:2*m:2]);hh=U(h[...,:2*m:2]+h[...,1:2*m:2]);
            if n%2:ll=np.concatenate((ll,l[...,-1:]),axis=-1);hh=np.concatenate((hh,h[...,-1:]),axis=-1)
            l,h=ll,hh
        return I(l[...,0],h[...,0])
    def mid(a):return (a.l+a.h)/2

def ii(a):return a if isinstance(a,I) else I(a)
def rational(x):
    x=Q(x);f=float(x);r=Q.from_float(f)
    l,h=(np.nextafter(f,-np.inf) if r>x else f,np.nextafter(f,np.inf) if r<x else f)
    assert Q.from_float(float(l))<=x<=Q.from_float(float(h));return l,h
def iq(xs):
    arr=np.asarray(xs,dtype=object);p=[rational(x) for x in arr.flat];return I(np.array([x[0] for x in p]).reshape(arr.shape),np.array([x[1] for x in p]).reshape(arr.shape))
def box(a,b):return I(iq(a).l,iq(b).h)
R=I(3).sqrt();H=2-R

def reflected(p):return (1-R*p)/(R+p)
def J(p,q):
    # p,q real in [0,1/sqrt(3)], with q strictly positive.
    b=1-R*q; b=I(np.maximum(0,b.l),b.h) # exact coefficient >=0
    B=p.sq()*(b+q.sq())+p*q*b+q.sq()
    return q.sq()*(R-q).sq()*(1+p.sq()).p32()/(8*(1+q.sq()).p32()*B.p32())
def K(x,y):
    p=H*x;q=H*y;a=reflected(p);b=reflected(q)
    return H*(J(p,q)+J(a,q)+4/(R+q).sq()*(J(p,b)+J(a,b)))

def cells(a,b,ratio):
    v=[a]
    while v[-1]*ratio<b:v.append(v[-1]*ratio)
    return v+[b]

def rectangles(v):return box(v[:-1],v[1:])
def row_bounds(v,rlo,rhi):
    x=rectangles(v);y=x;mass=2*(iq(v[1:]).sqrt()-iq(v[:-1]).sqrt())
    rows=(x.sqrt()*(K(x[:,None],y[None,:])*mass[None,:]).sum()).h
    norm=float(rows.max())
    gap=(K(box(Q(0),rhi),y)*mass).sum().h.item()
    strip=(x.sqrt()*K(x,box(rlo,rhi))).h.max()
    print('Schur',norm,'gap row',gap,'strip',strip,flush=True)
    assert Q.from_float(norm)<Q(3,5) and gap<30 and strip<3
    return norm,gap,strip

def mulpoly(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
N=22
Z=[Q(round(cos(pi*(2*j+1)/(2*N))*10**13),10**13) for j in range(N)]
assert len(set(Z))==N and all(-1<z<1 for z in Z)
POL=[Q(1)]
for z in Z:POL=mulpoly(POL,[-z,Q(1)])
# Monic Chebyshev polynomial (recurrence), exact coefficient comparison.
t0=[Q(1)];t1=[Q(0),Q(1)]
for n in range(2,N+1):
    t2=[Q(0)]+[2*x for x in t1]
    for j,c in enumerate(t0):t2[j]-=c
    t0,t1=t1,t2
assert sum(abs(a-b/Q(2**(N-1))) for a,b in zip(POL,t1))<=Q(1,2**(N-1))
# Product <= 2^(2-N) since |T_N| <= 1.
LAGR=[]
for i,z in enumerate(Z):
    p=[Q(1)];den=Q(1)
    for j,y in enumerate(Z):
        if i!=j:p=mulpoly(p,[-y,Q(1)]);den*=z-y
    LAGR.append([v/den for v in p])
def horner(p,x):
    s=iq(p[-1])
    for a in p[-2::-1]:s=s*x+iq(a)
    return s
# Rigorous Lebesgue constant, Markov extension of grid maximum.
grid=iq([Q(i,2048) for i in range(-2048,2049)])
lg=I(0)
for p in LAGR:lg=lg+I(0,horner(p,grid).absmax())
assert Q.from_float(float(lg.h.max()))<5*(1-Q((N-1)**2,2048))
print('Lebesgue grid',lg.h.max(),flush=True)
# exact Gram matrix and integrals over reference [-1,1]
integ=lambda p:sum((2*v/Q(i+1) for i,v in enumerate(p) if i%2==0),Q(0))
GRAM=[[integ(mulpoly(p,q)) for q in LAGR] for p in LAGR]
WREF=[integ(p) for p in LAGR]
# Bernstein coefficients of exact nodal polynomial on [-1,1].
# Convert each Lagrange basis to Bernstein basis on [0,1], reusable linear map.
BERN=[]
for p in LAGR:
    power=[sum((p[j]*comb(j,k)*2**k*(-1)**(j-k) for j in range(k,N)),Q(0)) for k in range(N)]
    BERN.append([sum((power[j]*Q(comb(k,j),comb(N-1,j)) for j in range(k+1)),Q(0)) for k in range(N)])
def dotq(a,b):return sum((x*y for x,y in zip(a,b)),Q(0))
def berncoeff(vals):return [dotq(vals,[p[k] for p in BERN]) for k in range(N)]
def polybounds(vals):
    b=berncoeff(vals);return min(b),max(b)
def sample(v):
    c=[(a+b)/2 for a,b in zip(v,v[1:])];d=[(b-a)/2 for a,b in zip(v,v[1:])];nodes=[m+h*z for m,h in zip(c,d) for z in Z];return c,d,nodes
EPS=Q(32768,7**N)

def candidate(r):
    v=cells(r,Q(1),Q(5,4));c,d,nodes=sample(v);x=iq(nodes);Kmat=K(x[:,None],x[None,:]);M=Kmat.mid()
    # Collocation proposal: exact polynomial integral weights encoded in Gram matrix.
    gram=np.array(GRAM,dtype=float);B=np.zeros_like(M)
    for j,dd in enumerate(d):
        sl=slice(j*N,(j+1)*N);B[:,sl]=float(dd)*(M[:,sl]@gram)
    h=solve(np.eye(len(nodes))+B,np.ones(len(nodes)))
    hv=[Q(round(float(z)*10**16),10**16) for z in h]
    bounds=[polybounds(hv[j*N:(j+1)*N]) for j in range(len(d))]
    low=min(a for a,b in bounds);high=max(b for a,b in bounds);assert low>Q(1,200) and high<1
    coeff=[dd*dotq(hv[j*N:(j+1)*N],GRAM[k]) for j,dd in enumerate(d) for k in range(N)]
    # Product quadrature at support nodes, exact polynomial weights with outward K.
    Ri=iq(hv)+(Kmat*iq(coeff)[None,:]).sum()-1
    nodeerr=(x.sqrt()*I(0,Ri.absmax())).h.max()
    # Weighted product quadrature error <= EPS*(3/5)*1. Analytic x interpolation bound <= 1+125*(3/5).
    b=I(nodeerr)+iq(EPS)*iq(Q(3,5))
    residual=(iq(Q(6,5))*(5*b+iq(Q(8,7**N))*iq(Q(1)+125*Q(3,5)))).h.item()
    # Since ||T||_w < 3/5, inverse <=5/2.
    err=(iq(Q(5,2))*I(residual)).h.item();assert err<1e-11 and (iq(high)+I(err)).h<1
    print('candidate',float(r),'nodes',len(nodes),'h bounds',float(low),float(high),'node error',nodeerr,'weighted h error',err,flush=True)
    return dict(r=r,v=v,c=c,d=d,nodes=nodes,hv=hv,bounds=bounds,coeff=coeff,err=err)

def gap_sign(C,gaprow):
    # Integrate u (1+(Hr*u)^2)^(-3/2)*(1-T_r h(ru)) over [0,1].
    r=C['r'];v=[Q(j,16) for j in range(17)];c,d,unodes=sample(v);u=iq(unodes);x=iq([r*t for t in unodes]);y=iq(C['nodes'])
    F=1-(K(x[:,None],y[None,:])*iq(C['coeff'])[None,:]).sum()
    q=u/(1+(H*x).sq()).p32();vals=q*F
    w=iq([dd*ww for dd in d for ww in WREF]);z=(vals*w).sum()
    # Node quadrature product error and true solution correction. Weighted gap row < gaprow.
    # We can bound the signed integral node-error using the exact absolute sum of integration weights.
    wabs=I(np.zeros_like(w.l),w.absmax()).sum().h.item()
    nodeerr=(I(gaprow)*(I(C['err'])+iq(EPS))).h.item()
    # |u/(1+(p0*u)^2)^(3/2)| <= 1 real. On complex circle radius 1/2,
    # |integrand| <= 4*(1+125*gaprow); analytic error per cell <= bound*8*(1/15)^N.
    # Here d=1/32, R=1/2, R/(R-d)<2, product polynomial bound <=2^(2-N), so even (1/15)^N is conservative.
    analytic=(4*(1+125*I(gaprow))*iq(Q(8,15**N))).h.item()
    total=(I(wabs)*I(nodeerr)+I(analytic)).h.item();out=I(D(z.l-total),U(z.h+total))
    print('gap scalar',float(r),out.l.item(),out.h.item(),'quadrature',z.l.item(),z.h.item(),'total err',total,flush=True)
    return out

def Jp(p,q):
    b=1-R*q;b=I(np.maximum(0,b.l),b.h);a=b+q.sq()
    B=p.sq()*a+p*q*b+q.sq()
    return J(p,q)*(3*p/(1+p.sq())-iq(Q(3,2))*(2*p*a+q*b)/B)
def Kx(x,y):
    p=H*x;q=H*y;a=reflected(p);b=reflected(q);ap=-4/(R+p).sq()
    return H.sq()*(Jp(p,q)+ap*Jp(a,q)+4/(R+q).sq()*(Jp(p,b)+ap*Jp(a,b)))
def derivative_check(A,hi,absolute):
    lo=A['r'];v=A['v'];ends=[lo,hi];dens=[(Q(0),A['bounds'][0][1]+Q.from_float(absolute))]
    for i,(l,r) in enumerate(zip(v,v[1:])):
        l=max(l,hi)
        if r<=l:continue
        for j in range(16):
            ends.append(l+(r-l)*Q(j+1,16))
            dens.append((A['bounds'][i][0]-Q.from_float(absolute),A['bounds'][i][1]+Q.from_float(absolute)))
    assert len(ends)==len(dens)+1
    y=rectangles(ends);rho=box([a for a,b in dens],[b for a,b in dens]);dy=iq([b-a for a,b in zip(ends,ends[1:])]);x=rectangles([hi*Q(i,64) for i in range(65)])
    deriv=-(Kx(x[:,None],y[None,:])*rho[None,:]*dy[None,:]).sum()
    print('gap derivative lower',float(deriv.l.min()),'upper',float(deriv.h.max()),flush=True)
    assert deriv.l.min()>0

def quantities(A,hi,err,absolute):
    lo=A['r'];x=iq(A['nodes']);p=H*x;sq=(1+p.sq()).sqrt();m1=2*H/(1+p.sq());m2=m1*(2+(2+(4-2*R)*p)/sq)
    cf=iq(A['coeff']);q1=(m1*cf).sum();q2=(m2*cf).sum()
    # On real support m1<=1,m2<=8; same bounds on complex disk |z-m|<=m/2.
    # Integrated correction <=2*err times scalar bound, plus omitted strip and interpolation error.
    error=2*I(err)+iq(hi-lo)*iq(A['bounds'][0][1])+iq(Q(8,7**N))
    E1=I(-error.h,error.h);E2=8*E1
    hfull=2*(q1+E1);D0=q2+E2;aa=8-D0;C=1/(3*(aa+hfull));atom=C*aa;energy=atom+8*C
    b=berncoeff(A['hv'][:N]);delta=max(abs(x-y) for x,y in zip(b,b[1:]))*Q(N-1)/(A['v'][1]-lo)
    edgeerr=(I(absolute)+iq(hi-lo)*iq(delta)).h.item()
    edge=iq(b[0])+I(-edgeerr,edgeerr);jump=C*edge
    t=H*box(lo,hi);t3=t*t.sq();t5=t3*t.sq();atanlo=2*(t-t3/3);atanhi=2*(t-t3/3+t5/5);ell=I(atanlo.l,atanhi.h)
    for name,y in [('ell',ell),('edge_jump',jump),('corner_atom',atom),('Mplus',energy),('C',C)]:print(name,repr(float(y.l)),repr(float(y.h)),flush=True)
    for val,lo_bound,hi_bound in [
        (ell,'0.00041309818852','0.00041309818906'),
        (jump,'0.0004650981413','0.0004650981456'),
        (atom,'0.2993810637200','0.2993810637210'),
        (energy,'0.6675277364316','0.6675277364331')]:
        assert Q.from_float(float(val.l))>Q(lo_bound) and Q.from_float(float(val.h))<Q(hi_bound)
    assert ell.l>0 and jump.l>0 and atom.l>0

def main():
    lo=Q(770851725,10**12);hi=Q(770851726,10**12)
    norm,gaprow,strip=row_bounds(cells(lo,Q(1),Q(103,100)),lo,hi)
    A=candidate(lo);B=candidate(hi)
    za=gap_sign(A,gaprow);zb=gap_sign(B,gaprow)
    assert za.h<0<zb.l
    # For any r in bracket, restrict the approximate lower-cutoff solution.
    # Residual change <= omitted strip width * strip operator bound * local polynomial maximum.
    assert hi<A['v'][1]
    rerr=(I(A['err'])+iq(Q(5,2))*iq(hi-lo)*I(strip)*iq(A['bounds'][0][1])).h.item()
    absolute=(I(rerr)/iq(lo).sqrt()).h.item()
    hmin=min(a for a,b in A['bounds']);hmax=max(b for a,b in A['bounds'])
    assert (iq(hmin)-I(absolute)).l>0 and (iq(hmax)+I(absolute)).h<1
    print('PASS bracket',lo,hi,'uniform h lower',float(hmin)-absolute,'upper',float(hmax)+absolute,'uniform weighted error',rerr,flush=True)
    derivative_check(A,hi,absolute);quantities(A,hi,rerr,absolute)
if __name__=='__main__':main()
