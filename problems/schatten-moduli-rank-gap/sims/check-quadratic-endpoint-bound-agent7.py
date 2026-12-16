"""Diagnostic evaluation of the new dimension-free Schatten bound."""
from math import acosh, cosh, exp, log, sqrt

def direct(p, m):
    assert 1 <= p <= sqrt(2)
    q = p/(2-p)
    return log(cosh(q*(p-1)*acosh(sqrt(m))))/q

def improved(p, m, p0):
    L=log((1+sqrt(m))/2)
    if p <= p0:
        return exp(direct(p,m))
    lam=(1/p-.5)/(1/p0-.5)
    return exp(lam*direct(p0,m)+(1-lam)*L/2)

if __name__=="__main__":
    for m in (2,3,4,10,100,1000):
        A=acosh(sqrt(m))
        L=log((1+sqrt(m))/2)
        p0=1+min(.2,L/(A*A))
        print(m, "quadratic coefficient",A*A/2,
              "p0",p0,"upper at 1.5",improved(1.5,m,p0),
              "old",exp(L/3))
        for p in (1.01,1.05,1.1,1.2,1.3,1.5,1.8,1.99):
            assert improved(p,m,p0) < exp(L*(1-1/p))
    ans=improved(1.5,2,8/7)
    print("m=2, p=3/2, p0=8/7:",ans)
    assert ans < 1.058615
