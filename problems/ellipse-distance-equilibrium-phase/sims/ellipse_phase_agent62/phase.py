#!/usr/bin/env python3
"""Taylor model certificate for a continuum of ellipse aspect ratios.
Integer fixed-point intervals; floating linear algebra only proposes polynomials.
"""
from cert import *
from math import comb
from functools import lru_cache
import argparse, time
P=7
Z=(0,0)

# Coefficients, omitted function tail and omitted x-derivative tail, all scaled by S.
def q_models(c,d,p=P):
    r=c+d;K=2*J;Kpow=K+2*M
    b=[box(1),box(F(1,2))]
    for n in range(1,K+M):b.append(scale(b[-1],F(2*n-1,2*n+2)))
    pw=[[box(1)]+[Z]*p];er=[(0,0)];rp=F(1)
    for n in range(1,Kpow+1):
        prev=pw[-1];a=[add(scale(prev[k],c),scale(prev[k-1],d) if k else Z) for k in range(p+1)]
        dp=n*d*rp;rp*=r
        e0=max(0,up(rp)-sum(x[0] for x in a));e1=max(0,up(dp)-sum(k*x[0] for k,x in enumerate(a)))
        pw.append(a);er.append((e0,e1))
    result=[]
    for k in range(K+1):
        if k==0:a=[box(1)]+[Z]*p;e0=e1=0
        else:
            a=[neg(mul(b[k],x)) for x in pw[k]];e0=mul(b[k],(0,er[k][0]))[1];e1=mul(b[k],(0,er[k][1]))[1]
        for m in range(1,M+1):
            v=mul(b[m],b[m+k]);n=2*m+k
            a=[add(x,mul(v,y)) for x,y in zip(a,pw[n])]
            e0+=mul(v,(0,er[n][0]))[1];e1+=mul(v,(0,er[n][1]))[1]
        n=2*(M+1)+k
        e0+=up(r**n/(4*(1-r*r)))
        e1+=up(d*r**(n-1)/4*(F(n,1)/(1-r*r)+2*r*r/(1-r*r)**2))
        result.append((a,e0,e1))
    return result

def poly_box(q,k):
    a,e0,_=q[k];v=sum(map(hullabs,a[1:]))+e0
    return max(a[0][0]-v,S if k==0 else -(1<<200)),min(a[0][1]+v,0 if k else (1<<200))

def mscale(a,v):
    x,e0,e1=a
    return [scale(y,v) for y in x],scale((0,e0),abs(v))[1],scale((0,e1),abs(v))[1]
def madd(a,b):
    x,e0,e1=a;y,f0,f1=b
    return [add(u,v) for u,v in zip(x,y)],e0+f0,e1+f1

def amodel(q,i,j):
    p=16*i*i-1
    return madd(mscale(q[abs(i-j)],F(p,4*(i+j)**2-1)),mscale(q[i+j],F(p,4*(i-j)**2-1)))
def bmodel(q,i):return mscale(q[i],F(-(16*i*i-1),4*i*i-1))

def derivative_bound(r):
    u=r/RHO;v=r*RHO
    # |q'_0|<=2; |q'_k|<=(k+1) r^(k-1), k>=1, for r<=2/3.
    a=4*(2+(u*(2-u)/(1-u)**2+v*(2-v)/(1-v)**2)/r)
    s2=u*(1+u)/(1-u)**3;s3=u*(1+4*u+u*u)/(1-u)**4
    b=16/r*((s3+s2)*v/(1-v)+s2*v/(1-v)**2)
    return a+b

def solve_poly(q,n,p):
    # scaled weighted coordinate proposals for numerical stability
    A=np.empty((p+1,n,n));B=np.empty((p+1,n));
    for i in range(1,n+1):
        B[:,i-1]=[approx(x)*float(RHO**(-i)) for x in bmodel(q,i)[0]]
        for j in range(1,n+1):A[:,i-1,j-1]=[approx(x)*float(RHO**(j-i)) for x in amodel(q,i,j)[0]]
    H=[]
    for k in range(p+1):
        rhs=B[k].copy()
        for l in range(1,k+1):rhs-=A[l]@H[k-l]
        H.append(solve(A[0],rhs))
    return [[F(float(H[k][j-1]))*RHO**j for k in range(p+1)] for j in range(1,n+1)]

def poly_residual(q,c,d,H,p):
    r=c+d;n=len(H);u=r/RHO;v=r*RHO
    hh=[sum(map(abs,x)) for x in H];hd=[sum(k*abs(y) for k,y in enumerate(x)) for x in H]
    norm0=0;norm1=0
    for i in range(1,J+1):
        a,e0,e1=bmodel(q,i);a=a+[Z]*p
        for j,h in enumerate(H,1):
            if not hh[j-1]:continue
            v0,z0,z1=amodel(q,i,j)
            e0+=scale((0,z0),hh[j-1])[1]
            e1+=scale((0,z1),hh[j-1])[1]+scale((0,z0),hd[j-1])[1]
            for k,vv in enumerate(v0):
                for l,y in enumerate(h):
                    if y:a[k+l]=sub(a[k+l],scale(vv,y))
        t0=sum(map(hullabs,a))+e0;t1=sum(k*hullabs(x) for k,x in enumerate(a))+e1
        norm0=max(norm0,scale((0,t0),RHO**(-i))[1]);norm1=max(norm1,scale((0,t1),RHO**(-i))[1])
    # all i>=J+1; powers u^i and i^k u^i (k<=3) decrease
    k=J+1;require(k>n);require(F((k+1)**3,k**3)*u<1)
    a0=sum(x*r**(-j) for j,x in enumerate(hh,1));b0=sum(x*r**j for j,x in enumerate(hh,1))
    a1=sum(x*r**(-j) for j,x in enumerate(hd,1));b1=sum(x*r**j for j,x in enumerate(hd,1))
    tail0=u**k*(F(5,2)+2*a0+F(8,3)*k*k*b0)
    tail1=u**k*(2*a1+F(8,3)*k*k*b1+d/r*(5*(k+1)+4*(k+1)*a0+F(16,3)*k*k*(2*k+1)*b0))
    return F(max(norm0,up(tail0)),S),F(max(norm1,up(tail1)),S)

