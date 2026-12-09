"""Exact rational certificate: five distinct weights and monotone slopes."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

W = (1, 2, 3, 4, 8)
p = tuple(map(F, ('3/20', '11/20', '9/10', '11/20', '3/5')))
v = tuple(map(F, ('1', '1/100', '1', '1/100', '1/100')))

def series(y):
    z = (y-1)/(y+1)
    assert 0 <= z <= F(1,3)
    lo = 2*sum(z**(2*k+1)/F(2*k+1) for k in range(24))
    return lo, lo+2*z**49/(49*(1-z*z))

def logs(x):
    assert 0 < x <= 1
    e = 0
    while x < 1:
        x *= 2
        e += 1
    a,b = series(x)
    c,d = series(F(2))
    return a-e*d,b-e*c

def mul(x,y):
    a,b,c=x
    d,e,f=y
    return a*d,a*e+b*d,a*f+2*b*e+c*d

q = [[F(0)]*3 for _ in range(sum(W)+1)]
count = Counter()
for bits in product((0,1), repeat=len(W)):
    s=sum(w*b for w,b in zip(W,bits))
    count[s]+=1
    x=(F(1),F(0),F(0))
    for b,P,V in zip(bits,p,v):
        x=mul(x,(P,V,F(0)) if b else (1-P,-V,F(0)))
    q[s]=[a+b for a,b in zip(q[s],x)]
assert set(count)==set(range(19)) and max(count.values())==2
assert tuple(map(sum,zip(*q)))==(1,0,0)
# Independent convolution check of all three derivative columns.
r=[(F(1),F(0),F(0))]
for w,P,V in zip(W,p,v):
    rr=[[F(0)]*3 for _ in range(len(r)+w)]
    for s,x in enumerate(r):
        for j,y in [(s,(1-P,-V,F(0))),(s+w,(P,V,F(0)))]:
            rr[j]=[a+b for a,b in zip(rr[j],mul(x,y))]
    r=rr
assert r==q

def linlog(c,x):
    lo,hi=logs(x)
    return min(c*lo,c*hi),max(c*lo,c*hi)

def curvature(xs):
    lo=hi=F(0)
    for a,b,c in xs:
        L,U=linlog(-c,a)
        lo+=L-b*b/a
        hi+=U-b*b/a
    return lo,hi

lo,hi=curvature(q)
assert F(268,1000)<lo<=hi<F(269,1000)
assert hi-lo<F(1,10**18)
print('H5 curvature:', float(lo), float(hi))
for i,j in [(16,0),(17,1),(18,2)]:
    a,da,dda=q[i]; b,db,ddb=q[j]
    fisher=da*da/a+db*db/b-(da+db)**2/(a+b)
    L,U=linlog(dda,a/(a+b)); l,u=linlog(ddb,b/(a+b))
    low,high=fisher+L+l,fisher+U+u
    assert F(3,4)<low<=high
    print('overlap',i,j,float(low),float(high))
print('PASS: 32 configurations, 19 mass/derivative triples, 3 overlap bounds')
