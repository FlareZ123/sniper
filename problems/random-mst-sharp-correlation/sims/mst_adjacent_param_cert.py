"""Exact parameter-cell certificate for an adjacent-edge MST ratio bound.
The two-dimensional parameter cover and all counted time intervals are exact.
NumPy floating point is only a cost/weight proposal heuristic.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import exp
import argparse
import numpy as np

SCALE=10**10
@lru_cache(None)
def exp_interval(x):
    assert x>=0
    term=total=Q(1)
    for n in range(1,41):
        term*=-x/n;total+=term
        if n==39:lo=total
    hi=total
    return Q(lo.numerator*SCALE//lo.denominator,SCALE),Q(-(-hi.numerator*SCALE//hi.denominator),SCALE)


def shrink(e,cell):
    r0,r1,s0,s1=cell
    cap=(e-(1-e)*r0)/(2+r0)
    if cap<s0:return None
    return r0,r1,s0,min(s1,cap)


def upper(e,cell,beta,lam):
    r0,r1,s0,s1=cell
    E=e*(1+r1)
    return min(r1+(1+beta)*s1,E-r0*s0+(beta-1)*s1)+lam*E

@lru_cache(None)
def params(e,cell,l,u,exact):
    r0,r1,s0,s1=cell
    if not exact:
        e,r0,r1,s0,s1,l,u=map(float,(e,r0,r1,s0,s1,l,u))
        low=exp(-u);high=exp(-l);highr=exp(-l/(1+r1))
    else:
        low=exp_interval(u)[0];high=exp_interval(l)[1];highr=exp_interval(l/(1+r1))[1]
    H=(2*low-e)/((1+1/(1+r0))*(1-s0))
    G=(high+highr)/2
    alpha=(1-r1)/2
    if H<=0 or G>=1 or alpha<=0:return None
    return H,G,alpha

@lru_cache(None)
def boxes(N,beta,lam):
    idx=np.arange(N)/N;idu=np.arange(1,N+1)/N
    x0=idx[:,None]/(1+lam);x1=idu[:,None]/(1+lam)
    z0=idx[None,:]/(beta+lam);z1=idu[None,:]/(beta+lam)
    feas=(1+lam)*x0+(beta+lam)*z0<=1+1e-14
    x1=np.minimum(x1,(1-(beta+lam)*z0)/(1+lam))
    z1=np.minimum(z1,(1-(1+lam)*x0)/(beta+lam))
    return x0,x1,z0,z1,feas


def propose(e,cell,beta,lam,l,u,B,bins=24):
    par=params(e,cell,l,u,False)
    if par is None:return False
    H,G,alpha=par;beta,lam,B=map(float,(beta,lam,B))
    x0,x1,z0,z1,feas=boxes(bins,beta,lam)
    S=G+B/(2*lam)-B*(alpha+1/(2*lam))*x0-B*(alpha+beta/(2*lam))*z0
    X=B*x1;Z=B*z1;V=X+Z;w=np.minimum(V/3,Z/2)
    lhs=np.minimum(H*(1-H),S*(1-S))
    with np.errstate(divide='ignore',invalid='ignore'):
        rhs0=V+np.maximum(0,2*S-1)*w+w*w-(V-w)**2/(2*S+V-w)
        rhs1=S*X/(S+X)+S*(Z/2)/(S+Z/2)+S*Z+Z*Z/2
        rhs2=2*S*(Z/2)/(S+Z/2)+2*S*X+X*X
        rhs=np.minimum(rhs0,np.minimum(rhs1,rhs2))
    ok=(H<=S)&(S<1)&(V<=1)&(lhs>rhs)
    return np.all(ok|~feas|(S<H))


def cert(e,cell,beta,lam,l,u,B,depth=12):
    par=params(e,cell,l,u,True)
    if par is None:return False
    H,G,alpha=par;M=1+lam;N=beta+lam
    def recurse(x0,x1,z0,z1,d):
        if M*x0+N*z0>B:return True
        x1=min(x1,(B-N*z0)/M);z1=min(z1,(B-M*x0)/N)
        if x1<x0 or z1<z0:return True
        S=G+B/(2*lam)-(alpha+1/(2*lam))*x0-(alpha+beta/(2*lam))*z0
        if S<H:return True
        X=x1;Z=z1;V=X+Z;w=min(V/3,Z/2)
        if 0<H<=S<1 and 0<=V<=1:
            lhs=min(H*(1-H),S*(1-S))
            rhs0=V+max(Q(0),2*S-1)*w+w*w-(V-w)**2/(2*S+V-w)
            rhs1=S*X/(S+X)+S*(Z/2)/(S+Z/2)+S*Z+Z*Z/2
            rhs2=2*S*(Z/2)/(S+Z/2)+2*S*X+X*X
            if lhs>min(rhs0,rhs1,rhs2):return True
        if not d:return False
        if (x1-x0)*M>=(z1-z0)*N:
            mid=(x0+x1)/2
            if mid==x0==x1:return False
            return recurse(x0,mid,z0,z1,d-1) and recurse(mid,x1,z0,z1,d-1)
        mid=(z0+z1)/2
        if mid==z0==z1:return False
        return recurse(x0,x1,z0,mid,d-1) and recurse(x0,x1,mid,z1,d-1)
    return recurse(Q(0),B/M,Q(0),B/N,depth)


def integral(e,cell,beta,lam,step,bins,exact):
    total=Q(0);count=0;grid=10000 if exact else 2000
    for i in range(1,int(4/step)):
        l=i*step;u=l+step;lo,hi=0,grid
        while lo+1<hi:
            mid=(lo+hi)//2
            if propose(e,cell,beta,lam,l,u,Q(mid,grid),bins):lo=mid
            else:hi=mid
        if exact:
            lo=lo*99//100
            while lo and not cert(e,cell,beta,lam,l,u,Q(lo,grid)):lo=lo*99//100
        if lo:
            if exact:assert cert(e,cell,beta,lam,l,u,Q(lo,grid))
            count+=1;total+=step*Q(lo,grid)
    return total,count

WEIGHTS=[(Q(b),Q(1,2)) for b in [1,Q(3,2),2,3,5,8]]+[(Q(b),Q(1,3)) for b in [2,3,5]]

def solve_cell(e,cell,depth=8):
    cell0=cell;cell=shrink(e,cell)
    if cell is None:return []
    estimates=[]
    for beta,lam in WEIGHTS:
        a,_=integral(e,cell,beta,lam,Q(1,50),16,False)
        up=upper(e,cell,beta,lam)
        estimates.append((a-up,beta,lam))
    estimates.sort(reverse=True)
    for margin,beta,lam in estimates[:2]:
        if margin<Q(1,500):continue
        a,n=integral(e,cell,beta,lam,Q(1,200),32,True)
        up=upper(e,cell,beta,lam)
        if a>up:
            print('PASS cell',cell,'weights',beta,lam,'intervals',n,'area',a,'upper',up,'margin',float(a-up),flush=True)
            return [(cell,beta,lam,a,up)]
    if depth<=0:raise RuntimeError(('uncertified cell',cell,estimates[:2]))
    r0,r1,s0,s1=cell
    # Split the actual shrunk rectangle; excluded part is infeasible by shrink().
    if (r1-r0)*(e/2)>=(s1-s0)*(e/(1-e)):
        mid=(r0+r1)/2
        cells=[(r0,mid,s0,s1),(mid,r1,s0,s1)]
    else:
        mid=(s0+s1)/2
        cells=[(r0,r1,s0,mid),(r0,r1,mid,s1)]
    print('split',cell,'best heuristic margin',float(estimates[0][0]),flush=True)
    return [x for c in cells for x in solve_cell(e,c,depth-1)]

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--epsilon',type=Q,default=Q(1,4));p.add_argument('--part',type=int,default=-1);p.add_argument('--grid',type=int,default=4);p.add_argument('--depth',type=int,default=8);args=p.parse_args();e=args.epsilon;N=args.grid
    R=e/(1-e);S=e/2
    allcert=[]
    for i in range(N):
        for j in range(N):
            if args.part>=0 and i*N+j!=args.part:continue
            cell=(R*i/N,R*(i+1)/N,S*j/N,S*(j+1)/N)
            allcert+=solve_cell(e,cell,args.depth)
    print('PASS COVER',args.part,'cells',len(allcert),'minimum margin',min((x[3]-x[4] for x in allcert),default=Q(0)),flush=True)
