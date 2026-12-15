"""Exact finite checks for critical reciprocal template companion."""
from fractions import Fraction as Q
from itertools import product

L=Q(21,10); V=(1+L)/2; b=Q(2,3); delta=Q(1,100)
# Raise the three strict analytic contraction factors to 300.
common=2**3*(L*V)**3
assert common*Q(2,3)**300*V**200<1
assert common*Q(1,2)**300*L**200<1
assert L**3*Q(2,3)**97<1
assert b**19<delta/4

def valid(k,y=None):
    if y is None: y=k
    m=len(k)
    return all(y[i]+k[j]+(i+j)//m>=y[(i+j)%m]
               for i in range(m) for j in range(m))

def cases(h,d):
    for w in product(*([range(2,4)]*h+[range(1,4)]*(h-1)+[(3,)]+[range(1,3)]*(d-2*h))):
        yield (0,)+w

def check(k,h):
    d=len(k)-1; m=d+1
    assert valid(k)
    X={0}|{i for i in range(1,m) if k[i]==1}
    baseline=0; predicted=0; direct=0; high=0
    for v in product(*([range(3)]*h+[range(2)]*(d-h))):
        y=(0,)+v
        assert all(y[i]<=k[i] for i in range(m)) and valid(k,y)
        Z={i for i in range(m) if y[i]==0}
        W=[i for i in range(h+1,m) if i not in {a+b for a in X for b in Z}]
        predicted+=2**len(W); baseline+=1
        for marks in product((0,1),repeat=len(W)):
            yy=list(y)
            for i,mark in zip(W,marks):
                if mark: assert yy[i]==1 and k[i]>=2; yy[i]=2
            assert valid(k,yy)
    for v in product(*[range(min(2,k[i])+1) for i in range(1,m)]):
        if valid(k,(0,)+v): direct+=1
    assert baseline==3**h*2**(d-h)
    assert direct==predicted
    for v in product(*[range(k[i]+1) for i in range(1,m)]):
        if 3 not in v or not valid(k,(0,)+v): continue
        y=(0,)+v; Z={i for i in range(m) if y[i]==0}
        cyc={(a+b)%m for a in X for b in Z}
        assert all(i not in cyc for i in range(m) if y[i]==3)
        high+=1
    return direct,high

n=lo=hi=0
for h,d in [(1,2),(1,3),(1,4),(1,5),(2,4),(2,5),(2,6),(3,6)]:
    ks=list(cases(h,d))
    assert len(ks)==2**h*3**(h-1)*2**(d-2*h)
    for k in ks:
        assert max(i for i,v in enumerate(k) if v==3)==2*h
        a,b_=check(k,h); n+=1; lo+=a; hi+=b_
print("PASS: exact contractions; templates",n,"restricted ideals",lo,"high ideals",hi)
