#!/usr/bin/env python3
"""Exact checks for A44's genuine-mean telescoping and reflected martingale.
The asymptotic Brownian and geometric limits are proved analytically, not tested here.
"""
from fractions import Fraction as F
from math import log


def gamma(t,d):
    return F(2*t+3,t+d)


def path_checks(N=10):
    total=0
    for d in range(1,N+2):
        def visit(t,x,partial,lowest):
            nonlocal total
            y=F(x,2*t+1)
            assert y==partial-lowest
            if t==N:
                return
            p=F(t+1-d+x,2*t+1)
            a=F(2*d-1,(2*t+1)*(2*t+3))
            v=F(1,(2*t+3)**2)
            assert a>=d*v
            assert 4*p*(1-p)*v<=v
            for b,prob in ((0,1-p),(1,p)):
                if not prob:
                    continue
                inc=2*(b-p)/F(2*t+3)-a
                xp=max(x+2*b-1,0)
                yp=F(xp,2*t+3)
                assert yp==max(y+inc,0)
                total+=1
                visit(t+1,xp,partial+inc,min(lowest,partial+inc))
        visit(d-1,0,F(0),F(0))
    return total


def expectation_checks(N=24):
    y={}
    p0={}
    for d in range(1,N+2):
        probs=[F(1)]
        for t in range(d-1,N+1):
            assert sum(probs)==1
            y[t,d]=sum(F(x,2*t+1)*p for x,p in enumerate(probs))
            p0[t,d]=probs[0]
            if t==N:
                break
            new=[F(0)]*(len(probs)+1)
            for x,mass in enumerate(probs):
                up=F(t+1-d+x,2*t+1)
                assert 0<=up<=1
                new[x+1]+=mass*up
                new[max(0,x-1)]+=mass*(1-up)
            probs=new
    direct=F(0)
    det=F(0)
    correction=F(0)
    identities=0
    for t in range(N):
        A=sum(F(2*d-1,(2*t+1)*(t+d)) for d in range(1,t+2))
        assert A==1+F(1,2*t+1)-sum(F(1,k) for k in range(t+1,2*t+2))
        direct+=sum(p0[t,d]/(2*t+1) for d in range(1,t+2))
        det+=A
        for d in range(1,t+2):
            assert p0[t,d]/(2*t+1)==F(2*d-1,(2*t+1)*(t+d))+gamma(t,d)*(y[t+1,d]-y[t,d])
            identities+=1
        if t:
            for d in range(1,t+1):
                dg=gamma(t,d)-gamma(t-1,d)
                assert dg==F(2*d-3,(t+d)*(t+d-1))
                correction+=dg*y[t,d]
        n=t+1
        terminal=sum(gamma(n-1,d)*y[n,d] for d in range(1,n+1))
        assert direct==det+terminal-correction
    return identities,direct


if __name__=='__main__':
    npaths=path_checks()
    nident,mean=expectation_checks()
    print(f'PASS: {npaths} exact path transitions; {nident} exact expected-drift identities; 24 exact mean sums')
    mu=1-log(2)
    print(f'E L_24={float(mean):.12f}; finite diagnostic (E L_24-mu*24)/log(24)={(float(mean)-24*mu)/log(24):.8f}')
