"""Exact finite checks of the prime-block counterexample; not a density proof."""
from fractions import Fraction as F
from itertools import product
from math import ceil, floor, prod

def val(n, p):
    k = 0
    while n % p == 0:
        k += 1
        n //= p
    return k

def omega(n, ps):
    return sum(val(n, p) for p in ps)

def distribution(ps, cap):
    d = {0: F(1)}
    for p in ps:
        g = [(k, F(p-1, p**(k+1))) for k in range(cap)] + [(cap, F(1, p**cap))]
        nxt = {}
        for (x,a),(y,b) in product(d.items(),g):
            z=min(cap,x+y)
            nxt[z]=nxt.get(z,F(0))+a*b
        d=nxt
    return d

def main():
    for ps in ((2,), (2,3), (3,5), (2,5)):
        mu=sum((F(1,p-1) for p in ps),F(0))
        var=sum((F(p,(p-1)**2) for p in ps),F(0))
        lo,hi=ceil(3*mu/4),floor(5*mu/4)
        assert 2*lo>hi and var<=2*mu
        cap=hi+1
        mod=prod(p**cap for p in ps)
        d=distribution(ps,cap)
        assert sum(d.values())==1
        empirical={k:0 for k in range(cap+1)}
        for n in range(1,mod+1):
            empirical[min(cap,omega(n,ps))]+=1
        assert all(F(v,mod)==d.get(k,0) for k,v in empirical.items())
        for b,c in product(range(1,61),repeat=2):
            assert omega(b*c,ps)==omega(b,ps)+omega(c,ps)
        bad=sum((v for k,v in d.items() if not lo<=k<=hi),F(0))
        assert bad<=32/mu
        print("block",ps,"mu",mu,"variance",var,"lo,hi",lo,hi,"period",mod,"bad",bad)
    # Independent finite periods: two small, disjoint blocks.
    ps,qs=(2,),(3,)
    m,n=4,9
    f=lambda x: omega(x,ps)==1
    g=lambda x: omega(x,qs)==1
    a=sum(f(x) for x in range(1,m+1))
    b=sum(g(x) for x in range(1,n+1))
    assert sum(f(x) and g(x) for x in range(1,m*n+1))==a*b
    # General periodic prefix error and activation tail counting.
    flags=[False,True,True,False,True]
    for X in range(1,200):
        count=sum(flags[i%len(flags)] for i in range(X))
        assert abs(F(count)-F(sum(flags),len(flags))*X)<=len(flags)
    print("PASS exact geometric/CRT/additivity/periodic-prefix checks")

if __name__=="__main__":
    main()
