#!/usr/bin/env python3
"""Continuous rho=0 q-SGS frontier certificate, p in [1/4,1/2].
All decisions use outward binary64 interval arithmetic. Linear algebra is
only a proposal. See manuscript for the infinite-tail estimates.
"""
import numpy as np
from math import isfinite
import sys, time
np.seterr(over='raise',invalid='raise',divide='raise',under='ignore')
# Primitive binary64 operations are rounded to nearest; each enclosure
# is widened by one representable number. Underflow is also enclosed.
def dn(x): return np.nextafter(x, -np.inf)
def up(x): return np.nextafter(x, np.inf)
class I:
    __array_priority__=10000
    def __init__(self,l,h=None):
        self.l=np.asarray(l,dtype=np.float64)
        self.h=self.l.copy() if h is None else np.asarray(h,dtype=np.float64)
    def __getitem__(self,k): return I(self.l[k],self.h[k])
    def __neg__(self): return I(-self.h,-self.l)
    def __add__(self,b):
        b=iv(b);return I(dn(self.l+b.l),up(self.h+b.h))
    __radd__=__add__
    def __sub__(self,b): return self+-iv(b)
    def __rsub__(self,b): return iv(b)+-self
    def __mul__(self,b):
        b=iv(b)
        x=self.l*b.l;y=self.l*b.h;z=self.h*b.l;w=self.h*b.h
        return I(dn(np.minimum(np.minimum(x,y),np.minimum(z,w))),
                 up(np.maximum(np.maximum(x,y),np.maximum(z,w))))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b)
        assert np.all((b.l>0)|(b.h<0))
        return self*I(dn(1/b.h),up(1/b.l))
    def __rtruediv__(self,b): return iv(b)/self
    def sqr(self):
        return I(np.maximum(0,dn(np.where((self.l<=0)&(self.h>=0),0,np.minimum(self.l*self.l,self.h*self.h)))),
                 up(np.maximum(self.l*self.l,self.h*self.h)))
    def sqrt(self):
        assert np.all(self.l>=0)
        return I(np.maximum(0,dn(np.sqrt(self.l))),up(np.sqrt(self.h)))
    def abs(self): return np.maximum(np.abs(self.l),np.abs(self.h))
    def mid(self): return self.l/2+self.h/2
    def T(self): return I(self.l.T,self.h.T)
def iv(x): return x if isinstance(x,I) else I(x)
def where(mask,a,b):
    a=iv(a);b=iv(b);return I(np.where(mask,a.l,b.l),np.where(mask,a.h,b.h))
def pos(a): return I(np.maximum(0,a.l),np.maximum(0,a.h))
def power(a,k):
    a=iv(a);k=np.asarray(k,dtype=np.int64);assert np.all(k>=0)
    # a is known nonnegative. Repeated squaring; clamp lower rounding noise.
    assert np.all(a.l>=0)
    r=I(np.ones(np.broadcast_shapes(a.l.shape,k.shape)))
    while np.any(k):
        r=where(k&1,pos(r*a),r)
        k=k//2
        if np.any(k): a=pos(a*a)
    return r
def signed_power(p,k):
    k=np.asarray(k,dtype=np.int64)
    # Only use reciprocal for the small negative exponents.
    v=power(p,np.abs(k))
    return where(k<0,1/where(k<0,v,1),v)
def isum(a,axis=None):
    """Enclose floating summation: at most n-1 rounded additions per sum.
    Error <= 2 n eps sum |x| plus n minimum subnormals; the magnitude
    sum itself is bounded by n max |x|. The added bound is rounded up."""
    a=iv(a);n=a.l.size if axis is None else a.l.shape[axis]
    mx=np.max(a.abs(),axis=axis)
    # 2*n^2*2^-52; powers of two chosen conservatively, n<=1000.
    err=up(up(mx*(2*n*n*2.0**-52))+n*np.nextafter(0.,1.))
    return I(dn(np.sum(a.l,axis=axis)-err),up(np.sum(a.h,axis=axis)+err))
