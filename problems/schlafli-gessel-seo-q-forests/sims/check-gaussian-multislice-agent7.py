#!/usr/bin/env python3
"""Exact Gaussian Schur-complement certificate for several rational q, rho=0.
All accept/reject decisions use rational or directed dyadic arithmetic.
Floating-point linear algebra only selects trial factors/vectors/weights.
"""
from fractions import Fraction as F
from math import comb, isqrt
import numpy as np
import sys

CASE=sys.argv.pop(1) if len(sys.argv)>1 and sys.argv[1] in {'4/3','5/4','6/5','8/7'} else '4/3'
CASES={
 '4/3':(F(3,4),F(25),F(1,1000),64,100,F(23),F(2320,100),F(2321,100)),
 '5/4':(F(4,5),F(16),F(1,10000),88,160,F(14),F(1431,100),F(1432,100)),
 '6/5':(F(5,6),F(12),F(1,100000),112,220,F(10),F(1031,100),F(1032,100)),
 '8/7':(F(7,8),F(8),F(1,20000000),200,400,F(13,2),F(674,100),F(676,100)),
}
BITS=160 if CASE=="8/7" else 120; B=1<<BITS
p,Z,GLOW,NP,ND,LOW,BRLO,BRHI=CASES[CASE];q=1/p;TNORM=F(6) if CASE=="8/7" else F(5)
ETA0,ETA3,ETA1={"4/3":(F(1,1000),F(1,4),F(1,10000000)),"5/4":(F(1,10000),F(1,50),F(1,10000000)),"6/5":(F(1,100000),F(1,250),F(1,100000000)),"8/7":(F(1,1000000),F(1,10000),F(1,1000000000))}[CASE]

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
ROWS=8 if CASE=="8/7" else 6
assert 1+2*(1+p**2/(1-p**4))<ROWS

def err(N):
    assert Z*N*p**N< F(1,2)
    assert p*F(N+1,N)<1 and p*p*F(2*N+2,2*N)<1
    r1=2*ROWS*(2*N+3)*p**(2*N)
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

def taylor_pd(H,s,a,b,eta,R=4):
    """Fixed dyadic invertible congruence, exact interval Taylor row sums."""
    c=(a+b)/2;h=(b-a)/2
    mats=[H.mat(s,c,h,k,eta=eta) for k in range(R+1)]
    M=midpoint(*mats[0]);N=H.N
    diag=np.sqrt(np.maximum(np.diag(M),1e-300));A=M/diag[:,None]/diag[None,:]
    try:
        L=np.linalg.cholesky(A)
        from scipy.linalg import solve_triangular
        W=solve_triangular(L.T,np.eye(N),lower=False)/diag[:,None]
    except np.linalg.LinAlgError:return False
    V=1<<48;Vmat=np.array([[int(round(x*V)) for x in row] for row in W],dtype=object)
    if any(Vmat[j,j]==0 for j in range(N)):return False
    assert all(Vmat[i,j]==0 for i in range(N) for j in range(i))
    Av=abs(Vmat);result=None
    for k,(lo,hi) in enumerate(mats):
        mid=(lo+hi)//2;rad=np.maximum(mid-lo,hi-mid)
        m=Vmat.T@mid@Vmat;r=Av.T@rad@Av
        bound=abs(m)+r
        if k==0:
            result=np.array([m[j,j]-r[j,j]-(sum(bound[j,:])-bound[j,j]) for j in range(N)],dtype=object)
        else:result-=np.sum(bound,axis=1)
        if min(result)<=0:return False
    end=H.mat(s,b,eta=eta)[1]
    rem=np.maximum(0,end-sum(x[0] for x in mats))
    result-=np.sum(Av.T@rem@Av,axis=1)
    return min(result)>0