def check_model(l,r,p=P,n=76):
    c=(l+r)/2;d=(r-l)/2;require(d>0 and 0<=l<r<=F(2,3))
    q=q_models(c,d,p);margin=F(row_check([poly_box(q,k) for k in range(len(q))],r))
    # row_check returns float for display; do not rely on float for lower bound.
    # universal proven 1/20 is adequate. All row estimates checked exactly.
    H=solve_poly(q,n,p);res,resd=poly_residual(q,c,d,H,p)
    E=20*res;Ed=20*(resd/d+derivative_bound(r)*E)
    return H,E,Ed,margin

def valmodel(H,z):
    # exact interval evaluation of each parameter Taylor coefficient via Chebyshev recurrence
    p=len(H[0])-1;a=[box(1)]+[Z]*p;t0,t1=F(1),F(z)
    for j,h in enumerate(H,1):
        if j>1:t0,t1=t1,2*z*t1-t0
        for k,y in enumerate(h):a[k]=add(a[k],box(2*y*t1))
    return a

def poly_range(a):
    e=sum(map(hullabs,a[1:]));return F(a[0][0]-e,S),F(a[0][1]+e,S)

@lru_cache(None)
def bern_table(m):
    # T_j(2y-1) in degree m Bernstein basis, exact
    B=[]
    for j in range(1,m+1):
        B.append([F(sum((-1)**(j-k)*comb(2*j,2*k)*comb(m-j,l-k) for k in range(max(0,l-m+j),min(j,l)+1)),comb(m,l)) for l in range(m+1)])
    return B

def bern(H,m,der=False):
    p=len(H[0])-1;table=bern_table(m)
    out=[[box(1)]+[Z]*p for _ in range(m+1)]
    for j in range(1,m+1):
        for l,bb in enumerate(table[j-1]):
            for k,y in enumerate(H[j-1]):
                out[l][k]=add(out[l][k],box(2*bb*y))
    if der:out=[[scale(sub(v,u),F(m,2)) for u,v in zip(out[l],out[l+1])] for l in range(m)]
    return [(int(lo*S),int(hi*S)) for lo,hi in map(poly_range,out)]

def bern_split(a):
    # de Casteljau at midpoint, outward rounding
    left=[a[0]];right=[a[-1]]
    while len(a)>1:
        a=[((u[0]+v[0])//2,-((-(u[1]+v[1]))//2)) for u,v in zip(a,a[1:])]
        left.append(a[0]);right.append(a[-1])
    return left,right[::-1]

def bern_positive(a,threshold,depth=0):
    if min(x[0] for x in a)>up(threshold):return 1,F(min(x[0] for x in a),S)-threshold
    if depth>=18 or min(a[0][1],a[-1][1])<=up(threshold):raise RuntimeError('Bernstein positivity failed: '+str([float(F(a[0][0],S)-threshold),float(F(a[-1][0],S)-threshold),depth]))
    l,r=bern_split(a);n,x=bern_positive(l,threshold,depth+1);m,y=bern_positive(r,threshold,depth+1);return n+m,min(x,y)

def check_cell(l,r,mode,p=P,n=76):
    H,E,Ed,margin=check_model(l,r,p,n);error=18*E;d=(r-l)/2
    a=valmodel(H,F(-1));lo,hi=poly_range(a)
    result={'l':str(l),'r':str(r),'mode':mode,'margin':margin,'error':float(error),'minus_lo':float(lo-error),'minus_hi':float(hi+error)}
    if mode=='pos':
        m=min(48,len(H));tail=2*sum(sum(map(abs,h)) for h in H[m:]);leaves,lower=bern_positive(bern(H,m),error+tail);result.update(leaves=leaves,lower=float(lower))
    elif mode=='transition':
        m=min(48,len(H));tail=2*sum(j*j*sum(map(abs,h)) for j,h in enumerate(H[m:],m+1));dererr=2*E*RHO*(1+RHO)/(1-RHO)**3
        leaves,lower=bern_positive(bern(H,m,True),dererr+tail)
        dl,dh=poly_range([scale(x,F(k,1)/d) for k,x in enumerate(a) if k]);upper=dh+18*Ed
        require(upper<0,'parameter derivative not negative '+str(float(upper)))
        result.update(leaves=leaves,zder_lower=float(lower),rder_upper=float(upper))
    elif mode=='neg':require(hi+error<0,'negative band '+str(result))
    else:raise ValueError(mode)
    print(result,flush=True)
    return result
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('l');ap.add_argument('r');ap.add_argument('mode');ap.add_argument('--p',type=int,default=P);ap.add_argument('--n',type=int,default=76);a=ap.parse_args()
    high_rows();st=time.time();check_cell(F(a.l),F(a.r),a.mode,a.p,a.n);print('elapsed',time.time()-st,flush=True)
