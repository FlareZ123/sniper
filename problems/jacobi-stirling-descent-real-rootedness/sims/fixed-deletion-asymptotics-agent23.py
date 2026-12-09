#!/usr/bin/env python3
"""Exact certificates: four-deletion boundary and limiting sign F4(25)."""
import importlib.util
from pathlib import Path
from fractions import Fraction
from math import factorial
from hashlib import sha256
spec=importlib.util.spec_from_file_location("extreme",Path(__file__).with_name("extreme-interlacing-agent23.py"))
extreme=importlib.util.module_from_spec(spec);spec.loader.exec_module(extreme)
word,add,deriv,heval,count=extreme.word,extreme.add,extreme.deriv,extreme.heval,extreme.count
negative_bezout,pd=extreme.negative_bezout,extreme.pd

def finite():
    for k in range(5,32):
        i=4
        f=word(k,set(range(1,k-i+1)));g=word(k,set(range(i+1,k+1)))
        ok,pos,v=pd(negative_bezout(f,g))
        assert ok==(k<=30),(k,ok,pos)
        print('four deletions',k,'strict' if ok else ('failed minor',pos+1),flush=True)
    h=add([1420*v for v in f],g)
    p,q=-97093,100000
    lag=heval(deriv(h),p,q)**2-heval(h,p,q)*heval(deriv(deriv(h)),p,q)
    assert lag<0 and len(h)==58 and count(h)==55
    digest=sha256(str(lag).encode()).hexdigest()
    assert digest=='cb6e931682c7168d9246971a5cbe09b3e5bb4e6b6d551334a3f32dcadf37642a'
    print('k=31, weight1420:1, negative Laguerre; 55 real roots; SHA256',digest)

def limit():
    c=[1,0,0,0,0];S=Fraction(0);prev=None
    for m in range(1,81):
        c=[(m-1)*c[j]+(c[j-1] if j else 0) for j in range(5)]
        if m>=5:
            t=Fraction(factorial(4)*(-25)**(m-4)*c[4]*m,factorial(m-5)*factorial(m+5))
            if m>=32:assert abs(t)<abs(prev)
            S+=t;prev=t
    assert S < -Fraction(1,400000)
    print('F4(25) <= S80 < -1/400000, S80=',S)
if __name__=='__main__':
    finite();limit()
