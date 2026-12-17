"""Exact rational certificate for the protected-star quartile-four theorem."""
from fractions import Fraction as F
from itertools import product

p = F(3,20)
u = F(63,200)
v = F(239,1000)
lam = F(23,250)

def f1(c,p):
    return 1-(1-p)**c

def f2(c,p):
    return 1-(1-p)**c-c*p*(1-p)**(c-1)

def bad(c,l,z,p):
    return z**c*(1-p)**l*(1+c*(1-z)/z+l*p/(1-p))

def cost(d,c,r):
    assert d>=3 and d//2+1<=c<=d and (r or c>=d-1)
    t = int((d,c)==(3,2))
    cap = v if r else u
    g = min(cap,f2(c,p) if c==d else f1(c,p)/2)
    return p+(1-p)*bad(c,d-c,v if t else u,p)-g-lam*(r-2*t)

def types(d):
    return [(c,r) for c in range(d//2+1,d+1)
            for r in (0,1) if r or c>=d-1]

def tail_reduce(d,c,r):
    l=d-c
    if l==0:
        a,b=10,0
    elif l==1:
        a,b=9,1
    else:
        a=max(6,10-l);b=10-a
    assert a+b==10 and a<=c and b<=l
    assert (b==0)==(l==0)
    assert a>=6 and (r or b<=1)
    return a,b

def check_probability_formula():
    # Direct finite convolution of Bernoulli trials.
    for c in range(2,12):
        for l in range(10):
            for z in (u,v):
                p0,p1=F(1),F(0)
                for q in [1-z]*c+[p]*l:
                    p0,p1=p0*(1-q),p1*(1-q)+p0*q
                assert bad(c,l,z,p)==p0+p1
    # The exact probability of <=1 success decreases on adding trials.
    for c in range(2,12):
        for l in range(10):
            for z in (u,v):
                assert bad(c+1,l,z,p)<=bad(c,l,z,p)
                assert bad(c,l+1,z,p)<=bad(c,l,z,p)

def main():
    assert 0<v<u<F(1,2) and 0<p<1 and lam>=0
    check_probability_formula()
    w=[max(cost(d,c,r) for c,r in types(d)) for d in range(3,11)]
    assert all(x>=y for x,y in zip(w,w[1:]))
    s=sum(w)
    assert s==F(-5192838654584919669603,204800000000000000000000)
    assert s < -F(1,40)
    assert (1-p)*F(1,34)==F(1,40)
    count=sum(len(types(d)) for d in range(3,11))
    # Illustrate the analytic all-degree reduction with a finite exact replay.
    for d in range(11,81):
        for c,r in types(d):
            a,b=tail_reduce(d,c,r)
            assert cost(d,c,r)<=cost(10,a,r)<=w[-1]
    bp,bu=F(1,5),F(2,5)
    def bip(d):
        return bp+(1-bp)*bu**(d-1)*(d-(d-1)*bu)-min(bu,f2(d,bp))
    bs=sum(bip(d) for d in range(3,11))
    assert bs < -F(1,3)
    print("PASS:",count,"dual types; exact signed sum",s)
    print("C4-free bipartite signed sum",bs)
    print("All-order proof tail reduction; exact finite replay through d=80")

if __name__=="__main__":
    main()
