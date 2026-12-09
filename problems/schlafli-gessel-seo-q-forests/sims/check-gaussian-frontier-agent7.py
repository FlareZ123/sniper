#!/usr/bin/env python3
"""Exact Gaussian Schur-complement certificate for q=3/2, rho=0.
All accept/reject decisions use rational or directed dyadic arithmetic.
Floating-point linear algebra only selects trial factors/vectors/weights.
"""
from fractions import Fraction as F
from math import comb, isqrt
import numpy as np
import sys

BITS=120; B=1<<BITS; LB=1<<(BITS//2)
p=F(2,3); q=1/p; Z=F(55); GLOW=F(1,100); TNORM=F(3)

def ceildiv(a,b): return -((-a)//b)
def intval(x):
    x=F(x); n=x.numerator*B; d=x.denominator
    return n//d,ceildiv(n,d)
def posmul(a,b):
    assert a[0]>=0 and b[0]>=0
    return a[0]*b[0]//B,ceildiv(a[1]*b[1],B)
def powpos(a,k):
    v=(B,B)
    while k:
        if k&1:v=posmul(v,a)
        k//=2
        if k:a=posmul(a,a)
    return v
def lowerprod(step,start,m=128):
    v=F(1)
    for j in range(m):v*=1-p**(start+step*j)
    rem=p**(start+step*m)/(1-p**step)
    assert rem<1
    return v*(1-rem),v
Clo,Chi=lowerprod(2,2)
Olo,Ohi=lowerprod(2,1)
assert Clo*Olo**2>GLOW
assert 1+2*(p+p**4/(1-p**5))<TNORM
assert 1+2*(1+p**2/(1-p**4))<5

def err(N):
    assert Z*N*p**N< F(1,2)
    assert p*F(N+1,N)<1 and p*p*F(2*N+2,2*N)<1
    r1=10*(2*N+3)*p**(2*N)
    return Z*r1,r1

class Head:
    def __init__(self,N):
        self.N=N; i=np.arange(N); self.sum=i[:,None]+i[None,:]; self.d=np.abs(i[:,None]-i[None,:]);
        self.pp=[intval(p**n) for n in range(2*N+4)]
        gauss=[intval(p**(k*k)) for k in range(N)]
        self.gl=np.array([v[0] for v in gauss],dtype=object)[self.d]
        self.gh=np.array([v[1] for v in gauss],dtype=object)[self.d]
        c=[F(1)]
        for k in range(1,N):c.append(c[-1]*p**(2*k-1)/(1-p**(2*k)))
        cl=np.zeros((N,N),dtype=object); ch=cl.copy()
        for i in range(N):
            for j in range(i+1):cl[i,j],ch[i,j]=intval(c[i-j])
        lo=(cl.T@cl)//B; hi=ceildiv(ch.T@ch,B)
        a,b=intval(Clo)[0],intval(Chi)[1]
        self.sl=lo*a//B; self.sh=ceildiv(hi*b,B)
    def moments(self,c,h,k):
        # kth Taylor coefficient in t for L_n(c+h t), c,h>=0.
        z=intval(c); hh=intval(h); lo=[];hi=[]
        for n,t in enumerate(self.pp):
            if n==0 or k>n-1:
                x=(B,B) if n==0 and k==0 else (0,0)
            else:
                f=posmul(z,t); f=(B+f[0],B+f[1]);
                x=posmul(powpos(f,n-1-k),powpos(posmul(hh,t),k)); b=comb(n-1,k);x=(b*x[0],b*x[1])
            lo.append(x[0]);hi.append(x[1])
        return np.array(lo,dtype=object),np.array(hi,dtype=object)
    def mat(self,s,c,h=F(1),k=0,eta=F(0)):
        l,u=self.moments(c,h,k); ind=self.sum+s
        if k==0:l=l-B;u=u-B
        # All L_n-1 are nonnegative in this slice.
        assert min(l)>=0
        a=self.gl*l[ind]//B; b=ceildiv(self.gh*u[ind],B)
        if k==0:
            t=1-eta
            a+=self.sl*t.numerator//t.denominator
            b+=ceildiv(self.sh*t.numerator,t.denominator)
        return a,b

def midpoint(a,b):return np.array((a+b)//2,dtype=float)/B

def cert_pd(a,b,pen=None):
    """Strict PSD certificate: rational LL^T plus verified DD remainder."""
    a=a.copy();b=b.copy();N=len(a);i=np.arange(N)
    if pen is not None:a[i,i]-=pen;b[i,i]-=pen
    m=midpoint(a,b)
    d=np.sqrt(np.maximum(np.diag(m),1e-300));A=m/d[:,None]/d[None,:]
    try:
        lam=np.linalg.eigvalsh(A)[0]
        if lam<=0:return False
        # Factor after subtracting positive diagonal margin in scaled coordinates.
        L=np.linalg.cholesky(A-np.eye(N)*(lam/2))*d[:,None]
    except np.linalg.LinAlgError:return False
    Li=np.array([[int(round(x*LB)) for x in row] for row in L],dtype=object)
    Q=Li@Li.T
    # Difference in original units. Apply positive dyadic weights so DD
    # is tested in a reasonably scaled congruence.
    w=np.array([1<<max(0,min(60,30+int(round(-np.log2(x))))) for x in d],dtype=object)
    rlo=a-Q;rhi=b-Q
    R=np.maximum(abs(rlo),abs(rhi));R[i,i]=0
    return all(rlo[j,j]*w[j]>sum(R[j,k]*w[k] for k in range(N)) for j in range(N))

def chord_cover(H,s,end,eta):
    r,_=err(H.N);assert eta*GLOW>r
    todo=[(F(0),F(end),0)];count=0;deep=0
    cache={}
    def get(x):
        if x not in cache:cache[x]=H.mat(s,x,eta=eta)
        return cache[x]
    while todo:
        a,b,k=todo.pop();A=get(a);D=get(b);_,U=H.mat(s,b,k=2)
        diag=np.diag(midpoint(*A));w=np.array([1<<max(0,min(60,30+int(round(-.5*np.log2(x))))) for x in diag],dtype=object)
        # U is 2nd Taylor coefficient; chord error=(b-a)^2 U/4.
        t=(b-a)**2/4
        pen=np.array([ceildiv(t.numerator*sum(U[j,k]*w[k] for k in range(H.N)),t.denominator*w[j]) for j in range(H.N)],dtype=object)
        if cert_pd(*A,pen) and cert_pd(*D,pen):
            count+=1;deep=max(deep,k)
        else:
            assert k<22,(s,a,b,k)
            m=(a+b)/2;todo.extend([(a,m,k+1),(m,b,k+1)])
    print('chord',s,'end',end,'eta',eta,'boxes',count,'depth',deep,flush=True)

# Signed interval operations for the short Taylor energy/residual certificates.
def muliv(a,b):
    al,ah=a;bl,bh=b
    v=[al*bl,al*bh,ah*bl,ah*bh]
    return min(v)//B,ceildiv(max(v),B)
def add(a,b):return a[0]+b[0],a[1]+b[1]

def trial(H,c,h,R=7):
    # Choose finite vector-polynomial coefficients from approximate solves;
    # later exact calculations certify them, including all omitted terms.
    mats=[H.mat(1,c,h,k) for k in range(R+3)]
    mm=[midpoint(*x) for x in mats]
    D=mm[0][1:,1:];us=[]
    for k in range(R+1):
        rhs=mm[0][1:,0].copy() if k==0 else sum(mm[j][1:,:]@us[k-j] for j in range(1,k+1))
        u=np.r_[1. if k==0 else 0.,-np.linalg.solve(D,rhs)];us.append(u)
    # Exact rational trial values, denominator 2^60. No numerical proof dependency.
    V=1<<60; vs=[np.array([int(round(x*V)) for x in u],dtype=object) for u in us]
    N=H.N; I=np.arange(N)
    # Matrix coefficient remainder bound via positivity of all higher Taylor coeffs.
    # M0 includes SG and E, higher entries all >=0.
    end=H.mat(1,c+h)[1]
    rem=np.maximum(0,end-sum(x[0] for x in mats))
    # derivative with respect to t: h*d_z M evaluated at t=1.
    dend=H.mat(1,c+h,h,k=1)[1]
    remd=np.maximum(0,dend-sum(k*mats[k][0] for k in range(1,len(mats))))
    # Exact interval mat-vector convolution; interval endpoints scaled B*V.
    def mv(M,v):
        l,u=M;vp=np.maximum(v,0);vn=np.minimum(v,0)
        return l@vp+u@vn,u@vp+l@vn
    J=R+len(mats)-1
    bl=[np.zeros(N,dtype=object) for _ in range(J+1)];bu=[x.copy() for x in bl]
    for k,M in enumerate(mats):
        for j,v in enumerate(vs):
            l,u=mv(M,v);bl[k+j]+=l;bu[k+j]+=u
    av=sum(abs(v) for v in vs);adv=sum(k*abs(vs[k]) for k in range(1,len(vs))) if R else np.zeros(N,dtype=object)
    # Residual l1 norm (tail rows), including full coefficient remainder.
    r0=sum(sum(np.maximum(abs(l[1:]),abs(u[1:]))) for l,u in zip(bl,bu))+sum((rem@av)[1:])
    r1=sum(k*sum(np.maximum(abs(bl[k][1:]),abs(bu[k][1:]))) for k in range(1,len(bl)))+sum((rem@adv+remd@av)[1:])
    # Scalar energy coefficients, scale B*V^2.
    el=[0]*(J+R+1);eu=el.copy()
    for j,v in enumerate(vs):
        vp=np.maximum(v,0);vn=np.minimum(v,0)
        for k,(l,u) in enumerate(zip(bl,bu)):
            el[j+k]+=int(vp@l+vn@u);eu[j+k]+=int(vp@u+vn@l)
    er=int(av@rem@av);erd=int(2*adv@rem@av+av@remd@av)
    den=B*V*V
    elo=F(el[0]-sum(max(abs(l),abs(u)) for l,u in zip(el[1:],eu[1:]))-er,den)
    ehi=F(eu[0]+sum(max(abs(l),abs(u)) for l,u in zip(el[1:],eu[1:]))+er,den)
    edhi=F((eu[1] if len(eu)>1 else 0)+sum(k*max(abs(el[k]),abs(eu[k])) for k in range(2,len(eu)))+erd,den)
    return elo,ehi,edhi,F(int(r0),B*V),F(int(r1),B*V),F(int(sum(av)),V)

def derivative_certificate(H,a,b,delta,L):
    c=(a+b)/2;h=(b-a)/2
    elo,ehi,edhi,r0,r1,un=trial(H,c,h)
    r,rp=err(H.N);d=delta-r;assert d>0
    # v_N head l2 <= l1(U)+residual/d; full optimal extension l2 <= sqrt(T/g)*head l2.
    assert un+r0/d<2
    V2=4*TNORM/GLOW
    diff=r/delta
    # Exact derivative error, actual F versus truncated F_N (z derivative).
    Eder=L*V2*(2*diff+diff**2)+rp*V2
    up=edhi/h+2*r0*r1/(d*h)+L*(r0/d)**2+Eder
    return up

def point_certificate(H,z,delta):
    elo,ehi,edhi,r0,r1,un=trial(H,z,F(0),R=0)
    r,_=err(H.N);d=delta-r;assert d>0
    # Minimize finite head, then compare actual/truncated energy.
    assert un+r0/d<2
    V2=4*TNORM/GLOW
    # Exact Schur identity: F=F_N+V_N^T R V_N - [(R V_N)_tail]^T D^-1 [(R V_N)_tail].
    return elo-r0*r0/d-r*V2-r*r*V2/delta, ehi+r*V2

def permanent():
    import sympy as sp
    z=sp.symbols('z');qq=sp.Rational(3,2)
    polys={}
    for m in range(4,8):
        h=[None]+[(z+qq**n)**(n-1) for n in range(1,2*m)]
        P=sp.Poly(sp.Matrix(m,m,lambda i,j:h[i+j+1]).det(method='domain-ge'),z)
        polys[m]=P
    def signs(P):return [1 if x>0 else -1 for x in P.all_coeffs()[::-1] if x]
    def changes(P):s=signs(P);return sum(a!=b for a,b in zip(s,s[1:]))
    assert changes(polys[4])==1 and polys[4].LC()<0 and polys[4].eval(101)<0
    for m,a,b in [(5,67,101),(6,58,67)]:
        P=polys[m];assert changes(P)==2 and P.LC()>0 and P.eval(0)>0 and P.eval(a)<0 and P.eval(b)<0
    P=polys[7];Q=sp.Poly(P.as_expr().subs(z,55+3*z),z);d=Q.degree();cs=[Q.nth(k) for k in range(d+1)]
    bc=[sum(cs[k]*sp.Rational(comb(i,k),comb(d,k)) for k in range(i+1)) for i in range(d+1)]
    assert all(x<0 for x in bc)
    print('permanent exclusion: D7 negative Bernstein on [55,58], D6 [58,67], D5 [67,101], D4 [101,infty)',flush=True)

def main():
    parts=set(sys.argv[1:]) or {'pd0','pd3','lower','der','bracket','poly'}
    H=Head(40)
    if 'pd0' in parts:chord_cover(H,0,55,F(1,100))
    if 'pd3' in parts:chord_cover(H,3,55,F(1,2))
    if 'lower' in parts:chord_cover(H,1,52,F(1,1000000))
    if parts&{'der','bracket'}:
        H=Head(64);delta=F(1,250);r,rp=err(H.N);assert r<F(1,10**16)
        # Actual B3 >= (1/2-r40/g)G >= delta I.
        assert F(1,2)*GLOW-err(40)[0]>delta
        _,u=H.moments(Z,F(1),1);L=F(10000);assert max(u)*TNORM<L*B
        # For indices beyond precomputed range, L_n'<=2n p^n<1.
        assert 2*len(H.pp)*p**len(H.pp)<1
        if 'der' in parts:
            todo=[(F(52),F(55),0)];count=0;worst=None
            while todo:
                a,b,k=todo.pop();up=derivative_certificate(H,a,b,delta,L)
                if up<0:count+=1;worst=up if worst is None else max(worst,up)
                else:
                    assert k<12,(a,b,float(up))
                    m=(a+b)/2;todo.extend([(a,m,k+1),(m,b,k+1)])
            print('strict derivative boxes',count,'worst upper',float(worst),flush=True)
        if 'bracket' in parts:
            a,b=F(1043,20),F(1304,25)
            lo,_=point_certificate(H,a,delta);_,hi=point_certificate(H,b,delta)
            assert lo>0 and hi<0,(float(lo),float(hi))
            print('bracket',a,b,'lower and upper',float(lo),float(hi),flush=True)
    if 'poly' in parts:permanent()
if __name__=='__main__':main()
