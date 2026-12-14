#!/usr/bin/env python3
"""Independent direct sign-space check for all 1x1--3x3 biased minors."""
from itertools import permutations, product
from fractions import Fraction as Q

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(a,b):
    z=[Q(0)]*7
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    for d in range(6,3,-1): z[d-4]+=z[d]/2
    return tuple(z[:4])
def det_int(k,mask,signs):
    total=0
    for perm in permutations(range(k)):
        term=(-1)**sum(perm[i]>perm[j] for i in range(k) for j in range(i+1,k))
        for i,j in enumerate(perm):
            bit=i*k+j
            if not(mask>>bit)&1: term=0; break
            term*=signs[bit]
        total+=term
    return total
def nonnegative_sqrt2(a,b):
    if a>=0 and b>=0: return True
    if a<=0 and b<=0: return a==b==0
    if a>0 and b<0: return a*a>=2*b*b
    return 2*b*b>=a*a
def direct_moment(k,mask):
    edges=[i for i in range(k*k) if (mask>>i)&1]
    total=(Q(0),)*4
    for bits in product((-1,1),repeat=len(edges)):
        signs=[0]*(k*k); probability=(Q(1),Q(0),Q(0),Q(0))
        for edge,sgn in zip(edges,bits):
            signs[edge]=sgn
            probability=mul(probability,(Q(1),Q(sgn),Q(0),Q(0)))
        value=det_int(k,mask,signs)**2
        total=add(total,tuple(value*c/(2**len(edges)) for c in probability))
    assert total[1]==total[3]==0,(k,mask,total)
    return total[0],total[2]/2
def has_matching(k,mask):
    return any(all((mask>>(i*k+perm[i]))&1 for i in range(k)) for perm in permutations(range(k)))
def main():
    for k in (1,2,3):
        checked=matchable=equal=0
        for mask in range(1<<(k*k)):
            a,b=direct_moment(k,mask); exists=has_matching(k,mask)
            assert nonnegative_sqrt2(a-1,b) if exists else (a==b==0)
            matchable+=exists; equal+=(a==1 and b==0); checked+=1
        print(f"k={k}: masks={checked}, matchable={matchable}, exact-equality={equal}")
    print("PASS: direct sign-space expectations for every pattern through 3x3")
if __name__=="__main__": main()
