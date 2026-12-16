#!/usr/bin/env python3
"""All small-order one-pair scalar lift rows when 4 divides M."""
from math import isqrt
def F(m):
    return 1+(m+1)**2//4
def Q(c,h):
    l,r=divmod(c,h)
    return 1+(h-r)*(F(l)-1)+r*(F(l+1)-1)
rows=[]
checks=0
for M in range(4,100,4):
    for m in range(2,2*isqrt(M)+3):
        if F(m)<=M//2+1 or F(m-1)>=M:
            continue
        for h in range(2,M,2):
            if M%h:
                continue
            q=M//h
            for a in range(min(m,h-2)+1):
                if F(a)>=h or q*F(a)>=F(m):
                    continue
                checks+=1
                z=Q(max(0,m-a-2),h)
                B=max(F(a),h//2)
                if z>=q or B*q+(h-B)*z>=F(m):
                    continue
                rows.append((M,m,h,a))
assert checks==2470 and len(rows)==42
assert {(h,a) for M,m,h,a in rows}=={(2,0),(4,2)}
assert min(m for M,m,h,a in rows if (h,a)==(4,2))==11
print(checks,"rows;",len(rows),"survivors; min m at h=4,a=2 is 11; PASS")
