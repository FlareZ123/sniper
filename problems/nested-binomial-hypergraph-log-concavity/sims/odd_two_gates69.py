#!/usr/bin/env python3
"""Exact endpoint replay for two natural-diagonal root-count gates."""
from math import comb
from fractions import Fraction as Q

GATE5_LAST_HIGH = (153,165,177,193,209,231,255,285,323,373,439,531,673,915,1419,3125)
GATE7_LAST_HIGH = (1125,1169,1215,1265,1321,1379,1445,1515,1593,1681,1777,1885,2007,2147,2305,2489,2705,2963,3273,3655,4139,4767,5621,6845,8745,12103,19625,51763)

def exp_lower(x,n):
    z = term = Q(1)
    for i in range(1,n+1):
        term *= x/i
        z += term
    return z

def sign_peak(d,T,j):
    """-1: upper bracket <1. +1: lower bracket >1. 0: undecided."""
    assert T>=d and T%2==0
    p=[comb(comb(T-1+k,k)+d-1,d) for k in range(j-1,j+3)]
    a,b,c,e=p
    n1,d1=a*c,b*b
    n2,d2=b*e,c*c
    qn,qd=(n1,d1) if n1*d2>=n2*d1 else (n2,d2)
    assert 16*(j+1)*qn<qd
    wn=j**j*b**(j+1)
    wd=(j+1)**(j+1)*c**j
    if (qd+10*(j+1)*qn)*wn < qd*wd:return -1
    if (qd-5*(j+1)*qn)*wn > qd*wd:return 1
    return 0

def replay():
    b7=Q(8**7,5040)
    b9=Q(10**9,362880)
    assert b7>169 and b9>1123
    assert exp_lower(Q(1)-Q(36,1094),12)>Q(1094)/b7
    assert exp_lower(Q(7),30)>1094
    assert exp_lower(Q(8),30)>1123
    assert exp_lower(Q(21,10),16)>8
    assert exp_lower(Q(12,5),16)>10
    assert exp_lower(Q(19,50),10)>Q(16,11)
    assert 28+2+Q(7,2)+Q(21,10)+Q(19,50)<36
    assert 45+2+4+Q(12,5)+Q(19,50)<170
    n=0
    for d in range(64,154):
        assert sign_peak(d,2*((d+1)//2),5)==1,d
        n+=1
    assert sign_peak(1095,1096,7)==1
    n+=1
    for start,j,table in ((154,5,GATE5_LAST_HIGH),(1096,7,GATE7_LAST_HIGH)):
        for d,last in enumerate(table,start):
            assert sign_peak(d,last+1,j)==-1,(d,j,last)
            assert sign_peak(d,last+3,j)==1,(d,j,last+2)
            n+=2
    assert n==179
    print('PASS: 10 rational/Taylor margins, 179 exact diagonal endpoint comparisons, 44 adjacent odd-t transitions')
if __name__=='__main__':replay()
