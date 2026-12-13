#!/usr/bin/env python3
"""Exact low-band scalar remainder, after the analytic torsion-extension bound.
The finite scan includes ALL odd multiples of p in the certified intervals,
even those not arising as orders of a mixed group of least prime p.
"""
from mixed_rank_high41 import C, values

PRIMES = (7,11,13,17,19,23,29,31,37,41,43,47)

def safe(p,s,g):
    t=s//2;u=s-1-t
    return (C(g-1,u)>4*p*g*s and
            C(2*g-3,s-1)>8*g*g*s*(s+1)**2 and
            C(g-2,t)>4*g*(s+1)**2)

def cutoff(p,s):
    start=p*(p+2);lo=start//p
    if safe(p,s,start):return start,start
    hi=lo
    while not safe(p,s,p*hi):hi=2*hi+1
    while hi-lo>2:
        mid=((lo+hi)//2)|1
        if safe(p,s,p*mid):hi=mid
        else:lo=mid
    assert safe(p,s,p*hi)
    return start,p*hi

def main():
    count=0;intervals=[]
    for p in PRIMES:
        for s in range(5,p):
            L,H=cutoff(p,s)
            if H>L:intervals.append((p,s,L,H))
            for g in range(L,H,2*p):
                for b in range(1+(s%2==0),p+1,2):
                    O,E=values(p,g,s,b)
                    assert min(abs(O+E),abs(O-E))>2*g*(s+1)**2,(p,g,s,b,O,E)
                    count+=1
    assert (len(intervals),max(H for p,s,L,H in intervals),count)==(20,2107,1764)
    print('PASS',len(intervals),'finite intervals; max cutoff',max(H for p,s,L,H in intervals),'; scalar profiles',count,'(both signs)')
    print(intervals)
if __name__=='__main__':main()
