#!/usr/bin/env python3
"""Independent exact finite-ellipse phase certificate; floating point proposes H only.
All interval and residual acceptances are integer or Fraction inequalities.
"""
import argparse
from fractions import Fraction as F
from math import comb, lcm
from functools import lru_cache
import numpy as np
from scipy.linalg import lu_factor, lu_solve

S=1<<112
RHO=F(9,10)
I=180; N=76; M=96; K=307; THETA=10

def ceildiv(n,d):
    assert d>0
    return -((-n)//d)

def sfceil(x): return ceildiv(x.numerator*S,x.denominator)

def mulint(a,b):
    return (a[0]*b[0]//S,ceildiv(a[1]*b[1],S))

# Binomial coefficient magnitudes b_1=1/2, b_{n+1}=b_n(2n-1)/(2n+2).
BLO=[(0,0),(S//2,S//2)]
for m in range(1,M+K):
    l,h=BLO[-1]; BLO.append((l*(2*m-1)//(2*m+2),ceildiv(h*(2*m-1),2*m+2)))
PROD=[[mulint(BLO[m],BLO[m+k]) for m in range(1,M+1)] for k in range(K+1)]

@lru_cache(None)
def ratio_pow(d):
    return (RHO**d).as_integer_ratio()

def powers(c,d,D):
    """Outward interval coefficients of (c+d*x)^n, degrees <= D."""
    den=lcm(c.denominator,d.denominator); cn=int(c*den); dn=int(d*den)
    assert cn>=0 and dn>=0
    lo=[[S]+[0]*D]; hi=[[S]+[0]*D]
    for n in range(2*(M+1)+K):
        a,b=lo[-1],hi[-1]
        lo.append([(cn*a[j]+(dn*a[j-1] if j else 0))//den for j in range(D+1)])
        hi.append([ceildiv(cn*b[j]+(dn*b[j-1] if j else 0),den) for j in range(D+1)])
    return lo,hi

def qmodels(c,d,D):
    lo,hi=powers(c,d,D); R=c+THETA*d
    assert R<=F(3,4)
    ph=[S]
    for _ in range(2*(M+1)+K): ph.append(ceildiv(ph[-1]*R.numerator,R.denominator))
    Q=[]; E0=[]; E1=[]
    for k in range(K+1):
        if k==0:
            a=[S]+[0]*D; b=a.copy()
        else:
            bl,bh=BLO[k]
            a=[-ceildiv(bh*x,S) for x in hi[k]]
            b=[-(bl*x//S) for x in lo[k]]
        for m,(pl,pu) in enumerate(PROD[k],1):
            n=2*m+k
            a=[x+pl*y//S for x,y in zip(a,lo[n])]
            b=[x+ceildiv(pu*y,S) for x,y in zip(b,hi[n])]
        p=[(x+y)//2 for x,y in zip(a,b)]
        es=[max(v-x,y-v) for x,y,v in zip(a,b,p)]
        # Positive majorant of both signed terms at c+theta*d is <= 2 R^k.
        # x-Taylor tail: theta^(-D-1) and (D+1)*theta^(-D-1).
        te=ceildiv(2*ph[k],THETA**(D+1)) if d else 0
        td=ceildiv(2*(D+1)*ph[k],THETA**(D+1)) if d else 0
        # All omitted m terms at theta have sum <= R^(2M+2+k), since R<=3/4.
        # Their x-derivative on [-1,1] also has this bound: n theta^-n <= 1.
        me=ph[2*(M+1)+k]
        Q.append(p); E0.append(sum(es)+te+me)
        E1.append(sum(j*e for j,e in enumerate(es))+td+(me if d else 0))
    return Q,E0,E1

def matentry(i,j,Q,E0,E1,D):
    f=16*i*i-1; a=4*(i+j)**2-1; b=4*(i-j)**2-1
    p,q=ratio_pow(j-i); den=a*b*q; c=abs(b)
    ks=abs(i-j); kt=i+j
    v=[(f*p*(x*b+y*a))//den for x,y in zip(Q[ks],Q[kt])]
    ae=ceildiv(f*p*(E0[ks]*c+E0[kt]*a),a*c*q)+D+1
    de=ceildiv(f*p*(E1[ks]*c+E1[kt]*a),a*c*q)+D*(D+1)//2
    return v,ae,de

def rhsentry(i,Q,E0,E1,D):
    p,q=ratio_pow(-i); f=(16*i*i-1)*p; den=(4*i*i-1)*q
    v=[-f*x//den for x in Q[i]]
    return v,ceildiv(f*E0[i],den)+D+1,ceildiv(f*E1[i],den)+D*(D+1)//2

# Analytic upper-row proof (same kernel, independent rational evaluation).
u=F(2,3)/RHO; v=F(2,3)*RHO
HIGH=F(3,20)-2*(u**17/(1-u)+v**17/(1-v))-F(8,3)*128**2*u**128*v/(1-v)
assert HIGH>F(1,20)
assert F(129**2,128**2)*u<1
assert F(16*128**2-1,4*(2*128-16)**2-1)<F(7,6)
assert (1-u)*(1-v)>F(9,100)

def mats(c,d,D,check_margin=True):
    Q,E0,E1=qmodels(c,d,D)
    B=np.empty((D+1,I,N),dtype=object); rhs=np.empty((D+1,I),dtype=object)
    be0=[]; be1=[]; re0=[]; re1=[]; margin=HIGH
    R=c+d; u=R/RHO; v=R*RHO
    up=[u**i for i in range(I+2)]; vp=[v**i for i in range(I+2)]
    for i in range(1,I+1):
        row0=row1=fullerr=0; rowpoly=[0]*(D+1)
        jmax=I if i<128 and check_margin else N
        for j in range(1,jmax+1):
            val,e0,e1=matentry(i,j,Q,E0,E1,D)
            if j<=N:
                B[:,i-1,j-1]=val; row0+=e0; row1+=e1
            if i<128 and check_margin:
                rowpoly=[x+y for x,y in zip(rowpoly,val)]; fullerr+=e0
        be0.append(row0); be1.append(row1)
        if i<128 and check_margin:
            # Signs: diagonal positive and all off-diagonal entries <=0.
            # Thus signed row sum is exactly the weighted dominance margin.
            tail=2*vp[I+1-i]/(1-v)+F(8,3)*i*i*up[i]*vp[I+1]/(1-v)
            lower=F(rowpoly[0]-sum(abs(x) for x in rowpoly[1:])-fullerr,S)-tail
            margin=min(margin,lower)
            assert lower>F(1,20),('row margin',i,float(lower),c,d)
        val,e0,e1=rhsentry(i,Q,E0,E1,D)
        rhs[:,i-1]=val; re0.append(e0); re1.append(e1)
    return B,rhs,be0,be1,re0,re1,margin

def propose(B,b,D,refine):
    Bf=np.asarray(B,dtype=float)/float(S); bf=np.asarray(b,dtype=float)/float(S)
    LU=lu_factor(Bf[0,:N]); hf=np.zeros((D+1,N)); h=np.empty((D+1,N),dtype=object)
    for l in range(D+1):
        target=bf[l,:N].copy()
        for k in range(1,l+1): target-=Bf[k,:N]@hf[l-k]
        hf[l]=lu_solve(LU,target)
        h[l]=[int(round(float(x)*S)) for x in hf[l]]
        # Exact-residual iterative refinement is still merely proposal generation.
        for _ in range(refine):
            r=b[l,:N]*S
            for k in range(l+1): r=r-B[k,:N]@h[l-k]
            correction=lu_solve(LU,np.asarray(r,dtype=float)/float(S*S))
            h[l]=h[l]+[int(round(float(x)*S)) for x in correction]
    return h

def opderiv(R):
    if not R:return F(0)
    u=R/RHO; v=R*RHO
    s2=u*(1+u)/(1-u)**3; s3=u*(1+4*u+u*u)/(1-u)**4
    return 4*(2+(u*(2-u)/(1-u)**2+v*(2-v)/(1-v)**2)/R)+16/R*((s3+s2)*v/(1-v)+s2*v/(1-v)**2)

def residual(B,b,be0,be1,re0,re1,h,c,d,D):
    H0=[sum(abs(x) for x in h[:,j]) for j in range(N)]
    H1=[sum(k*abs(h[k,j]) for k in range(D+1)) for j in range(N)]
    rr=np.zeros((2*D+1,I),dtype=object); rr[:D+1]=b*S
    for k in range(D+1):
        for l in range(D+1): rr[k+l]-=B[k]@h[l]
    m0=max(H0);m1=max(H1)
    R0=max(sum(abs(x) for x in rr[:,i])+be0[i]*m0+re0[i]*S for i in range(I))
    R1=max(sum(k*abs(rr[k,i]) for k in range(2*D+1))+be1[i]*m0+be0[i]*m1+re1[i]*S for i in range(I))
    R0=F(R0,S*S); R1=F(R1,S*S)
    R=c+d; u=R/RHO; v=R*RHO; i=I+1
    # Evaluate tail at i=181 directly (no division by R^j).
    assert u*F((i+1)**3,i**3)<1
    U0=sum(F(H0[j-1],S)*u**(i-j) for j in range(1,N+1))
    U1=sum(F(H1[j-1],S)*u**(i-j) for j in range(1,N+1))
    V0=u**i*sum(F(H0[j-1],S)*v**j for j in range(1,N+1))
    V1=u**i*sum(F(H1[j-1],S)*v**j for j in range(1,N+1))
    t0=F(5,2)*u**i+2*U0+F(8,3)*i*i*V0
    t1=2*U1+F(8,3)*i*i*V1
    if d: t1+=d/R*(5*(i+1)*u**i+4*(i+1)*U0+F(16,3)*i*i*(2*i+1)*V0)
    R0=max(R0,t0); R1=max(R1,t1)
    E=20*R0; Er=20*(R1/d+opderiv(R)*E) if d else F(0)
    return E,Er,H0

@lru_cache(None)
def bern_matrix(m):
    L=lcm(*(comb(m,l) for l in range(m+1))); den=L*10**m*S
    a=np.empty((m+1,m),dtype=object)
    for l in range(m+1):
        for j in range(1,m+1):
            x=sum((-1)**(j-k)*comb(2*j,2*k)*comb(m-j,l-k) for k in range(max(0,l-m+j),min(j,l)+1))
            a[l,j-1]=x*(L//comb(m,l))*9**j*10**(m-j)
    return a,den

def bern_check(rows,den,error,depth=0):
    low=min(row[0]-sum(abs(v) for v in row[1:]) for row in rows)
    if F(low,den)>error:return F(low,den)-error,1,depth
    if depth>=12:raise AssertionError(('Bernstein limit',float(F(low,den)-error)))
    n=len(rows)-1; cur=rows; left=[];right=[]
    for k in range(n+1):
        scale=1<<(n-k); left.append([scale*v for v in cur[0]]);right.append([scale*v for v in cur[-1]])
        cur=[[x+y for x,y in zip(a,b)] for a,b in zip(cur,cur[1:])]
    x=bern_check(left,den*(1<<n),error,depth+1)
    y=bern_check(right[::-1],den*(1<<n),error,depth+1)
    return min(x[0],y[0]),x[1]+y[1],max(x[2],y[2])

def ang(h,H0,E,derivative=False,m=48):
    a,den=bern_matrix(m)
    arr=2*(a@h[:,:m].T);arr[:,0]+=den
    if derivative:arr=(m//2)*(arr[1:]-arr[:-1])
    tail=2*sum(F(H0[j-1],S)*RHO**j*(j*j if derivative else 1) for j in range(m+1,N+1))
    err=tail+(2*E*RHO*(1+RHO)/(1-RHO)**3 if derivative else 18*E)
    return bern_check(arr.tolist(),den,err)

def minor(h):
    a=np.array([(-1)**j*9**j*10**(N-j) for j in range(1,N+1)],dtype=object)
    den=S*10**N; vals=2*(h@a); vals[0]+=den
    return [F(x,den) for x in vals]

def cell(l,R,mode,D=12,refine=0):
    c=(l+R)/2; d=(R-l)/2
    B,b,e0,e1,f0,f1,margin=mats(c,d,D)
    h=propose(B,b,D,refine)
    E,Er,H0=residual(B,b,e0,e1,f0,f1,h,c,d,D)
    hv=minor(h); lo=hv[0]-sum(abs(x) for x in hv[1:])-18*E; hi=hv[0]+sum(abs(x) for x in hv[1:])+18*E
    if mode=='pos': result=ang(h,H0,E)
    elif mode=='trans':
        result=ang(h,H0,E,True)
        der=(hv[1]+sum(k*abs(hv[k]) for k in range(2,D+1)))/d+18*Er
        assert der<0,('transition derivative',float(der))
        result=(*result,der)
    elif mode=='neg':
        assert hi<0,('negative',float(hi));result=(hi,)
    elif mode=='point':result=(lo,hi)
    else: raise ValueError(mode)
    print('PASS',mode,str(l),str(R),'margin',float(margin),'E',float(E),'Er',float(Er),'result',tuple(float(x) for x in result),flush=True)
    return result

def point(a):
    r=(a-1)/(a+1)
    return cell(r,r,'point',0,3)

def approximate_root():
    from scipy.optimize import brentq
    b=np.zeros(2*M+2*N+1);b[1]=.5
    for n in range(1,len(b)-1):b[n+1]=b[n]*(2*n-1)/(2*n+2)
    j=np.arange(1,N+1);i=j[:,None]
    def fun(a):
        r=(a-1)/(a+1); p=r**np.arange(len(b)); q=np.empty(2*N+1)
        q[0]=1+sum(b[m]**2*p[2*m] for m in range(1,M+1))
        for k in range(1,len(q)):
            q[k]=-b[k]*p[k]+sum(b[m]*b[m+k]*p[2*m+k] for m in range(1,M+1))
        A=(16*i*i-1)*(q[abs(i-j)]/(4*(i+j)**2-1)+q[i+j]/(4*(i-j)**2-1))
        bb=-(16*j*j-1)*q[j]/(4*j*j-1)
        return 1+2*np.dot(np.linalg.solve(A,bb),(-1.)**j)
    return brentq(fun,2.6001,2.6002,xtol=5e-15)

def main():
    p=argparse.ArgumentParser();p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=67);p.add_argument('--points',action='store_true');p.add_argument('--only-points',action='store_true');p.add_argument('--degree',type=int,default=12);args=p.parse_args()
    if not args.only_points:
        for i in range(args.start,args.end):
            l=F(i,100);r=min(F(i+1,100),F(2,3)); mode='pos' if i<43 else 'trans' if i<45 else 'neg'
            cell(l,r,mode,args.degree)
    if args.points or args.only_points:
        assert point(F(26001,10000))[0]>0
        assert point(F(26002,10000))[1]<0
        z=approximate_root();print('approximate root (proposal only)',repr(z),flush=True)
        den=10**14;n=int(z*den)
        # The exact checks, not the proposal or its rounding, certify the bracket.
        for width in [1,2,4,8]:
            l=F(n-width,den);r=F(n+width+1,den)
            if point(l)[0]>0 and point(r)[1]<0:
                print('CERTIFIED ASPECT BRACKET',n-width,n+width+1,den,flush=True);break
        else: raise AssertionError('no sharp bracket')
if __name__=='__main__':main()
