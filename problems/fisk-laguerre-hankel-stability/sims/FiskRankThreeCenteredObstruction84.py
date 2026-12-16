"""Exact rank-three obstruction at c=297861087/10^9, all N>=N0.
Centered Laguerre gauge gives a positive coefficient recurrence in h^2.
The approximate center was proposed numerically; all accepted bounds are rational.
"""
from fractions import Fraction as F
from math import factorial
from functools import reduce
from sympy.polys.rings import ring
from sympy import QQ

C=F(297861087,10**9); M=20; R=F(21,10)
CENTER=(F(206748,10**15),F(2028094048233258,10**15))
RHO=F(1,10**10)

def coeffs(s):
    a=[F(1),1/C]
    for k in range(1,M+1):
        a.append((a[k]+s*a[k-1]/4)/((k+1)*(k+C)))
    return a

def weighted(a,k,d):
    return a[k]*F(factorial(k),factorial(k-d))*R**(k-d)

def tail(a,s,d):
    # For A_k=a_k*(k)_d*R^(k-d), k>=M+1:
    # A_(k+1)<=alpha*A_k+beta*A_(k-1), with alpha,beta below.
    alpha=R/((M+2-d)*(M+1+C))
    beta=s*R*R/(4*(M+2-d)*(M+1-d))
    assert alpha+beta<1
    return (weighted(a,M+1,d)+beta*weighted(a,M,d))/(1-alpha-beta)

def derivative(p,d=1):
    for _ in range(d):p=[i*p[i] for i in range(1,len(p))] or [F(0)]
    return p

def normpoly(p):return sum(abs(x)*R**i for i,x in enumerate(p))
def gaussian(p):
    a=b=F(0);x,y=CENTER
    for v in reversed(p):a,b=a*x-b*y+v,a*y+b*x
    return a,b

def l1(z):return abs(z[0])+abs(z[1])

def main():
    assert CENTER[0]>RHO and l1(CENTER)+RHO<R
    base=coeffs(F(0));ring0,z=ring('z',QQ)
    g=sum((QQ(base[k])*z**k for k in range(M+1)),ring0.zero)
    gp=g.diff(z);gpp=gp.diff(z);gppp=gpp.diff(z)
    p=2*gpp*g*g+z*gppp*g*g-2*gp*gp*g-3*z*gp*gpp*g+2*z*gp*gp*gp
    v=[F(str(p.get((i,),QQ.zero))) for i in range(3*M+1)]
    slope=gaussian(derivative(v));lower=RHO*max(abs(slope[0]),abs(slope[1]))
    fixed=l1(gaussian(v))+RHO**2*normpoly(derivative(v,2))/2
    terms=[(2,(2,0,0)),(R,(3,0,0)),(2,(1,1,0)),(3*R,(1,2,0)),(2*R,(1,1,1))]
    # Each success below proves the entire N>=N0 range, not a degree sample.
    for N0 in [100000,1000000,10000000,100000000]:
        s=F(1,N0*N0);a=coeffs(s);E=[];B=[]
        for d in range(4):
            e=tail(a,s,d)
            E.append(e+sum(weighted(a,k,d)-weighted(base,k,d) for k in range(d,M+1)))
            B.append(e+sum(weighted(a,k,d) for k in range(d,M+1)))
        lip=sum(t*sum(E[d]*reduce(lambda x,e:x*B[e],(v for j,v in enumerate(ds) if j!=i),F(1))
                  for i,d in enumerate(ds)) for t,ds in terms)
        err=fixed+lip
        print('N0',N0,'diagnostic error',float(err),'lower',float(lower),'fixed',float(fixed),flush=True)
        if err<lower:
            assert err<F(2,10**9) and lower>F(21,10**10)
            print('PASS every N>=',N0,'and the limit; Re w >',CENTER[0]-RHO,flush=True)
            return
    raise RuntimeError('No certified obstruction')
if __name__=='__main__':main()
