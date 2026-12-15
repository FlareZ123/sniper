"""Exact scalar and finite-grid diagnostics for Agent47 logarithmic tilted transfer.
The continuous probability and all-order Fourier proof is in the manuscript.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb, prod

Q=(F(1,16),F(1,4),F(1,2),F(1),F(2),F(4),F(16))

def child(state,u): return tuple(sorted(state+(u,u))[1:])
def luck(state,u): return not state or u<state[0]
def count(seq):
    s=(); k=0
    for u in seq:
        k+=luck(s,u); s=child(s,u)
    return k
@lru_cache(None)
def zgrid(s,h,q,g):
    if not h: return F(1)
    return sum(q**luck(s,u)*zgrid(child(s,u),h-1,q,g) for u in range(1,g+1))/g

def monotone_grid():
    checks=0; states={()}
    for m in range(5):
        for s in states:
            for q in (F(1),F(5,4),F(2),F(8)):
                for h in range(1,5):
                    ws=[q**luck(s,u)*zgrid(child(s,u),h-1,q,5) for u in range(1,6)]
                    for i in range(5):
                        for j in range(i+1,5):
                            assert ws[i]<=q*ws[j]
                            checks+=1
        states={child(s,u) for s in states for u in range(1,6)}
    reset=0
    for w in product(range(1,5),repeat=6):
        k=count(w)
        for m in range(7):
            assert k<=count(w[:m])+count(w[m:]); reset+=1
    return checks,reset

def W(r,q):
    return q*prod(((r-2*j)*q+j)/F(r-j) for j in range(1,(r-1)//2+1))
def log_bounds(x,terms=300):
    z=(x-1)/(x+1); z2=z*z; cur=z; ans=F(0)
    for k in range(terms):
        ans+=2*cur/(2*k+1);cur*=z2
    err=2*abs(cur)/((2*terms+1)*(1-z2))
    return (ans,ans+err) if z>=0 else (ans-err,ans)
def minmax(xs): return min(xs),max(xs)
def mean_var_bounds(q):
    if q==F(1,2): return (F(1,4),)*2,(F(1,12),)*2
    d=2*q-1; L=log_bounds(2*q)
    return minmax([q*(d-x)/d**2 for x in L]),minmax([q*((2*q+1)*x-2*d)/d**3 for x in L])
def rpower(q):
    a,b=q.numerator,q.denominator; d=2*a-b
    return abs(d),(2*q)**(a if d>0 else -a)/F(2)**abs(d)
def cycle_checks():
    pc=vc=zc=0
    for q in Q:
        mu,var=mean_var_bounds(q)
        assert 0<mu[0]<=mu[1]<F(1,2) and 0<var[0]<=var[1]<=F(1,8)
        for r in range(1,129):
            ps=[(r-2*j)*q/((r-2*j)*q+j) for j in range(1,(r-1)//2+1)]
            mr=1+sum(ps);vr=sum(p*(1-p) for p in ps)
            assert 0<=mr-r*mu[1] and mr-r*mu[0]<=1,(q,r,'mean')
            assert -1<=vr-r*var[1] and vr-r*var[0]<=1,(q,r,'var');vc+=1
            if q!=F(1,2):
                d,lp=rpower(q); w=W(r,q)**d; l=lp**r
                assert min(l,q**d*l)<=w<=max(l,q**d*l),(q,r,'Riemann');pc+=1
        if q!=F(1,2):
            d,lp=rpower(q); zs=[F(1)]; cyc=F(1)
            for n in range(1,65):
                zs.append(sum(W(r,q)*zs[n-r] for r in range(1,n+1))/n)
                cyc*=1+(q-1)/n; lo=lp**n; hi=lo*cyc**d
                assert min(lo,hi)<=zs[n]**d<=max(lo,hi);zc+=1
    return pc,vc,zc

def tilt_density_checks():
    checks=0
    for q in Q:
        if q==F(1,2):continue
        a,b=q.numerator,q.denominator; d=abs(2*a-b); sg=1 if 2*a>b else -1
        def expF(x):
            R=q-(2*q-1)*x
            return (R/q)**(-(a-b)*sg)
        for m in range(21):
            M=F(m,40)
            for j in range(41):
                u=F(j,40)
                w=expF(u) if u<M else expF(min(u,F(1,2)))**2/expF(M)/q**d
                assert min(q,1/q)**d<=w<=max(q,1/q)**d,(q,M,u,w)
                checks+=1
    return checks

def hazard_checks():
    checks=0
    for weights in product((1,2,3),repeat=4):
        C=(max(weights)+min(weights)-1)//min(weights)
        ps=[F(4*w,sum(weights)) for w in weights]
        for mask in range(8):
            for z in (2,3,4):
                t=C*(z-1); g=F(1); E=F(0)
                for i,p in enumerate(ps):
                    l,r=F(i,4),F(i+1,4)
                    if mask>>i&1:
                        E+=z*p*g*((1-l)**(t+1)-(1-r)**(t+1))/((t+1)*(1-l)**t)
                        g*=((1-r)/(1-l))**t
                    else:E+=p*g*(r-l)
                assert E<=1,(weights,mask,z,E);checks+=1
    return checks

def binomial_checks():
    modes=ratios=0
    for F0 in range(1,65):
        for j in range(F0+1):
            p=F(j,F0); mass=comb(F0,j)*p**j*(1-p)**(F0-j)
            assert mass>=F(1,F0+1);modes+=1
            for p in (F(1,16),F(1,4),F(1,2),F(3,4),F(15,16)):
                r=p*(F0-j)/((1-p)*(j+1))
                assert r-1==(p*F0-j-(1-p))/((1-p)*(j+1))
                if abs(j-p*F0)<=p*F0/2:
                    assert abs(r-1)<=2*(abs(j-p*F0)+1)/(p*(1-p)*F0)
                ratios+=1
    return modes,ratios

if __name__=='__main__':
    print('positive conditional weight and reset checks:',monotone_grid())
    print('exact cycle pressure, mean/variance, normalizer checks:',cycle_checks())
    print('exact eigen-tilt density bounds:',tilt_density_checks())
    print('exact piecewise-constant hazard comparison:',hazard_checks())
    print('binomial mode lower bound and ratio gates:',binomial_checks())
    print('PASS: tilted pressure scalar and finite-grid diagnostics')
