from math import comb
from fractions import Fraction as F
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def ceil(x): return -(-x.numerator//x.denominator)
def catalan(k): return comb(2*k,k)//(k+1)
def f(k,t,h): return h*C(k-1,t)-C(k,t+1)+C(k-h,t+1)
def rho(k,t):
    c=C(k-1,t); m=t+1
    return max(F(e%m,e)+F(m*f(k,t,e+1),c*e) for e in range(1,k)) if t==0 else max([F(e%m,e)+F(m*f(k,t,e+1),c*e) for e in range(1,k)]+[F(k%m,k)+F(m*f(k,t,k),c*k)])
def bound(k,t,a=None):
    lam=F(C(k+t,t),k+1);m=t+1
    if a is None:a=lam.numerator//lam.denominator
    b=a-(a-C(k+t,t))%m
    return ceil(F(catalan(k))*(1-F(b)/lam)/((k+1)*rho(k,t)-1))
if __name__=='__main__':
    checks=0
    for k in range(2,81):
        for t in range(1,k):
            c=C(k-1,t);r=rho(k,t);m=t+1
            assert r<=1+F(t*k,k-1)
            for h in range(k+1):
                for s in (0,1):
                    e=h+s-1
                    if e>=0:
                        assert c*(e%m)+m*f(k,t,h)<=c*r*e
                        checks+=1
            if t==1 and k%2:
                assert r==F(k+1,k-1)
                assert bound(k,t)==ceil(F((k-1)*catalan(k),k*k+k+2))
    print("local pair checks",checks)
    for k in (3,5,7,9,10,12,14,20):
        d=max(bound(k,t) for t in range(1,k))
        print(k,catalan(k),d,catalan(k)+d)
    assert [catalan(k)+bound(k,1) for k in (5,7,9)]==[48,474,5285]
