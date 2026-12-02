#!/usr/bin/env python3
"""Independent finite residual comparisons and growth-witness regression."""
from itertools import product
from math import comb, prod

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def q(g,e):
    lengths=[1+e//g+(i<e%g) for i in range(g)]
    out=[0]*(e+2)
    for lens in product(*(range(v+1) for v in lengths)):
        if sum(x==v for x,v in zip(lens,lengths))<=1:
            out[sum(lens)]+=1
    return out

def polynomial(gs):
    a=[1]
    for g,e in gs:
        a=mul(a,q(g,e))
    return a

def target(p,s):
    d,r=divmod(p,3)
    if s<=d:
        h,j=divmod(p,s)
        return [(h,0)]*(s-j)+[(h+1,0)]*j
    return {
        (1,0):[(3,0)]*(d-1)+[(3,1)],
        (1,1):[(3,0)]*(d-1)+[(2,0)]*2,
        (1,2):[(3,0)]*d+[(2,0)],
        (2,0):[(3,0)]*(d-2)+[(3,1)]*2,
        (2,1):[(3,0)]*(d-1)+[(4,2)],
        (2,2):[(3,0)]*(d-1)+[(2,0),(3,1)]
    }[s-d,r]

def check_residuals():
    rich=[[],[(1,1)],[(2,1)],[(3,1)],[(3,2)],[(4,2)],[(3,1)]*2]
    count=0
    for w in range(3,7):
        for R in rich:
            rem=w-sum(3*(e+1)-g for g,e in R)
            for a in range(rem//2+1):
                b=rem-2*a
                if b<0:
                    continue
                gs=R+[(1,0)]*a+[(2,0)]*b
                while sum(g for g,e in gs)<5:
                    gs+=[(3,0)]
                p=sum(g for g,e in gs);s=sum(e+1 for g,e in gs)
                left,right=polynomial(gs),polynomial(target(p,s))
                assert len(left)==len(right) and all(x<=y for x,y in zip(left,right))
                count+=1
    assert count==28
    print("PASS residual comparisons",count)

def check_growth(limit=100):
    count=0
    for p in range(5,limit+1):
        B=(p+1)//3
        prev=0
        for k in range(1,B+1):
            d,r=divmod(p,k)
            groups=[d]*(k-r)+[d+1]*r
            P=prod(groups)
            assert min(groups)>=2 and P>prev
            prev=P
            for n in range(2*p-k,2*p+k):
                t=2*p-n
                if t>=1:
                    units=[1+(i<t) for i in range(k)]
                else:
                    units=[int(i<k+t) for i in range(k)]
                assert all(0<=u<=g for u,g in zip(units,groups))
                v=p-sum(units)
                assert k+sum(units)+2*v==n
                f2=comb(p,2)+v-sum(comb(u,2) for u in units)
                if t>=1:
                    assert f2==comb(p,2)+p-k-2*t
                    # upper bound at every larger core
                    assert f2>comb(p,2)+p-2*t-(k+1)
                else:
                    assert f2==comb(p,2)+n-p-k
                    assert f2>comb(p,2)+n-p-(k+1)
                count+=1
    print("PASS growth witness/upper-bound cases",count)

if __name__=="__main__":
    check_residuals()
    check_growth()
