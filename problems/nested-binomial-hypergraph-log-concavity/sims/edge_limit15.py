#!/usr/bin/env python3
"""Exact rational diagnostics; analytic proof is separate."""
from fractions import Fraction as Q
from math import comb, factorial

def sign(x):
    return (x > 0) - (x < 0)

def g_limit_interval(d, x, N=50):
    s=sum((Q((-x)**n,factorial(n)**d) for n in range(1,N+1)),Q(0))
    rho=Q(x,(N+2)**d)
    assert rho<1
    tail=Q(x**(N+1),factorial(N+1)**d)/(1-rho)
    return s-tail,s+tail

def shifted_interval(t,d,x,N=50):
    z=Q(-x,t**d)
    assert abs(z)<1
    s=sum((factorial(d)*comb(comb(t+n,t),d)*z**n for n in range(1,N+1)),Q(0))
    rho=x*(Q(1,N+2)+Q(1,t))**d
    assert rho<1
    tail=comb(t+N+1,t)**d*abs(z)**(N+1)/(1-rho)
    return s-tail,s+tail

def interval_sign(v):
    a,b=v
    assert a<=b and (a>0 or b<0)
    return sign(a)

def trim(p):
    while p and not p[-1]: p.pop()
    return p

def rem(a,b):
    a=list(map(Q,a)); b=list(map(Q,b))
    while len(a)>=len(b) and a:
        q=a[-1]/b[-1]; k=len(a)-len(b)
        for i,v in enumerate(b): a[k+i]-=q*v
        trim(a)
    return a

def neg_root_count(p):
    p=trim(list(map(Q,p))); assert p[0]
    chain=[p,[i*p[i] for i in range(1,len(p))]]
    while chain[-1]:
        r=rem(chain[-2],chain[-1])
        if not r: break
        scale=abs(r[-1]); chain.append([-v/scale for v in r])
    assert len(chain[-1])==1
    def var(v):
        v=[x for x in v if x]
        return sum(a!=b for a,b in zip(v,v[1:]))
    return var([sign(v[-1])*(-1)**(len(v)-1) for v in chain])-var([sign(v[0]) for v in chain])

def jensen(d,m):
    return [comb(m,n)*factorial(n)*(factorial(m+1)//factorial(n+1))**d for n in range(m+1)]

def main():
    assert sum((Q((-4)**n,factorial(n)**3) for n in range(5)),Q(0))==Q(-23,18)
    nodes=[4,25,75,160]; expected=[-1,1,-1,1]
    assert [interval_sign(g_limit_interval(3,x)) for x in nodes]==expected
    for t in (100,200,400):
        got=[interval_sign(shifted_interval(t,3,x)) for x in nodes]
        print('t',t,'signs',got)
        assert got==expected
    count=0
    for d in range(3,8):
        for m in range(2,13):
            assert neg_root_count(jensen(d,m))==m,(d,m)
            count+=1
    assert neg_root_count(jensen(2,5))==3
    print('PASS:',count,'exact Jensen root counts; d=2 degree-five obstruction; 12 exact finite-t sign intervals')
if __name__=='__main__': main()
