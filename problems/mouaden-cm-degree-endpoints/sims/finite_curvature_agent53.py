#!/usr/bin/env python3
"""Exact R_nunu positivity on all finite contact windows.
Uses regularized fractional moments, with no division by small order.
Taylor enclosures of the interpolating polynomials and a separate analytic
interpolation-error bound. All actual decisions use exact rational intervals.
"""
from global_contacts_agent53 import *
DEG=4

def prep():
    cf,cg=cheb_coefficients()
    norms=[]
    for c in (cf,cg):
        ds=c; ar=[]
        for j in range(DEG+3):
            b=sum((v.absolute() for v in ds),I(0));ar.append(b)
            if j<DEG+2:ds=chebder(ds)
        norms.append(ar)
    print('polynomial derivative norms',norms,flush=True)
    poly=[monomial(cf),monomial(cg)]
    return poly,[interpolation_error(0),interpolation_error(1)],norms

@lru_cache(maxsize=50000)
def gq(t):
    # g(t)>0 and q(t) for a point t>=1 via the exponential expansion.
    z=exp_neg(t);g=t*z;inv=Q(1,t);tt=t*t;total=I(0);e=I(1)
    K=64;ar=exponential_coeffs()
    for A,B,C,D in ar[:K]:
        total+=e*(A*tt+B*t+C+D*inv);e*=z
    # |Q_n|<=300n^3 on [1,30]; ratio<1/2.
    assert Q(K+2,K+1)**3*Q(3,8)<Q(1,2)
    q=total.widen(600*(K+1)**3*e)
    return g,q

def g_interval(lo,hi):
    # t>=1: g is decreasing.
    a=gq(hi)[0];b=gq(lo)[0]
    return I(a.l,b.h,True)

def late_q_interval(lo,hi):
    # prior exact shape lemma: q increasing for t>=27/4.
    a=gq(lo)[1];b=gq(hi)[1]
    return I(a.l,b.h,True)

class Regularized:
    def __init__(self,nu,poly,errors,norms):
        self.nu=nu;self.poly=poly;self.errors=errors;self.norms=norms
        K=DEG+2
        mu=[I(1)]+[I(0) for _ in range(K)];b=[I(0) for _ in range(K+1)];mom=[b[:]]
        for m in range(1,N):
            inv=[I(Q(1,nu+m))]
            for k in range(1,K+1):inv.append(-inv[-1]/(nu+m))
            mu=[m*sum((mu[l]*inv[k-l] for l in range(k+1)),I(0)) for k in range(K+1)]
            b=[b[k]-mu[k]/m for k in range(K+1)];mom.append(b[:])
        self.pp=[];self.hh=[]
        for p in poly:
            h=[p]
            for j in range(1,DEG+1):h.append(polyder(h[-1],j))
            self.hh.append(h)
            p_by_k=[]
            for k in range(K+1):
                pk=[p[m]*mom[m][k] for m in range(N)];der=[pk]
                for j in range(1,DEG+1):der.append(polyder(der[-1],j))
                p_by_k.append(der)
            self.pp.append(p_by_k)
        self.cache={};self.hcache={}
    def coef(self,w,t,j,k):
        key=(w,t,j,k)
        if key not in self.cache:self.cache[key]=horner(self.pp[w][k][j],t/T)
        return self.cache[key]
    def hcoef(self,w,t,j):
        key=(w,t,j)
        if key not in self.hcache:self.hcache[key]=horner(self.hh[w][j],t/T)
        return self.hcache[key]
    def hbox(self,w,t,ht):
        rad=self.errors[0]+self.norms[w][DEG+1]*ht**(DEG+1)/factorial(DEG+1)
        for j in range(1,DEG+1):rad+=self.hcoef(w,t,j).absolute()*ht**j
        return self.hcoef(w,t,0).widen(rad)
    def bjet(self,w,t,ht,hnu):
        nulo=self.nu-hnu;assert nulo>=0
        thi=t+ht;norm=self.norms[w]
        at=[ht**j for j in range(DEG+2)];an=[hnu**k for k in range(DEG+2)]
        out=[]
        for q in range(3):
            base=self.coef(w,t,0,q)*factorial(q)
            rad=self.errors[1]*thi*factorial(q)/(1+nulo)**(q+1)
            for j in range(DEG+1):
                for k in range(DEG+1-j):
                    if j+k==0:continue
                    mult=Q(factorial(k+q),factorial(k))
                    rad+=self.coef(w,t,j,k+q).absolute()*mult*at[j]*an[k]
            for j in range(DEG+2):
                k=DEG+1-j
                b=(j*norm[j]+thi*norm[j+1])*Q(factorial(k+q),factorial(j)*factorial(k))/(1+nulo)**(k+q+1)
                rad+=b*at[j]*an[k]
            out.append(base.widen(rad))
        return out
    def pred(self,lo,hi,hnu,method):
        t=(lo+hi)/2;ht=(hi-lo)/2;nu=I(self.nu-hnu,self.nu+hnu)
        p,p1,p2=[-x for x in self.bjet(0,t,ht,hnu)];d,d1,d2=self.bjet(1,t,ht,hnu)
        g=g_interval(lo,hi)
        D=g+nu*d;D1=d+nu*d1;D2=2*d1+nu*d2
        if method=='ratio':
            if not d.pos():return False
            U1=p1*d-p*d1
            U2=p2*d**2-2*p1*d1*d-p*d2*d+2*p*d1**2
            if not U2.pos():return False
            q=late_q_interval(lo,hi)
            W=(q*d-p)*d*(2*D1**2-D*D2)+2*D1*D*U1
            return W.pos()
        assert method=='direct'
        f=self.hbox(0,t,ht)
        K=-f+nu*p;K1=p+nu*p1;K2=2*p1+nu*p2
        num=K2*D**2-K*D2*D-2*K1*D1*D+2*K*D1**2
        return num.pos()

def run(poly,errors,norms,region,method,step=Q(1,16)):
    todo=[];v=Q(0)
    while v<1:
        h=min(1,v+step);todo.append((v,h));v=h
    todo.reverse();n=0;splits=0;cells=0
    while todo:
        l,h=todo.pop();env=Regularized((l+h)/2,poly,errors,norms)
        try:c=cover([region],lambda a,b:env.pred(a,b,(h-l)/2,method),(region,l,h),minwidth=Q(1,10000))
        except Unresolved as exc:
            if h-l<Q(1,10000):raise
            m=(l+h)/2;todo.extend(((m,h),(l,m)));splits+=1
            if splits%10==0:print('split',region,splits,float(l),float(h),str(exc)[:160],flush=True)
            continue
        n+=1;cells+=c
        if n%8==0 or not todo:print('curvature',region,method,'order cells',n,'to',float(h),'time cells',cells,'splits',splits,flush=True)
    print('CERTIFIED CURVATURE',region,method,n,cells,flush=True)

def main():
    poly,errors,norms=prep()
    regions=[((Q(3),Q(33,8)),'direct'),((Q(27,4),Q(8)),'direct'),((Q(8),Q(26)),'ratio')]
    for region,method in regions:run(poly,errors,norms,region,method)
    print('ALL FINITE CONTACT-WINDOW CURVATURE CHECKS PASSED',flush=True)
if __name__=='__main__':main()