def mat(A,B):
    A=iv(A);B=iv(B)
    # No BLAS in proof arithmetic: form all products and outward sum.
    if B.l.ndim==1: return isum(A*B[None,:],axis=1)
    return isum(A[:,:,None]*B[None,:,:],axis=1)
def dot(a,b): return isum(iv(a)*iv(b))
def congr(P,A): return mat(mat(iv(P).T(),A),P)
def norm1(a): return isum(I(iv(a).abs())).h
def norm2(a):
    return pos(isum(I(iv(a).abs()).sqr())).sqrt().h
def row_norm(A): return np.max(isum(I(iv(A).abs()),axis=1).h)
def symdiag(a,value): 
    n=len(a.l);ix=np.arange(n);a.l[ix,ix]=value;a.h[ix,ix]=value;return a
def idx(N,s):
    i,j=np.indices((N,N));return i,j,s+i+j,s+2*i,s+2*j,(i-j)**2
def jet(p,L,s,N,third=False):
    """Exact derivative enclosures for correlation-normalized Hankel R.
    Return R, p,L,pp,pL,LL and optionally ppL,pLL,LLL derivatives.
    """
    p=iv(p);L=iv(L);n=np.arange(2*N+s)
    k=n-5; nn=np.maximum(0,n-1)
    x=signed_power(p,k)
    h=1+L*x;t=x/h; b=L*t; c=1/h
    Ln=power(h,nn)
    # n=0,1 have L_n=1 and zero derivatives.
    fl=nn*t; fll=-nn*t.sqr()
    fp=nn*k*b/p
    fpl=nn*k*t*c/p
    fpp=nn*k*(k*b*c-b)/p.sqr()
    i,j,m,mi,mj,d2=idx(N,s)
    G=power(p,d2)
    R=G*Ln[m]/(Ln[mi]*Ln[mj]).sqrt()
    def dif(f): return f[m]-(f[mi]+f[mj])*.5
    ap=dif(fp)+d2/p; al=dif(fl)
    app=dif(fpp)-d2/p.sqr();apl=dif(fpl);all_=dif(fll)
    out=[R,R*ap,R*al,R*(app+ap.sqr()),R*(apl+ap*al),R*(all_+al.sqr())]
    if third:
        fppl=nn*k*t*c*(k*(1-2*b)-1)/p.sqr()
        fpll=-2*nn*k*t.sqr()*c/p
        flll=2*nn*t.sqr()*t
        out += [R*(dif(fppl)+app*al+2*ap*apl+ap.sqr()*al),
                R*(dif(fpll)+all_*ap+2*al*apl+al.sqr()*ap),
                R*(dif(flll)+3*all_*al+al.sqr()*al)]
    for m,A in enumerate(out): symdiag(A,1 if m==0 else 0)
    return out
def gaussian(p,N):
    i,j=np.indices((N,N));d=(i-j)**2;g=power(p,d)
    return [symdiag(g,1),symdiag(g*d/p,0),symdiag(g*d*(d-1)/p.sqr(),0)]
def correction(p,N):
    """S_N-G_N = minus sum of Gaussian factor's discarded row outer products.
    40 factors for C, explicit geometric remainder; six rows retained.
    """
    p=iv(p);den=I(1);ds=[den]
    for j in range(1,41):
        den=den*(1-power(p,2*j))
        if j<=N+5: ds.append(den)
    C=den*I((1-power(p,82)/(1-p.sqr())).l,1)
    k=np.arange(N+6)
    d=I(np.array([a.l for a in ds]),np.array([a.h for a in ds]))
    ck=power(p,k*k)/d
    j=np.arange(N);r=np.arange(N,N+6)
    T=ck[r[:,None]-j[None,:]]
    H=-C*mat(T.T(),T)
    # For omitted r>=N+6, r-j>=7. C>=1/2, c_k<=2*2^-k^2.
    # Absolute entry sum <2^-94. Only negative sign.
    return H+I(-2.0**-94,0)
