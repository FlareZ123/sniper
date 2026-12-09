#!/usr/bin/env python3
"""Exact rational-power enclosure of the full output-profile triangle.
Proves sum s^(443/100) < (sum s^(271/100))^(24/7)/2
for 0<=s_i<=1, sum s_i=2. No floating-point arithmetic.
"""
from functools import lru_cache
from fractions import Fraction as Q

BITS=12
N=1<<BITS
B=1<<30
assert 2**2709>3**1709 and 2**271<3**171
assert Q(443,100)<2+Q(24,7)*(Q(2709,1000)-2)

@lru_cache(None)
def power_floor(k,num,den):
    """floor(B*(k/N)**(num/den)), exact integer arithmetic."""
    assert 0<=k<=N
    if k==0:return 0
    if k==N:return B
    rhs=(B**den*k**num)//N**num
    lo,hi=0,B+1
    while hi-lo>1:
        m=(lo+hi)//2
        if m**den<=rhs:lo=m
        else:hi=m
    return lo

@lru_cache(None)
def low(k):return power_floor(k,271,100)
@lru_cache(None)
def upp(k):return min(B,power_floor(k,443,100)+1)

def check():
    # x_i=1-s_i, x3=1-x1-x2. For each closed square clip to x1+x2<=1.
    todo=[(0,0,N)]; visited=accepted=outside=split=depth=0
    min_slack=None
    while todo:
        i,j,w=todo.pop();visited+=1
        if i+j>N:
            outside+=1;continue
        depth=max(depth,BITS-(w.bit_length()-1))
        L=low(N-i-w)+low(N-j-w)+low(i+j)
        U=upp(N-i)+upp(N-j)+upp(min(N,i+j+2*w))
        # 2*(U/B)<(L/B)^(24/7), raised to the seventh power.
        left=128*U**7*B**17; right=L**24
        if left<right:
            accepted+=1
            gap=(right-left)*10**9//right
            min_slack=gap if min_slack is None else min(min_slack,gap)
            continue
        if w==1:
            raise AssertionError(('uncovered cell',i,j,w,left,right))
        h=w//2;split+=1
        todo.extend((i+di,j+dj,h) for di in (0,h) for dj in (0,h))
    assert visited==1+4*split and visited==accepted+outside+split
    print('PASS',dict(visited=visited,accepted=accepted,outside=outside,split=split,maxdepth=depth,min_relative_integer_slack_ppb=min_slack))

if __name__=='__main__':check()
