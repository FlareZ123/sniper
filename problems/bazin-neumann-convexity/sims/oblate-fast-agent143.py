#!/usr/bin/env python3
"""Exact integer interval certificate for the oblate meridian determinant.
No external libraries. Direct Rodrigues projection and geometric degree tail.
See oblate-fast-certificate-agent143.md for the new coefficient formula and tail proof.
"""
from fractions import Fraction as F
from math import isqrt
from functools import lru_cache
from time import monotonic
import sys

# Values in an interval are integers divided by S; all operations round outward.
S = 1 << 384
class I:
    __slots__ = ('lo', 'hi')
    def __init__(self, lo, hi=None):
        self.lo = lo
        self.hi = lo if hi is None else hi
        assert self.lo <= self.hi
    @staticmethod
    def of(x):
        if isinstance(x, I): return x
        x = F(x)*S
        return I(x.numerator//x.denominator, -(-x.numerator//x.denominator))
    def __add__(a,b):
        b=I.of(b); return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a): return I(-a.hi,-a.lo)
    def __sub__(a,b): return a+-I.of(b)
    def __rsub__(a,b): return I.of(b)+-a
    def __mul__(a,b):
        b=I.of(b)
        v=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi)
        return I(min(v)//S,-(-max(v)//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I.of(b)
        assert b.lo>0 or b.hi<0, ('division',b)
        v=[(u*S)//v for u in (a.lo,a.hi) for v in (b.lo,b.hi)]
        w=[-((-u*S)//v) for u in (a.lo,a.hi) for v in (b.lo,b.hi)]
        return I(min(v),max(w))
    def __rtruediv__(a,b): return I.of(b)/a
    def __pow__(a,k):
        assert isinstance(k,int) and k>=0
        if k==0:return I.of(1)
        if k==2:
            lo=0 if a.lo<=0<=a.hi else min(a.lo*a.lo,a.hi*a.hi)
            hi=max(a.lo*a.lo,a.hi*a.hi)
            return I(lo//S,-(-hi//S))
        if k%2:return a*(a**(k-1))
        return (a**(k//2))**2
    def sqrt(a):
        assert a.lo>=0
        h=isqrt(a.hi*S)
        return I(isqrt(a.lo*S),h+(h*h<a.hi*S))
    def __repr__(a): return f'[{a.lo/S:.10g},{a.hi/S:.10g}]'

def trans(k,p,q):
    n=p+q
    a=F(q,n) if k==0 else F((2*k+n-2)*(2*k+q),(4*k+n-2)*(4*k+n))
    c=F(0) if k==0 else F(2*k*(2*k+p-2),(4*k+n-4)*(4*k+n-2))
    b=1-a-c
    assert min(a,b,c)>=0
    return tuple(map(I.of,(a,b,c)))


def cert(p=2,q=1,E=F(29,32),E0=F(7,8),Z0=F(7,8),J=768,K=70):
    n=p+q
    assert p>q and 0<E0<E<1 and 0<Z0<1 and 3<=K<J
    # Endpoint magnitude of the shifted Jacobi derivative of order m.
    # Endpoint 0 is larger because p>=q; the shifted parameters preserve this.
    mag=F(1); bounds=[]
    for k in range(J+1):
        if k:mag*=F(p+2*(k-1),q+2*(k-1))
        ds=[mag]
        for m in range(3): ds.append(ds[-1]*F((k-m)*(2*k+2*m+n-2),p+2*m) if m<k else F(0))
        bounds.append(I.of(max(ds[1:])/max(1,k)).hi)
    # Rodrigues projection gives the exact coefficients (see manuscript).
    # Two independent geometric tails: all k>K, and j>J for k<=K.
    # Max z(1-z)/(1-E z) = 1/(1+sqrt(1-E))^2. Consequently
    # b_k(E) <= d_k rho^k (c)_{k-1}(c+2k-1)/(a)_k,
    # where a=p/2, b=q/2, c=n/2, rho=(1-sqrt(1-E))/(1+sqrt(1-E)).
    a0,b0,c0=F(p,2),F(q,2),F(n,2)
    sq=I.of(1-E).sqrt();rho=(1-sq)/(1+sq);ru=F(rho.hi,S)
    k0=K+1
    rdeg=ru*(c0+2*k0+1)/(c0+2*k0-1)*(c0+k0+2)/(k0-2)
    assert 0<rdeg<1, ('degree tail ratio',rdeg)
    rat=F(1);dk=I.of(F(1,2))
    for i in range(k0):
        if i<k0-1:rat*=c0+i
        rat/=a0+i
        if i:dk=dk*F(2*i-1,2*i+2)
    first=dk*rho**k0*rat*(c0+2*k0-1)*I(0,bounds[k0])
    tailk=(first/(1-rdeg)).hi
    # For fixed k<=K, ratio of d_j E^j p_{j,k} in j is at most
    # E*(1+K(K+c-1)/((J+1-K)(c+J))) for j>=J+1.
    rj=E*(1+F(K)*(K+c0-1)/((J+1-K)*(c0+J)))
    assert rj<1, ('series tail ratio',rj)
    a,b,c=zip(*(trans(k,p,q) for k in range(K+1)))
    clo=[[] for _ in range(K+1)];chi=[[] for _ in range(K+1)]
    p0=I.of(1);dj=I.of(F(1,2));Eint=I.of(E);ej=I.of(1)
    for j in range(1,J+1):
        p0=p0*F(p+2*(j-1),n+2*(j-1));pr=p0;ej=ej*Eint
        for k in range(min(j,K)+1):
            v=dj*pr;clo[k].append(v.lo);chi[k].append(v.hi)
            if k<min(j,K):
                pr=pr*F((j-k)*(q+2*k)*(n+2*k-2)*(n+4*k+2),
                        (k+1)*(p+2*k)*(n+4*k-2)*(n+2*j+2*k))
        dj=dj*F(2*j-1,2*j+2)
    j=J+1;p0=p0*F(p+2*J,n+2*J);pr=p0;ej=ej*Eint
    epsM=(dj*ej*p0/(1-E)).hi
    sm=I.of(0)
    for k in range(K+1):
        if k:sm=sm+pr*I(0,bounds[k])
        if k<K:
            pr=pr*F((j-k)*(q+2*k)*(n+2*k-2)*(n+4*k+2),
                    (k+1)*(p+2*k)*(n+4*k-2)*(n+2*j+2*k))
    tailj=(dj*ej*sm/(1-rj)).hi
    err=tailj+tailk
    print('parameters',p,q,E,E0,Z0,J,K,'tail',err/S,'Mtail',epsM/S,flush=True)
    assert err*1000000<S, ('tail too large',err/S)
    # Horner positive coefficient evaluation at exact dyadic e endpoint.
    @lru_cache(None)
    def ep(ei):
        e=I(ei)
        bs=[]
        for k in range(K+1):
            lo=hi=0
            for u,v in zip(reversed(clo[k]),reversed(chi[k])):
                lo=lo*ei//S+u;hi=-(-hi*ei//S)+v
            bs.append(I(lo,hi)*(e**max(1,k)))
        # C_k=e^k Q_k(1/e), R_k'=e^(k-1) Q_k'(1/e). Recurrence remains
        # regular at e=0. e Q_k/Q_k'=C_k/R_k'.
        Cprev=I.of(0);C=I.of(1);Rprev=R=I.of(0);r=[None]
        for k in range(K):
            coeff=1-b[k]*e
            cn=(coeff*C-c[k]*e**2*Cprev)/a[k]
            rn=(coeff*R+C-c[k]*e**2*Rprev)/a[k]
            assert cn.lo>0 and rn.lo>0,('scaled recurrence',k,e,cn,rn)
            r.append(cn/rn)
            Cprev,C=C,cn;Rprev,R=R,rn
        return bs,r
    @lru_cache(None)
    def zp(zi):
        z=I(zi);prev=[I.of(0)]*4;cur=[I.of(1)]+[I.of(0)]*3;out=[cur]
        for k in range(K):
            nex=[((z-b[k])*cur[m]+(m*cur[m-1] if m else 0)-c[k]*prev[m])/a[k] for m in range(4)]
            prev,cur=cur,nex;out.append(cur)
        return out
    @lru_cache(None)
    def ecoeff(el,eh):
        blo,rlo=ep(el);bhi,rhi=ep(eh)
        M=1-I(blo[0].lo,bhi[0].hi+epsM)
        # b increases, eQ/Q' decreases by root logarithmic derivative.
        weights=[None]+[I(blo[k].lo,bhi[k].hi)*I(rhi[k].lo,rlo[k].hi) for k in range(1,K+1)]
        return M,weights
    @lru_cache(None)
    def hpoint(el,eh,zi):
        M,W=ecoeff(el,eh);Q=zp(zi);e=I(el,eh)
        sums=[I(0) for _ in range(3)]
        for k in range(1,K+1):
            for m in range(3):sums[m]=sums[m]+W[k]*Q[k][m+1]
        v=[-((sm+I(-err,err))/(2*n*M)) for sm in sums]
        v[0]=v[0]+e/(2*n)
        return v
    def calc(el,eh,zl,zh):
        M,_=ecoeff(el,eh)
        # All three H=e*h, H_z, H_zz are decreasing in z by the proven
        # angular-derivative signs. This applies to the full infinite sum.
        h1=hpoint(el,eh,zl);h2=hpoint(el,eh,zh)
        h,hz,hzz=[I(h2[m].lo,h1[m].hi) for m in range(3)]
        e=I(el,eh);z=I(zl,zh);H=h;Hz=hz
        w=1-e;d=1-e*z;t=z*(1-z);v=1-2*z+e*z**2
        g=d.sqrt()/(2*n*M);gz=-e*g/(2*d)
        L=(p-1)*(w*g+(1-z)*H)+(q-1)*(g-z*H)
        Lz=(p-1)*(w*gz-H+(1-z)*Hz)+(q-1)*(gz-H-z*Hz)
        Tn=4*t*d*Hz+2*v*H+2*w*g
        Tnz=(6*v-8*e*t)*Hz+4*t*d*hzz-4*d*H+2*w*gz
        Nn=d**2-Tn-2*d*L
        Nnz=-2*e*d-Tnz+2*e*L-2*d*Lz
        cross=4*w*t*H**2
        crossz=4*w*((1-2*z)*H**2+2*t*H*Hz)
        # Prove positivity and decrease of the *scaled* determinant, not
        # the unscaled one. Both have the same sign.
        return Tn/d**2,Nn/d**2,Tn*Nn-cross,Tnz*Nn+Tn*Nnz-crossz
    def dy(x):
        f=F(x)*S;assert f.denominator==1
        return f.numerator
    def verify(rect,deriv):
        # Bisect each axis in balanced fashion, prioritizing the eccentricity
        # direction near e=1. Each accepted rectangle is proved in its entirety.
        st=[(*rect,0)];nleaf=nfail=0;worst=S;depth=0;start=monotonic()
        while st:
            el,eh,zl,zh,lev=st.pop()
            T,N,det,dd=calc(el,eh,zl,zh)
            margin=-dd.hi if deriv else det.lo
            if margin>0:
                nleaf+=1;worst=min(worst,margin);depth=max(depth,lev)
                continue
            nfail+=1
            if nfail%5000==0:print('progress',deriv,nleaf,nfail,depth,len(st),round(monotonic()-start,1),flush=True)
            if lev>=36:
                raise AssertionError(('unclosed',deriv,[x/S for x in (el,eh,zl,zh)],T,N,det,dd))
            if 4*(eh-el)>=zh-zl:
                mid=(el+eh)//2
                st.extend([(mid,eh,zl,zh,lev+1),(el,mid,zl,zh,lev+1)])
            else:
                mid=(zl+zh)//2
                st.extend([(el,eh,mid,zh,lev+1),(el,eh,zl,mid,lev+1)])
        print('proved',deriv,'rectangles',nleaf,'max_depth',depth,'margin>',F(worst,S),'(~',worst/S,')',flush=True)
        return nleaf
    # Show that the upper bound E is above the true necessary tip threshold.
    t0,n0,_,_=calc(dy(E),dy(E),S,S)
    assert n0.hi<0, ('not an upper bracket',n0)
    t1,n1,_,_=calc(dy(E0),dy(E0),S,S)
    assert n1.lo>0, ('not a lower bracket',n1)
    print('tip brackets',n1,n0,flush=True)
    verify((0,dy(E0),0,S),False)
    verify((dy(E0),dy(E),0,dy(Z0)),False)
    verify((dy(E0),dy(E),dy(Z0),S),True)
    # Monotonicity of the tip threshold and T(1)>0 supply the remaining
    # boundary. det(z)>0 for z<1 at every e not exceeding the true cutoff.
    # Refine the unique tip root by exact dyadic bisection. The bracket is
    # optional, but every reported sign is checked using the same full tail.
    lo,hi=dy(E0),dy(E)
    for _ in range(24):
        mid=(lo+hi)//2
        _,N,_,_=calc(mid,mid,S,S)
        if N.lo>0:lo=mid
        elif N.hi<0:hi=mid
        else:break
    rl=(1/(1-I(lo))).sqrt();rh=(1/(1-I(hi))).sqrt()
    print('ratio bracket',F(rl.lo,S),F(rh.hi,S),'(~',rl.lo/S,rh.hi/S,')',flush=True)
    print('CERTIFIED',p,q,flush=True)

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Assertions must be enabled')
    if len(sys.argv)==1: cert()
    elif len(sys.argv)==8:
        p,q=map(int,sys.argv[1:3]);E,E0,Z0=map(F,sys.argv[3:6]);J,K=map(int,sys.argv[6:8])
        cert(p,q,E,E0,Z0,J,K)
    else: raise SystemExit('usage: script.py [p q E E0 Z0 J K]')
