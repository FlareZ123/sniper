"""Exact rational certificate for the sampling bounds of WOWII 384b."""
from fractions import Fraction
from math import comb

def C(a,b):
    return comb(a,b) if 0 <= b <= a else 0

def degree_bounds(m):
    result=[]
    for t in range(2,m+2):
        d=3
        while d*(d-1)//2<t:
            d+=1
        result.append(d)
    return result

def expected(h,s,ds):
    assert len(ds)==h
    den=C(h-1,s-1)
    return s-Fraction(s,h)*sum(
        Fraction(C(h-1-d,s-1-d)+d*C(h-1-d,s-d),den)
        for d in ds)

for m in [38,40,42,*range(44,60)]:
    k=(m+3)//2
    best=max(expected(m,s,degree_bounds(m)) for s in range(k,m+1))
    assert best>k-1, (m,best)
    print("original z",m+2,"positive margin",best-(k-1))

h,s=43,27
bound=expected(h,s,degree_bounds(h))+Fraction((h-s)*(h-s-1),h*(h-1))
assert bound>22
print("z=45, h=43, margin",bound-22)
h,s=44,28
bound=expected(h,s,[3]+degree_bounds(h-1))
assert bound>22
print("z=45, h=44, margin",bound-22)
p=Fraction(3,5)
assert p**3*(p*p-4*p+6)/(1-p)**2==Fraction(2673,500)
assert 60*p-Fraction(2673,500)>30+Fraction(1,2)
print("PASS: large-count and refined finite sampling certificate")