def taylor_cover(H,s,end,eta):
    r,_=err(H.N);assert eta*GLOW>r,(eta,GLOW,float(r))
    todo=[(F(0),F(end),0)];count=0;deep=0;attempt=0
    while todo:
        a,b,k=todo.pop();attempt+=1
        if taylor_pd(H,s,a,b,eta):count+=1;deep=max(deep,k)
        else:
            assert k<22,(s,a,b,k)
            m=(a+b)/2;todo.extend([(m,b,k+1),(a,m,k+1)])
        if attempt%100==0:print('progress',s,'attempts',attempt,'boxes',count,'left',len(todo),flush=True)
    print('Taylor cover',s,'end',end,'eta',eta,'boxes',count,'depth',deep,flush=True)

def trial(H,c,h,R=7):
    # Choose finite vector-polynomial coefficients from approximate solves;
    # later exact calculations certify them, including all omitted terms.
    mats=[H.mat(1,c,h,k) for k in range(R+3)]
    mm=[(l+u)//2 for l,u in mats]
    D=np.array(mm[0][1:,1:],dtype=float)/B
    from scipy.linalg import lu_factor,lu_solve
    lu=lu_factor(D)
    # Iterative refinement uses exact integer midpoint residuals; float solves
    # only propose corrections. All actual bounds below use the original intervals.
    V=1<<(110 if CASE=="8/7" else 90);vs=[]
    for k in range(R+1):
        v=np.zeros(H.N,dtype=object);v[0]=V if k==0 else 0
        rhs=sum((mm[j]@vs[k-j] for j in range(1,k+1)),np.zeros(H.N,dtype=object))
        for _ in range(5):
            resid=(mm[0]@v+rhs)[1:]
            correction=lu_solve(lu,np.array(resid,dtype=float)/(B*V))
            v[1:]-=np.array([int(round(x*V)) for x in correction],dtype=object)
        vs.append(v)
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
    V2=(un+r0/d)**2*TNORM/GLOW
    diff=r/delta
    # Exact derivative error, actual F versus truncated F_N (z derivative).
    Eder=L*V2*(2*diff+diff**2)+rp*V2
    up=edhi/h+2*r0*r1/(d*h)+L*(r0/d)**2+Eder
    return up

def point_certificate(H,z,delta):
    elo,ehi,edhi,r0,r1,un=trial(H,z,F(0),R=0)
    r,_=err(H.N);d=delta-r;assert d>0
    # Minimize finite head, then compare actual/truncated energy.
    V2=(un+r0/d)**2*TNORM/GLOW
    diff=r/delta
    # Exact Schur identity: F=F_N+V_N^T R V_N - [(R V_N)_tail]^T D^-1 [(R V_N)_tail].
    return elo-r0*r0/d-r*V2-r*r*V2/delta, ehi+r*V2

def main():
    parts=set(sys.argv[1:]) or {'pd0','pd3','lower','der','bracket'}
    H=Head(NP)
    if 'pd0' in parts:taylor_cover(H,0,Z,ETA0)
    if 'pd3' in parts:taylor_cover(H,3,Z,ETA3)
    if 'lower' in parts:taylor_cover(H,1,LOW,ETA1)
    if parts&{'der','bracket'}:
        H=Head(ND);delta=GLOW*ETA3/2;r,rp=err(H.N);assert r<F(1,10**18),(float(r),ND)
        assert ETA3*GLOW-err(NP)[0]>delta
        _,u=H.moments(Z,F(1),1);L=F(100000);assert max(u)*TNORM<L*B
        assert 2*len(H.pp)*p**len(H.pp)<1
        if 'der' in parts:
            todo=[(LOW,Z,0)];count=0;worst=None
            while todo:
                a,b,k=todo.pop();up=derivative_certificate(H,a,b,delta,L)
                if up<0:count+=1;worst=up if worst is None else max(worst,up)
                else:
                    assert k<14,(a,b,float(up))
                    m=(a+b)/2;todo.extend([(m,b,k+1),(a,m,k+1)])
            print('strict derivative boxes',count,'worst upper',float(worst),flush=True)
        if 'bracket' in parts:
            a,b=BRLO,BRHI
            lo,_=point_certificate(H,a,delta);_,hi=point_certificate(H,b,delta)
            assert lo>0 and hi<0,(float(lo),float(hi))
            print('bracket',a,b,'lower and upper',float(lo),float(hi),flush=True)
if __name__=='__main__':main()
