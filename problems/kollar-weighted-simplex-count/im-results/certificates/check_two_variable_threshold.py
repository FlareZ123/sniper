from fractions import Fraction as F
from random import Random
from math import ceil, floor

def count(t, a, b):
    return sum(ceil((t-b*y)/a) for y in range(ceil(t/b)))

def formula(t):
    m=floor(t);r=t-m
    if r==0:return m*(m+1)//2
    if m==0:return 1
    if r>=F(1,2):return (m+1)*(m+2)//2
    return m*(m+1)//2+ceil(F(m,2)+r*(m+1)/(2*(1-r)))

rng=Random(513)
for i in range(30000):
    t=F(rng.randrange(1,2001),100);d=F(rng.randrange(0,990),1000)
    assert count(t,1-d,1+d)>=formula(t),(t,d)
print("30000 rational exact checks passed")
for m in range(1,51):
    for q in range(1,100):
        t=m+F(q,100);f=formula(t)
        if q<50:
            delta=(m+1-t)/(m+1)
            v=count(t,1-delta,1+delta)
        else:v=count(t,F(1),F(1))
        assert v==f,(t,v,f)
print("4950 attaining rational profiles passed")
