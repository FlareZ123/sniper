#!/usr/bin/env python3
"""Exact orbit and rate checks; high-precision KKT diagnostics (not proof)."""
from fractions import Fraction as F
from itertools import product
import mpmath as mp


def mat(P,Q,h,R):
    d=h*P/(P-1); a=h+d*R
    if Q==1:return [[0,d],[d,a]]
    e=h*Q/(Q-1)
    return [[0,0,d],[0,e,h],[d,h,a]]


def mul(M,v):return [sum(a*b for a,b in zip(row,v)) for row in M]


def rate(P,Q,h,R):
    T=P*Q; d=h*P/(P-1)
    u=F(Q-1,Q*(P-1)); z=max(F(0),F(1,T)-R)
    f=1/(1+u+z)
    y=[z*f,u*f,f] if Q>1 else [z*f,f]
    return d*f,y


def check_orbits():
    checks=0
    for p,a,b in [(2,1,0),(2,2,0),(2,3,0),(2,1,1),(2,2,1),(2,1,3),
                  (3,1,0),(3,2,0),(3,1,1),(3,1,2),(5,1,0),(5,1,1)]:
        P,Q=p**a,p**b; mod=p*p
        vec=list(product(*([range(mod)]*a+[range(p)]*b)))
        def cls(g):
            if any(x%p for x in g[:a]):return 2
            if any(g[a:]):return 1
            return 0
        orbits=[[g for g in vec if any(g) and cls(g)==i] for i in range(3)]
        assert [len(o) for o in orbits]==[P-1,P*(Q-1),P*(P-1)*Q]
        # Arbitrary test phase profiles, one indicator for each nonzero phase.
        for k in range(1,mod):
            ell=[F(j==k) for j in range(mod)]
            h=sum(ell[j*p] for j in range(p))/p; U2=sum(ell)/mod
            d=h*P/(P-1); A=(U2-h/P)*P/(P-1)
            if Q==1:M=[[0,d],[d,A]]; active=[0,2]
            else:M=[[0,0,d],[0,h*Q/(Q-1),h],[d,h,A]];active=[0,1,2]
            for i,ii in enumerate(active):
                for t in orbits[ii]:
                    for j,jj in enumerate(active):
                        s=sum(ell[(sum(x*y for x,y in zip(t[:a],g[:a]))+p*sum(x*y for x,y in zip(t[a:],g[a:])))%mod] for g in orbits[jj])/len(orbits[jj])
                        assert s==M[i][j],(p,a,b,k,t,j,s,M[i][j])
                        checks+=1
    print('literal phase orbit averages',checks,'PASS')


def check_rate():
    checks=0
    for p in (2,3,5,7,11,13):
        for a,b in product(range(1,5),range(5)):
            P,Q=p**a,p**b;T=P*Q
            for R in [F(i,3*T) for i in range(1,10)]+[F(1,2*p),F(1,p*p)]:
                M=mat(P,Q,F(7,3),R); v,y=rate(P,Q,F(7,3),R)
                vals=mul(M,y);assert sum(y)==1 and min(y)>=0 and min(vals)==v
                if R<=F(1,T):assert all(k==v for k in vals)
                else:
                    dual=[F(P-1,T-1),F(P*(Q-1),T-1),F(0)] if Q>1 else [F(1),F(0)]
                    assert sum(dual)==1 and max(mul(M,dual))==v
                    assert vals[-1]==v*(1+R-F(1,T))
                checks+=1
    print('rational primal-dual rate cases',checks,'PASS')


def phi(x):return x*(1-4*x*x)/12

def centered(x):return x-(x+F(1,2)).__floor__()

def check_kernels():
    checks=0
    for p in range(3,24,2):
        assert F(1,2*p*p)-F(1,p**4)>F(1,p**3)
        for k in range(12*p*p+1):
            x=F(k,24*p*p);r=centered(p*x);v=centered(p*p*x)
            H=phi(x)-(F(1,p)+F(1,p**3))*phi(r)+phi(v)/p**4
            assert H>=0,(p,x,H)
            checks+=1
    print('exact central kernel diagnostics',checks,'PASS')


def real_counts(P,Q,h,R,n):
    d=h*P/(P-1);a=h+d*R;T=P*Q
    if Q==1:
        beta=d-a
        f=n if beta<=0 else min(n,(d*n+mp.log(d/(P*beta)))/(d+beta))
        return [n-f,f]
    e=h*Q/(Q-1);delta=d-h;eps=e-h
    if mp.exp(d*R*n)*(1-mp.exp(-delta*n))<=T*R:return [mp.mpf(0),mp.mpf(0),n]
    if R<mp.mpf(1)/T:
        nstar=(eps+d*R)*(-mp.log1p(-T*R))/(d*e*(mp.mpf(1)/T-R))
        if n>=nstar:
            fstar=eps*nstar/(eps+d*R)
            u=mp.mpf(Q-1)/(Q*(P-1));z=mp.mpf(1)/T-R;f=1/(1+u+z)
            return [(n-nstar)*z*f,nstar-fstar+(n-nstar)*u*f,fstar+(n-nstar)*f]
    # Strictly increasing normalized face derivative.
    lo,hi=mp.mpf(0),n
    for _ in range(220):
        f=(lo+hi)/2
        rd=mp.exp(h*n-d*(1-R)*f)/T
        re=(delta/e)*mp.exp(-eps*n+(eps+d*R)*f)
        if eps*re>d*(rd+R):hi=f
        else:lo=f
    f=(lo+hi)/2
    return [mp.mpf(0),n-f,f]


def check_real():
    mp.mp.dps=65; checks=0
    for P,Q in [(2,1),(4,1),(8,1),(2,2),(4,2),(2,8),(9,3),(3,9),(25,5)]:
        T=P*Q;h=mp.mpf(7)/3
        for R in [mp.mpf(k)/(4*T) for k in (1,2,3,4,5,7,12)]:
            M=mat(P,Q,h,R);N=[P-1,P*(P-1)] if Q==1 else [P-1,P*(Q-1),P*(P-1)*Q]
            for n in [mp.mpf(k)/10 for k in (1,5,10,20,50,100,200,500,1000,2000)]:
                x=real_counts(P,Q,h,R,n)
                assert min(x)>=0 and abs(sum(x)-n)<mp.mpf('1e-50')
                v=[mp.mpf(w)*mp.exp(-z) for w,z in zip(N,mul(M,x))]
                grad=mul(M,v);g=max(grad)
                for i,u in enumerate(x):
                    if u>mp.mpf('1e-40'):assert abs(grad[i]/g-1)<mp.mpf('1e-40'),(P,Q,R,n,x,grad)
                checks+=1
    print('65-digit KKT diagnostics',checks,'PASS')


if __name__=='__main__':
    check_orbits();check_rate();check_kernels();check_real()
