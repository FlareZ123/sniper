#!/usr/bin/env python3
"""Finite arithmetic certificate for the duration-(n-2) hypercube threshold.
No external libraries. All equilateral-four profiles and third-triple overlaps.
"""
from itertools import combinations
from math import comb

def count_equilateral_four(a):
    I=set(range(3)); B=set(range(3,6)); C=set(range(6,9))
    A2=I|B; A3=I|C
    A4=set(sorted(I)[:a]+sorted(B)[:3-a]+sorted(C)[:3-a]+list(range(9,9+a)))
    assert len(A4)==6 and len(A4^A2)==len(A4^A3)==6
    m=9+a
    coeff=[0,0,0]
    for mask in range(1<<m):
        D={i for i in range(m) if mask>>i&1}
        for q in range(3):
            d=len(D)+q
            if d<=5 and 2*len(D&A2)>d-1 and 2*len(D&A3)>d-2 and 2*len(D&A4)>d-3:
                coeff[q]+=1
    c0,c1,c2=coeff
    return tuple(coeff),(c0-a*c1+c2*a*(a+1)//2,c1-a*c2,c2)

def check_overlap(a,b):
    F=set(range(3)); G=set(range(3,6)); C=set(range(9))
    H=set(range(a))|set(range(3,3+b))|set(range(6,9-a-b))
    assert len(H)==3
    counts={}
    for q in (1,2):
        for e in range(5):
            l=5-e-q
            if l<0: continue
            counts[(q,e)]=sum(e+2*len(L&F)>2 and e+2*len(L&G)>1 and e+2*len(L&H)>0
                              for L in map(set,combinations(C,l)))
    assert [counts[(2,e)] for e in (1,2,3)]==[9,3,1]
    assert [counts[(1,e)] for e in (1,2,3,4)]==[45,21,9,1]
    assert counts[(1,0)]>=27
    return counts[(1,0)]

def main():
    expected=[(325,120,0),(331,114,6),(334,111,9),(350,103,13)]
    for a in range(4):
        coeff,shifted=count_equilateral_four(a)
        assert shifted==expected[a]
        z0,z1,z2=shifted
        assert z0<=350 and (z2==13 and z1<=103 or z2<13 and (13-z2)*4086//2>=z1-103)
        print('A4 profile',a,'raw',coeff,'shifted',shifted)
    for a in range(4):
        for b in range(4-a):
            print('third-triple overlap',a,b,'rank-four patterns',check_overlap(a,b))
    n=4096; m=3*(n-1).bit_length(); h=m+12
    assert n-10>=h*h
    for n in (4096,4097,8192,100000,1000000):
        E=6*comb(n,2)+1024*(1+7*n)
        U=13*comb(n-9,2)+103*(n-9)+350
        L=U-359
        assert E<U and L>0 and U<7*n*n
    print('PASS: all four upper and ten lower profiles; 359-wide interval.')
if __name__=='__main__':main()
