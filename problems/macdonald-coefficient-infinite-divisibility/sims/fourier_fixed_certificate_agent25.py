"""Generate rigorous dyadic approximations to normalized Fourier Gram edges.
Usage: python3 cert_fixed.py n w0 w1 ... | ./cert_fixed
The C++ verifier propagates a rigorously bounded absolute error (see manuscript).
"""
from fractions import Fraction as F
from math import factorial
import sys

def arctan_bounds(x, terms=80):
    s=sum(((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(terms)),F(0))
    t=s+(-1)**terms*x**(2*terms+1)/F(2*terms+1)
    return min(s,t),max(s,t)

def pi_bounds():
    a,b=arctan_bounds(F(1,5)); c,d=arctan_bounds(F(1,239))
    lo,hi=16*a-4*d,16*b-4*c
    den=1<<200
    return F(lo.numerator*den//lo.denominator,den), F(-((-hi.numerator*den)//hi.denominator),den)

def trig_bounds(n):
    pl,pu=pi_bounds(); out=[]
    for d in range(n):
        sign=1 if 2*d<=n else -1;k=min(d,n-d)
        a,b=2*pl*k/n,2*pu*k/n;x=(a+b)/2;e=(b-a)/2
        assert 0<=x<4
        vals=[]
        for h in (0,1):
            s=sum(((-1)**j*x**(2*j+h)/factorial(2*j+h) for j in range(64)),F(0))
            t=s+x**(128+h)/factorial(128+h)
            lo,hi=min(s,t)-e,max(s,t)+e
            vals.append((lo,hi) if h==0 or sign==1 else (-hi,-lo))
        out.append(vals)
    return out

def generate(n,w,B=100):
    assert 1<=len(w)<=n and all(v>0 for v in w); W=sum(w); scale=1<<B
    tr=trig_bounds(n)
    print(n,B)
    for d in range(n):
        vals=[]
        for h in (0,1):
            lo=sum(v*tr[(a*d)%n][h][0] for a,v in enumerate(w))/W
            hi=sum(v*tr[(a*d)%n][h][1] for a,v in enumerate(w))/W
            # choose a dyadic rounded down from the lower endpoint. Verify exact
            # error <= 2 ulps before emitting the integer, including d=0.
            q=(lo*scale).__floor__()
            assert F(q,scale)<=lo<=hi<=F(q+2,scale)
            vals.append(q)
        print(*vals)

if __name__=='__main__':
    generate(int(sys.argv[1]),list(map(int,sys.argv[2:])))
