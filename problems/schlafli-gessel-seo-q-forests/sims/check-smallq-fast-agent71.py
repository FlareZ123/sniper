#!/usr/bin/env python3
"""Exact all-order frontier certificate for small rational q, rho=0.
Adapted Gaussian-head construction from Agent7; exact accelerated integer
matrix products via 20-bit signed limbs; Loewner crossing certificate.
Only binary64 *proposal* matrices are approximate. Every accepting inequality
is on integers or Fractions. Limb BLAS arithmetic is exactly representable.
Run without -O and with OPENBLAS_NUM_THREADS=1.
"""
from fractions import Fraction as F
from math import comb
import sys, os
import numpy as np
from scipy.linalg import solve_triangular, eigh
from functools import lru_cache

CASE=sys.argv[1] if len(sys.argv)>1 and '/' in sys.argv[1] else '8/7'
CASES={
 '8/7':(F(7,8),F(8),F(1,20_000_000),180,F(337,50),F(169,25),F(3,100),F(1,10**6),F(1,10**4),F(1,10**9),F(1,10**10),50),
 '9/8':(F(8,9),F(7),F(1,200_000_000),136,F(581,100),F(583,100),F(1,40),F(1,10**7),F(1,10**5),F(1,10**10),F(1,10**11),70),
 '10/9':(F(9,10),F(6),F(1,2_000_000_000),152,F(515,100),F(5165,1000),F(1,50),F(1,10**8),F(1,10**6),F(1,10**11),F(1,10**12),90),
 '11/10':(F(10,11),F(5),F(1,20_000_000_000),176,F(4655,1000),F(4665,1000),F(1,50),F(1,10**9),F(1,10**7),F(1,10**12),F(1,10**13),100),
}
p,Z,GLOW,BITS,LO,HI,ALPHA,ETA0,ETA3,ETA1,ETAC,NNEG=CASES[CASE]
B=1<<BITS

