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

# z=43: if the representative of the second smallest high count has
# degree >=4, the original uniform bound already suffices.
for h in (41,42):
    ds=degree_bounds(41)+([3] if h==42 else [])
    ds.remove(3)
    ds.append(4)
    bound=expected(h,26,ds)
    if h==41:
        bound+=Fraction((h-26)*(h-27),h*(h-1))
    assert bound>21, (h,bound)
    print("z=43, non-K4 case, h",h,"margin",bound-21)

def stratified_loss(n,r,d,threshold):
    return Fraction(r,n)*max(
        sum(Fraction(C(q,a)*C(4-q,2-a),6)*
            Fraction(C(d-q,b)*C(n-1-d+q,r-1-b),C(n-1,r-1))
            for a in range(q+1) for b in range(d-q+1)
            if a+b>=threshold)
        for q in range(min(4,d)+1) if d-q<=n-1)

for h,s in [(41,25),(42,26)]:
    n,r=h-4,s-2
    ds=sorted(degree_bounds(41)+([3] if h==42 else []))
    ds.remove(3)
    ds=ds[:-3]
    bound=s-sum(stratified_loss(n,r,d,d-1) for d in ds)
    if h==41:
        p0=Fraction((n-r)*(n-r-1),n*(n-1))
        assert p0<=min(Fraction(n-r,2*n),Fraction(1,6))
        gains=[stratified_loss(n,r,d,d-1)-stratified_loss(n,r,d-1,d-1)
               for d in range(3,11)]
        extra=min(Fraction(1,6),min(Fraction(n-r,n),Fraction(1,2)),
                  p0+min(gains))
        bound+=extra
    assert bound>21,(h,bound)
    print("z=43, K4 case, h",h,"margin",bound-21)
print("PASS: z=43 resolved by K4-stratified sampling")
