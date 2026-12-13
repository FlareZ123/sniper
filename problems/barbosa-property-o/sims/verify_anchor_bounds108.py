#!/usr/bin/env python3
"""Exact finite recurrence for the anchor-order probability bound."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial

@lru_cache(None)
def best(t,e,s):
    if t==0: return F(1)
    if s==0: return F(0)
    return max(F((j+1)**i,factorial(i))*best(t-i,e-j,s-1)
               for i in range(1,t+1) for j in range(e+1))

def main():
    count=0
    for k in range(4,12):
        vals=[]
        for t in range(2,k+1):
            v=best(t,t-1,k-t+1)/((k-1)**t)
            assert v<=F(2,(k-1)**2), (k,t,v)
            vals.append(v); count+=1
        print(k,'max',max(vals),'bound',F(2,(k-1)**2))
    assert F(125,6)<=22
    for q in range(3,2001):
        d=q*q//18; m=q**3//108
        assert F(2*m,d+1)<F(q,3)
        assert 8*d<=F(4*q*q,9)
    print('PASS:',count,'exact small-k probability comparisons; 1998 sample LLL budget checks')
if __name__=='__main__': main()
