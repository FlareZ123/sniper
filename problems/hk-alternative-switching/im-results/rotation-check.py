from fractions import Fraction as Q
from math import gcd

anchors = [(0,0,0),(110,-6,-6),(-6,110,-6),(-6,-6,110)]
radii = [1,1,1,1,145]
def dist1(x,y):
    return sum(abs(t-u) for t,u in zip(x,y))
for h,expected in [(12,22),(22,24),(24,12)]:
    xx = anchors + [(h,)*3]
    assert all(dist1(xx[i],xx[j]) != radii[i] for i in range(5) for j in range(5))
    sets = [[j for j in range(5) if dist1(xx[i],xx[j]) < radii[i]] for i in range(5)]
    yy = [tuple(sum(Q(xx[j][k]) for j in s)/len(s) for k in range(3)) for s in sets]
    assert yy == anchors + [(expected,)*3]
    print(h, sets[4], yy[4])

def rank_cycle(q,a):
    j=0; slope=Q(1); intercept=Q(0)
    for _ in range(q):
        if j<a: slope/=5; intercept=(intercept+4)/5
        else: slope/=2; intercept/=2
        j=(j+q-a)%q
    x=[None]*q; j=0; v=intercept/(1-slope)
    for _ in range(q):
        assert x[j] is None
        x[j]=v
        v=(v+4)/5 if j<a else v/2
        j=(j+q-a)%q
    assert j==0 and v==x[0] and all(x[i]<x[i+1] for i in range(q-1))

count=0
for q in range(2,61):
    for a in range(1,q):
        if gcd(q,a)==1:
            rank_cycle(q,a); count+=1
assert count==1101
print("exact rational rank cycles checked:",count)