def cd(a,b):return -((-a)//b)
def intval(x):
    x=F(x); a=x.numerator*B; d=x.denominator
    return a//d,cd(a,d)
def posmul(a,b):
    assert min(a)>=0 and min(b)>=0
    return a[0]*b[0]//B,cd(a[1]*b[1],B)
def powpos(a,k):
    v=(B,B)
    while k:
        if k&1:v=posmul(v,a)
        k//=2
        if k:a=posmul(a,a)
    return v

def lowerprod(step,start,m=200):
    v=F(1)
    for j in range(m):v*=1-p**(start+step*j)
    rem=p**(start+step*m)/(1-p**step)
    assert rem<1
    return v*(1-rem),v
Clo,Chi=lowerprod(2,2); Olo,Ohi=lowerprod(2,1)
assert Clo*Olo**2>GLOW
assert 1+2*(p+p**4/(1-p**5))<8
ROWS=10 if p>F(7,8) else 8
assert 1+2*(1+p**2/(1-p**4))<ROWS

def err(n):
    assert Z*n*p**n<F(1,2)
    assert p*F(n+1,n)<1 and p*p*F(2*n+2,2*n)<1
    rp=2*ROWS*(2*n+3)*p**(2*n)
    return Z*rp,rp

# Accelerated EXACT integer multiplication. Split signed integers into
# signed base-2^20 digits. Each binary64 output coefficient is the sum
# of at most n*min(len(A),len(B)) integer products of magnitude <2^40.
# The explicit bound <2^53 guarantees EVERY partial sum and product is
# exactly representable, independent of order/FMA; no roundoff decisions.
WIDTH=20; MASK=(1<<WIDTH)-1
assert np.finfo(np.float64).nmant==52

def limbs(A):
    A=np.asarray(A,dtype=object); M=abs(A); k=max((int(x).bit_length() for x in M.flat),default=0)
    sg=np.where(A<0,-1.,1.)
    return [np.asarray((M>>i)&MASK,dtype=np.float64)*sg for i in range(0,max(k,1),WIDTH)]
def mm_limbs(aa,bb):
    if os.environ.get("SGS_PURE_INTEGER")=="1":
        def reconstruct(a):
            v=np.zeros(a[0].shape,dtype=object)
            for x in reversed(a):v=(v<<WIDTH)+x.astype(np.int64).astype(object)
            return v
        return reconstruct(aa)@reconstruct(bb)
    n=aa[0].shape[1]; assert n==bb[0].shape[0]
    assert n*min(len(aa),len(bb))*(MASK**2)<2**53
    out=np.zeros((aa[0].shape[0],bb[0].shape[1]),dtype=object)
    for k in range(len(aa)+len(bb)-2,-1,-1):
        t=np.zeros(out.shape,dtype=np.float64)
        for i in range(max(0,k+1-len(bb)),min(len(aa)-1,k)+1):
            t+=aa[i]@bb[k-i]
        # Matmul and addition above are exact integer operations in binary64.
        assert np.all(np.isfinite(t)) and np.all(abs(t)<2**53) and np.all(t==np.trunc(t))
        out=(out<<WIDTH)+t.astype(np.int64).astype(object)
    return out

def mm(A,B):return mm_limbs(limbs(A),limbs(B))

def mv_bound(lo,hi,v):
    a=np.maximum(v,0); b=np.minimum(v,0)
    return lo@a+hi@b, hi@a+lo@b

class Head:
    def __init__(self,n,finite=False):
        self.n=n; self.finite=finite
        i=np.arange(n); self.idx=i[:,None]+i; d=abs(i[:,None]-i)
        self.pp=[intval(p**j) for j in range(2*n+4)]
        gauss=[intval(p**(j*j)) for j in range(n)]
        self.gl=np.array([v[0] for v in gauss],dtype=object)[d]
        self.gh=np.array([v[1] for v in gauss],dtype=object)[d]
        if finite:self.sl,self.sh=self.gl,self.gh;return
        c=[F(1)]
        for j in range(1,n):c.append(c[-1]*p**(2*j-1)/(1-p**(2*j)))
        cl=np.zeros((n,n),dtype=object);ch=cl.copy()
        for j in range(n):
            for k in range(j+1):cl[j,k],ch[j,k]=intval(c[j-k])
        lo=mm(cl.T,cl)//B;hi=cd(mm(ch.T,ch),B)
        a,b=intval(Clo)[0],intval(Chi)[1]
        self.sl=lo*a//B;self.sh=cd(hi*b,B)
    @lru_cache(maxsize=32)
    def mom(self,c,h,k):
        z=intval(c); hh=intval(h);lo=[];hi=[]
        for n,t in enumerate(self.pp):
            if n==0 or k>n-1:x=(B,B) if n==0 and k==0 else (0,0)
            else:
                f=posmul(z,t);f=(B+f[0],B+f[1]);x=posmul(powpos(f,n-1-k),powpos(posmul(hh,t),k));b=comb(n-1,k);x=(b*x[0],b*x[1])
            lo.append(x[0]);hi.append(x[1])
        return np.array(lo,dtype=object),np.array(hi,dtype=object)
    def mat(self,s,c,h=F(1),k=0,eta=F(0)):
        l,u=self.mom(c,h,k);ind=self.idx+s
        if k==0:l=l-B;u=u-B
        assert min(l)>=0
        a=self.gl*l[ind]//B; b=cd(self.gh*u[ind],B)
        if k==0:
            t=1-eta;a+=self.sl*t.numerator//t.denominator;b+=cd(self.sh*t.numerator,t.denominator)
        return a,b

def scale(M,t):
    l,u=M; n=t.numerator;d=t.denominator
    if n>=0:return l*n//d,cd(u*n,d)
    return u*n//d,cd(l*n,d)
def add(A,B):return A[0]+B[0],A[1]+B[1]

def coef_and_rem(H,s,a,b,eta,alpha,R=4):
    c=(a+b)/2;h=(b-a)/2
    mats=[H.mat(s,c,h,k,eta=eta) for k in range(R+1)]
    end=H.mat(s,b,eta=eta)[1]
    rem=np.maximum(0,end-sum(x[0] for x in mats))
    if alpha:
        # Coefficients of z derivative: (k+1)/h times original coeff k+1.
        plus=H.mat(s,c,h,R+1)
        deriv=[scale(M,F(k+1)/h) for k,M in enumerate(mats[1:]+[plus])]
        dend=H.mat(s,b,F(1),1)[1]
        remd=np.maximum(0,dend-sum(x[0] for x in deriv))
        mats=[add(A,scale(D,-alpha)) for A,D in zip(mats,deriv)]
        rem=rem+cd(remd*alpha.numerator,alpha.denominator)
    return mats,rem

def midpoint(M):return np.array((M[0]+M[1])//2,dtype=float)/B

def quick_pd(mats,rem,W):
    # Optional outward IEEE binary64 filter. No assumption about the
    # numerical proposal. Scale by powers of two and use classical
    # dot-product gamma bounds with a generous epsilon.
    assert np.finfo(np.float64).nmant==52
    n=len(W);assert n<=512
    ep=2.**-38;aw=abs(W)
    W=np.where(abs(W)<2.**-100,0.,W);aw=abs(W)
    if not np.all(np.isfinite(W)) or np.max(aw)>=2.**100:return False
    radii=rem.copy(); absmid=np.zeros(rem.shape,dtype=object)
    row=np.zeros(n)
    for k,(lo,hi) in enumerate(mats):
        mid=(lo+hi)//2;rad=np.maximum(mid-lo,hi-mid)
        radii+=rad;absmid+=abs(mid)
        M=np.array(mid,dtype=float)/B
        C=W.T@(M@W)
        if k==0:C-=np.eye(n)
        row+=np.sum(abs(C),axis=1)
        if not np.all(np.isfinite(row)) or max(row)>=1.:return False
    U=np.where(radii==0,0.,np.nextafter(np.array(radii,dtype=float)/B,np.inf))
    A=np.where(absmid==0,0.,np.nextafter(np.array(absmid,dtype=float)/B,np.inf))
    vv=np.sum(aw,axis=1)
    bound=np.nextafter((row+ (aw.T@(U@vv))*(1+ep) + ep*(aw.T@(A@vv)))*(1+ep)+ep,np.inf)
    return np.all(np.isfinite(bound)) and max(bound)<1.


def pd(H,s,a,b,eta,alpha=F(0),R=4):
    mats,rem=coef_and_rem(H,s,a,b,eta,alpha,R)
    M=midpoint(mats[0]);n=H.n
    diag=np.sqrt(np.maximum(np.diag(M),1e-300));A=M/diag[:,None]/diag[None,:]
    try:
        L=np.linalg.cholesky(A); W=solve_triangular(L.T,np.eye(n),lower=False)/diag[:,None]
    except np.linalg.LinAlgError:return False
    if os.environ.get("SGS_FAST_FILTER")=="1" and quick_pd(mats,rem,W):return True
    # Fast non-certifying rejection: a proposal may be rejected for ANY
    # reason; acceptance still requires the exact integer test below.
    # Approximate transformed Gershgorin variation, with no error claim.
    row=np.zeros(n)
    for k,entry in enumerate(mats):
        A=midpoint(entry);C=W.T@(A@W)
        if k==0:C-=np.eye(n)
        row+=np.sum(abs(C),axis=1)
        if max(row)>1.05:return False
    V=1<<44; Vmat=np.array([[int(round(x*V)) for x in row] for row in W],dtype=object)
    if any(Vmat[j,j]==0 for j in range(n)):return False
    assert all(Vmat[i,j]==0 for i in range(n) for j in range(i))
    av=abs(Vmat);vl=limbs(Vmat);vlt=[x.T for x in vl];av1=np.sum(av,axis=1)
    def congr(M):return mm_limbs(vlt,limbs(mm_limbs(limbs(M),vl)))
    # The radius/remainder only needs its absolute row sums, not the
    # complete congruence.  Exact matrix-vector products suffice:
    # sum_j (|V|^T R |V|)_{ij}=(|V|^T R (|V|1))_i.
    radii=rem.copy()
    for k,(lo,hi) in enumerate(mats):
        mid=(lo+hi)//2;rad=np.maximum(mid-lo,hi-mid);radii+=rad
        m=congr(mid);bound=abs(m)
        if k==0: result=np.array([m[j,j]-(sum(bound[j,:])-bound[j,j]) for j in range(n)],dtype=object)
        else:result-=np.sum(bound,axis=1)
        if min(result)<=0:return False
    result-=av.T@(radii@av1)
    return min(result)>0

def cover(H,s,a,b,eta,alpha=F(0)):
    r,rp=err(H.n);assert eta*GLOW>r+alpha*rp,(float(eta*GLOW),float(r+alpha*rp))
    todo=[(a,b,0)];n=0;attempt=0;deep=0
    while todo:
        a,b,k=todo.pop();attempt+=1
        if pd(H,s,a,b,eta,alpha):n+=1;deep=max(deep,k)
        else:
            assert k<25,(s,a,b,k,alpha)
            m=(a+b)/2;todo.extend([(m,b,k+1),(a,m,k+1)])
        if attempt%20==0:print('pd progress',s,alpha,'attempts',attempt,'boxes',n,'left',len(todo),'last',float(a),float(b),flush=True)
    print('PASS positive cover',s,'alpha',alpha,'boxes',n,'depth',deep,flush=True)

# Finite negative polynomial-square witnesses. Exact dyadic vectors are
# proposed by a diagonal-scaled eigensolver; signed interval Taylor
# coefficients certify strict negativity on each accepted closed box.
def negative(H,a,b,R=10):
    mats,rem=coef_and_rem(H,1,a,b,F(0),F(0),R)
    M=midpoint(mats[0]);diag=np.sqrt(np.maximum(np.diag(M),1e-300));A=M/diag[:,None]/diag[None,:]
    l,w=eigh(A,subset_by_index=[0,0]);v=w[:,0]/diag;v=v/max(abs(v));S=1<<80;v=np.array([int(round(x*S)) for x in v],dtype=object);av=abs(v)
    def qbound(M):
        l,u=mv_bound(*M,v);vp=np.maximum(v,0);vn=np.minimum(v,0)
        return int(vp@l+vn@u),int(vp@u+vn@l)
    es=[qbound(M) for M in mats]; upper=es[0][1]+sum(max(abs(l),abs(u)) for l,u in es[1:])+int(av@rem@av)
    return upper<0

def negative_cover(H,a,b):
    todo=[(a,b,0)];n=0;attempt=0;deep=0
    while todo:
        a,b,k=todo.pop();attempt+=1
        if negative(H,a,b):n+=1;deep=max(deep,k)
        else:
            assert k<28,(a,b,k)
            m=(a+b)/2;todo.extend([(m,b,k+1),(a,m,k+1)])
        if attempt%100==0:print('neg progress',attempt,n,len(todo),float(a),float(b),flush=True)
    print('PASS negative cover',n,'depth',deep,flush=True)

# Integer-scaled 3x3 determinant polynomial. Beyond T all coefficients
# in the Taylor expansion at T are nonpositive and the constant is negative.
def det3(z):
    r,s=p.denominator,p.numerator
    M=[[s**((i-j)**2)*(s**(i+j+1)*z+r**(i+j+1))**(i+j) for j in range(3)] for i in range(3)]
    return sum(M[0][j]*(M[1][(j+1)%3]*M[2][(j+2)%3]-M[1][(j+2)%3]*M[2][(j+1)%3]) for j in range(3))
def cutoff():
    from math import factorial
    vals=[det3(z) for z in range(7)];P=[0]*7;fall=[1]
    for k in range(7):
        a,r=divmod(vals[0],factorial(k));assert r==0
        for i,c in enumerate(fall):P[i]+=a*c
        vals=[b-a for a,b in zip(vals,vals[1:])];fall=[-k*fall[0]]+[fall[i-1]-k*fall[i] for i in range(1,len(fall))]+[fall[-1]]
    T=1
    while True:
        c=[sum(P[j]*comb(j,k)*T**(j-k) for j in range(k,7)) for k in range(7)]
        if c[0]<0 and all(x<=0 for x in c):print('PASS permanent cutoff',T,flush=True);return F(T)
        T*=2;assert T<2**20

def main():
    part=sys.argv[2] if '/' in sys.argv[1] else sys.argv[1]
    if part=='negative':
        T=cutoff();negative_cover(Head(NNEG,True),HI,T);return
    s,a,b,eta,alpha={'pd0':(0,F(0),HI,ETA0,F(0)),'pd3':(3,LO,HI,ETA3,F(0)),'lower':(1,F(0),LO,ETA1,F(0)),'cross':(1,LO,HI,ETAC,ALPHA)}[part]
    N=64
    while True:
        if Z*N*p**N<F(1,2) and p*F(N+1,N)<1 and p*p*F(2*N+2,2*N)<1:
            r,rp=err(N)
            if 4*(r+alpha*rp)<eta*GLOW:break
        N+=8
    if len(sys.argv)>3:a=F(sys.argv[3])
    if len(sys.argv)>4:b=F(sys.argv[4])
    print('case',CASE,'part',part,'N',N,'eta',eta,'interval',a,b,flush=True)
    H=Head(N);cover(H,s,a,b,eta,alpha)
if __name__=='__main__':main()
