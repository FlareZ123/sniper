from fractions import Fraction as F
from math import comb, factorial, prod, sqrt

def rising(a,n):
    return prod(a+i for i in range(n))

def bb(T,a,n,x):
    return F(comb(n,x)*rising(a,x)*rising(T-a,n-x),rising(T,n))

# Exact single-step mixture and residue averaging bound.
mix=0; dev=0
for m in range(1,21):
    for r in range(1,6):
        for n in range(0,20):
            T=r*m
            actual=[sum((bb(T,r*l,n,x) for l in range(1,m+1)),F(0))/m for x in range(n+1)]
            full=[sum((bb(T,a,n,x) for a in range(1,T+1)),F(0))/T for x in range(n+1)]
            assert sum(actual)==sum(full)==1
            for x in range(n+1):
                f=[bb(T,a,n,x) for a in range(1,T+1)]
                assert all(f[j]*f[j]>=f[j-1]*f[j+1] for j in range(1,T-1))
                assert abs(actual[x]-full[x])<=2*max(f)/m
                if 0<x<n:
                    assert full[x]==F(T-1,T*(n+1))
                elif x==0 and n>0:
                    assert full[x]==F(T-1,T*(n+1))
                elif x==n and n>0:
                    assert full[x]==F(T+n,T*(n+1))
            tv=sum(abs(a-b) for a,b in zip(actual,full))/2
            dev=max(dev,float(tv)*m/sqrt(n+1))
            mix+=1

# Exact first-order likelihood expansion, Pearson mean/variance, and L2 projection.
def comps(n,d):
    if d==1:
        yield (n,);return
    for x in range(n+1):
        for y in comps(n-x,d-1):yield (x,)+y
color=0
for d in range(2,7):
    for s in range(1,12):
        for l in (1,2,3,7,30):
            mu=F(0);v=F(0);mass=F(0);exactmass=F(0);cross=F(0)
            a=F(s,2*(d*l+1))
            for x in comps(s,d):
                mult=factorial(s)//prod(factorial(z) for z in x)
                p=F(mult,d**s)
                L=F(d**s*prod(rising(l,z) for z in x),rising(d*l,s))
                T=F(d*sum(z*z for z in x),s)-s-(d-1)
                mu+=p*T;v+=p*T*T;mass+=p;exactmass+=p*L;cross+=p*(L-1-a*T)*T
            assert mass==exactmass==1 and mu==0 and v==F(2*(d-1)*(s-1),s) and cross==0,(d,s,l,mu,v,cross)
            color+=1

# Visit probability of decreasing uniform residual sizes.
hit=0
for m in range(2,80):
    for k in range(1,m):
        p=[F(0)]*(m+1);p[k]=F(1)
        for M in range(k+1,m+1):p[M]=sum(p[:M],F(0))/M
        assert p[m]==F(1,k+1)
        hit+=1
print('PASS',mix,'exact mixture checks;',color,'exact color moment/projection checks;',hit,'residual visit probabilities; max scaled residue deviation',dev)
