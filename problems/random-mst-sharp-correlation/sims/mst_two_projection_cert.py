"""Rational certificate for the averaged two-fixed-projection MST bound.
Floating point proposes interval costs; only exact Fraction comparisons count.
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
        term*=-x/n
        total+=term
        if n==39: lo=total
    hi=total
    return Q(lo.numerator*SCALE//lo.denominator,SCALE),Q(-(-hi.numerator*SCALE//hi.denominator),SCALE)


def params(e,beta,lam,l,u,exact=True):
    if exact:
        h=exp_interval(u)[0]-e/2
        g=(exp_interval(l)[1]+exp_interval((1-e)*l)[1])/2
        q=1-exp_interval(u)[0]+e/2
    else:
        e,beta,lam,l,u=map(float,(e,beta,lam,l,u))
        h=exp(-u)-e/2
        g=(exp(-l)+exp(-(1-e)*l))/2
        q=1-exp(-u)+e/2
    if not (0<h<g<1 and 0<q<1):return None
    alpha=(1-e/(1-e))/2
    c=q/(2*(1-q))
    return h,g,alpha,c


@lru_cache(None)
def boxes(bins,beta,lam):
    idx=np.arange(bins)/bins;idu=np.arange(1,bins+1)/bins
    m0=idx[:,None];m1=idu[:,None]
    l0=idx[None,:]/(beta+lam);l1=idu[None,:]/(beta+lam)
    feas=m0+(beta+lam)*l0<=1+1e-14
    m1=np.minimum(m1,1-(beta+lam)*l0)
    l1=np.minimum(l1,(1-m0)/(beta+lam))
    return m0,m1,l0,l1,feas


def propose(e,beta,lam,l,u,B,bins=32):
    par=params(e,beta,lam,l,u,False)
    if par is None:return False
    h,g,alpha,c=par;beta,lam,B=map(float,(beta,lam,B));C=max(1.,.5+c)
    m0,m1,l0,l1,feas=boxes(bins,beta,lam)
    coef=1-alpha-beta/(2*lam);coefs=.5-alpha-beta/(2*lam)
    s0=h-B*m1
    s1=g+B/(2*lam)-B*(1+1/(2*lam))*m0+coefs*B*(l1 if coefs>0 else l0)
    S1=np.minimum(1.,g+B/(2*lam)-B*m0/(2*lam)+coef*B*(l1 if coef>0 else l0))
    V=B*(m1+C*l1)
    w=np.minimum(V/3,(.5+c)*B*l1)
    lhs=np.minimum(s0*(1-s0),s1*(1-s1))-(B*(m1+l1/2))**2
    with np.errstate(divide='ignore',invalid='ignore'):
        rhs=V+np.maximum(0,2*S1-1)*w+2*w*w-(V-w)**2/(2*S1+V-w)
    ok=(s0>0)&(s0<=s1)&(s1<1)&(V<=1)&(lhs>rhs)
    return np.all(ok|~feas|(s1<s0))


def cert(e,beta,lam,l,u,B,depth=12):
    par=params(e,beta,lam,l,u)
    if par is None:return False
    h,g,alpha,c=par;C=max(Q(1),Q(1,2)+c)
    coef=1-alpha-beta/(2*lam);coefs=Q(1,2)-alpha-beta/(2*lam)
    gB=g+B/(2*lam)
    M=beta+lam
    def recurse(m0,m1,l0,l1,d):
        if m0+M*l0>B:return True
        m1=min(m1,B-M*l0)
        l1=min(l1,(B-m0)/M)
        if m1<m0 or l1<l0:return True
        s0=h-m1
        s1=gB-(1+1/(2*lam))*m0+coefs*(l1 if coefs>0 else l0)
        if s1<s0:return True
        S1=min(Q(1),gB-m0/(2*lam)+coef*(l1 if coef>0 else l0))
        V=m1+C*l1;w=min(V/3,(Q(1,2)+c)*l1)
        if 0<s0<=s1<1 and 0<=V<=1 and S1>0:
            lhs=min(s0*(1-s0),s1*(1-s1))-(m1+l1/2)**2
            rhs=V+max(Q(0),2*S1-1)*w+2*w*w-(V-w)**2/(2*S1+V-w)
            if lhs>rhs:return True
        if not d:return False
        if (m1-m0)>=(l1-l0)*M:
            mid=(m0+m1)/2
            if mid==m0==m1:return False
            return recurse(m0,mid,l0,l1,d-1) and recurse(mid,m1,l0,l1,d-1)
        mid=(l0+l1)/2
        if mid==l0==l1:return False
        return recurse(m0,m1,l0,mid,d-1) and recurse(m0,m1,mid,l1,d-1)
    return recurse(Q(0),B,Q(0),B/M,depth)


def upper(e,beta,lam):
    # Complete the square: M+beta(E-4M^2)<=beta E+1/(16 beta).
    E=e/(1-e)
    return (beta+lam)*E+1/(16*beta)


def run(e=Q(1,10),beta=Q(1),lam=Q(1,3),step=Q(1,250),grid=10000,bins=32,start=1,end=None):
    total=Q(0);count=0
    if end is None:end=int(4/step)
    for i in range(start,end):
        l=i*step;u=l+step
        lo,hi=0,grid//2
        while lo+1<hi:
            mid=(lo+hi)//2
            if propose(e,beta,lam,l,u,Q(mid,grid),bins):lo=mid
            else:hi=mid
        # Cost 1% below proposal makes exact adaptive certification cheap.
        lo=lo*99//100
        while lo and not cert(e,beta,lam,l,u,Q(lo,grid)):lo=lo*99//100
        if lo:
            assert cert(e,beta,lam,l,u,Q(lo,grid))
            count+=1;total+=step*Q(lo,grid)
    print('epsilon',e,'beta',beta,'lambda',lam,'range',start,end,'intervals',count,'area',total,float(total),'upper',upper(e,beta,lam),flush=True)
    return total

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--epsilon',type=Q,default=Q(1,10));p.add_argument('--beta',type=Q,default=Q(1));p.add_argument('--lam',type=Q,default=Q(1,3));p.add_argument('--step',type=Q,default=Q(1,250));p.add_argument('--start',type=int,default=1);p.add_argument('--end',type=int,default=None);a=p.parse_args()
    t=run(a.epsilon,a.beta,a.lam,a.step,start=a.start,end=a.end)
    if a.start==1 and a.end is None:
        assert t>upper(a.epsilon,a.beta,a.lam)
        print('PASS: contradiction',flush=True)