def proposal(A):
    a=A.mid();a=(a+a.T)/2
    try:return np.linalg.solve(np.linalg.cholesky(a).T,np.eye(len(a)))
    except np.linalg.LinAlgError:return None
def midpoint(a,b):return (a+b)/2
def halfwidth(a,b):return (b-a)/2
def err2(J,hp,hl):
    # Taylor remainder of value, full Hessian interval.
    return I(J[3].abs())*(I(hp).sqr()/2)+I(J[4].abs())*(I(hp)*hl)+I(J[5].abs())*(I(hl).sqr()/2)
def taylor(Jc,Jb,hp,hl,der=False):
    if der:
        return {(0,0):Jc[2],(1,0):Jc[4]*hp,(0,1):Jc[5]*hl}, err2([None,None,None,*Jb[6:9]],hp,hl)
    return {(0,0):Jc[0],(1,0):Jc[1]*hp,(0,1):Jc[2]*hl},err2(Jb,hp,hl)
def pd_box(box,s,eta,N=18):
    a,b,c,d=box;p=I(a,b);L=I(c,d);pc=I(midpoint(a,b));lc=I(midpoint(c,d))
    hp=halfwidth(a,b);hl=halfwidth(c,d)
    Jc=jet(pc,lc,s,N);Jb=jet(p,L,s,N)
    gc=gaussian(pc,N);gb=gaussian(p,N)
    HC=correction(pc,N);HB=correction(p,N)
    A0=Jc[0]-eta*gc[0]+(1-eta)*HC
    P=proposal(A0)
    if P is None:return False
    const=congr(P,Jc[0]-eta*gc[0]+(1-eta)*HB)
    dp=congr(P,(Jc[1]-eta*gc[1])*hp)
    dl=congr(P,Jc[2]*hl)
    rem=err2(Jb,hp,hl)+I(gb[2].abs())*(eta*I(hp).sqr()/2)
    W=mat(mat(np.abs(P).T,rem),np.abs(P))
    # Matrix norm of P^T A P-I, by interval row sums.
    C=const-I(np.eye(N))
    bound=up(row_norm(C)+row_norm(dp));bound=up(bound+row_norm(dl));bound=up(bound+row_norm(W))
    return bool(bound<1)
# Polynomial operations in X,Y on the square [-1,1]^2.
def polyadd(A,B):
    r=dict(A)
    for k,v in B.items():r[k]=r[k]+v if k in r else v
    return r
def polymul(A,B,op):
    r={}
    for (a,b),x in A.items():
        for (c,d),y in B.items():
            k=(a+c,b+d);v=op(x,y);r[k]=r[k]+v if k in r else v
    return r
def polyabs(A):
    v=I(0)
    for a in A.values():v=v+I(a.abs())
    return v.h
def polybound(A):
    v=A.get((0,0),I(0));rad=I(0)
    for k,a in A.items():
        if k!=(0,0):rad=rad+I(a.abs())
    return v+I(-rad.h,rad.h)
