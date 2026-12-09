"""Exact arithmetic corroboration of the sharp bipartite DD2 asymptotic constants."""
from fractions import Fraction as F
from itertools import product
from math import comb


def params(M,h):
    # M-fold complete pair-path design on two equal hub parts.
    i = M*h*(h-1)
    j = M*h*h
    wp = M*(h-1) + (M+1)//2
    wq = M*(h-1) + M//2
    b = h*(wp+wq-2)
    d = i+j-2*h
    n = 2*b+2*h+i+2*j
    assert b==d
    return i,j,wp,wq,d,n


def check_family(M,h):
    i,j,wp,wq,d,n=params(M,h)
    assert wp>=2 and wq>=2
    ordinary=[]
    certified=[]
    for x,y in product(range(h+1),repeat=2):
        r=M*(comb(h-x,2)+comb(h-y,2)+h*h-x*y)
        ordinary.append(x+y+r)
        c=wp*x+wq*y+r
        q=x-y
        assert c==i+j+(M*q*q+(M%2)*q)//2
        certified.append(c)
    assert min(ordinary)==2*h
    assert min(certified)==i+j
    assert F(n)-F(7*d,2)==F((10+M)*h,2)


def check_balance():
    # Quadratic directional identity used to force balanced isolated demands.
    for I,J,ip in product(range(1,21),range(21),range(21)):
        if ip>I: continue
        iq=I-ip
        D=ip-iq
        s=-F(D,4*(I+J))
        u,v=F(1,4)+s,F(1,4)-s
        assert 0<=u<=F(1,2) and 0<=v<=F(1,2)
        assert ip*u*u+iq*v*v-J*u*v==F(I-J,16)-F(D*D,16*(I+J))


def check_interpolation(M,hmin,limit):
    # Greedy at most two complete blocks, then gap-one trees of order 11.
    sizes=[(params(M,h)[4],params(M,h)[5]) for h in range(hmin,1000)]
    from bisect import bisect_right
    gaps=[d for d,n in sizes]
    for target in range(1,limit+1):
        d=target;n=0; cnt=0
        for _ in range(2):
            k=bisect_right(gaps,d)-1
            if k>=0:
                di,ni=sizes[k];d-=di;n+=ni;cnt+=1
        n+=11*d
        assert n>=F(7*target,2)
        assert d>=0
        if cnt==2:
            # Residual gap of the second block has fourth-root scale.
            assert d*d<=100*(10+M)**2*(1+int(target**0.5))


def main():
    count=0
    for M in range(1,21):
        for h in range(3,81):
            check_family(M,h);count+=1
    check_balance()
    check_interpolation(10,3,20000)
    check_interpolation(1,3,20000)
    print(f'PASS {count} exact two-part family optima; directional quadratic identity; 40000 gap interpolation cases')

if __name__=='__main__':main()
