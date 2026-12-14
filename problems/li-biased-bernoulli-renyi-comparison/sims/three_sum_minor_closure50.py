#!/usr/bin/env python3
"""All 3^6 minors of K4 3-sum K4, exact binary ranks and rational basis weights."""
from fractions import Fraction as Q
cols=(4,5,7,8,9,11)
gamma=Q(45,64); eta=Q(5,16)
def rank(mask):
    pivots=[0]*4
    for i,c in enumerate(cols):
        if mask>>i&1:
            v=c
            while v:
                j=v.bit_length()-1
                if pivots[j]:v^=pivots[j]
                else:pivots[j]=v;break
    return sum(bool(t) for t in pivots)
ranks=[rank(x) for x in range(64)]
best=[(Q(0),None)]*7
visited=0
for C in range(64):
    available=63^C
    R=available
    while True:
        k=ranks[C|R]-ranks[C]
        count=0;B=R
        while True:
            if B.bit_count()==k and ranks[C|B]-ranks[C]==k:count+=1
            if B==0:break
            B=(B-1)&R
        value=count*gamma**k*eta**(R.bit_count()-k)
        assert value<=1,(C,R,value)
        m=R.bit_count()
        if value>best[m][0]:best[m]=(value,(C,R,k,count))
        visited+=1
        if R==0:break
        R=(R-1)&available
assert visited==3**6==729
assert best[6][1][3]==12
print("PASS: 729 exact K4-3sum minors; max by size:",best)