def scalar_box(box,kind,N=24,delta=2.0**-10):
    """p,L rectangular box. Trial minimizer affine in p,L.
    Bounds actual infinite F or F_L by residual identity."""
    a,b,c,d=box;p=I(a,b);L=I(c,d);pc=I(midpoint(a,b));lc=I(midpoint(c,d))
    hp=halfwidth(a,b);hl=halfwidth(c,d)
    Jc=jet(pc,lc,1,N);Jb=jet(p,L,1,N,third=(kind=='der'))
    R=Jc[0].mid();D=R[1:,1:]
    try:
        u0=np.r_[1,-np.linalg.solve(D,R[1:,0])]
        u1=np.r_[0,-np.linalg.solve(D,(Jc[1].mid()@u0)[1:])]*hp
        u2=np.r_[0,-np.linalg.solve(D,(Jc[2].mid()@u0)[1:])]*hl
    except np.linalg.LinAlgError:return False
    U={(0,0):I(u0),(1,0):I(u1),(0,1):I(u2)}
    umax=polyabs(U);unorm=norm2(umax)
    A,E=taylor(Jc,Jb,hp,hl)
    AU=polymul(A,U,mat);UAU=polymul(U,AU,dot)
    val=polybound(UAU)
    rem=dot(umax,mat(E,umax)).h
    val=val+I(-rem,rem)
    if kind=='neg':return bool(val.h<0)
    # R u residual: full first N coordinates plus analytic tail.
    res=polyabs({k:v[1:] for k,v in AU.items()})
    res=up(res+mat(E,umax).h[1:])
    head=norm2(res)
    # tail G cross sum <=2 sum_j |u_j| p^((N-j)^2), and E cross norm <=r.
    r=2.0**-27;rp=2.0**-32
    tails=power(I(b),(N-np.arange(N))**2)
    tail=up(2*dot(umax,tails).h+up(r*unorm))
    rn=up(head+tail)
    e=up(rn/delta)
    if kind=='pos':
        loss=up(up(rn*rn)/delta)
        return bool(dn(val.l-loss)>0)
    assert kind=='der'
    A1,E1=taylor(Jc,Jb,hp,hl,True)
    A1U=polymul(A1,U,mat);UA1U=polymul(U,A1U,dot)
    dv=polybound(UA1U)
    dr=dot(umax,mat(E1,umax)).h
    upper=up(dv.h+dr)
    v=up(polyabs({k:x[1:] for k,x in A1U.items()})+mat(E1,umax).h[1:])
    vnorm=up(norm2(v)+up(rp*unorm))
    normR=up(row_norm(Jb[2])+rp)
    upper=up(upper+up(2*e*vnorm))
    upper=up(upper+up(up(e*e)*normR))
    return bool(upper<0)
# Domain covers with p,L rectangles; only boxes intersecting desired
# sloping region are needed. Rectangles can be conservative supersets.
def intersects(box,kind):
    a,b,c,d=box
    # lower and upper bracket: ell(p)=17.25-16p, u(p)=17.75-16p
    if kind=='pos':return c<=17.25-16*a
    if kind=='neg':return d>=17.75-16*b
    if kind=='der':return d>=17.25-16*b and c<=17.75-16*a
    return True
def run(kind,base=(.25,.5,0.,14.),max_boxes=1000000):
    # split p,L alternately in proportion to domain widths.  Derivative
    # region uses the same p,L grid but skips nonintersecting boxes.
    if kind=='neg':base=(.25,.5,9.,40.)
    if kind=='der':base=(.25,.5,9.,14.)
    if kind=='pos':base=(.25,.5,0.,13.25)
    stack=[(base,0)];n=skip=fail=deep=0
    start=time.monotonic()
    while stack:
        box,dep=stack.pop()
        if not intersects(box,kind):skip+=1;continue
        if kind=='pd0': ok=pd_box(box,0,2.0**-10)
        elif kind=='pd3': ok=pd_box(box,3,2.0**-6)
        else:ok=scalar_box(box,kind)
        if ok:n+=1;deep=max(deep,dep)
        else:
            fail+=1
            if fail>max_boxes or dep>=50:raise RuntimeError(('failed',kind,box,dep,n,fail))
            a,b,c,d=box
            # parameter p derivatives typically larger; choose widths
            # according to equal variation of the transition coordinate.
            if (b-a)*40>(d-c):
                m=(a+b)/2;sub=[(a,m,c,d),(m,b,c,d)]
            else:
                m=(c+d)/2;sub=[(a,b,c,m),(a,b,m,d)]
            stack.extend((v,dep+1) for v in sub)
        if (n+fail)%500==0:print(kind,'accepted',n,'split',fail,'skipped',skip,'pending',len(stack),'seconds',round(time.monotonic()-start,1),flush=True)
    print(kind,'PASS','accepted',n,'split',fail,'skipped',skip,'maxdepth',deep,'seconds',round(time.monotonic()-start,1),flush=True)
if __name__=='__main__':
    for kind in sys.argv[1:] or ['pd0','pd3','pos','der','neg']:run(kind)
