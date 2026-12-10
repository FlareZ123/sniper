#!/usr/bin/env python3
"""Exact checks for the constructive near-square P5 family and q=15 plateau."""
from math import gcd
from collections import Counter

def scalar(q,a):
    r=max(0,q-1-a[0]); w=[r]
    for x in a[1:-1]:
        r=0 if r==0 else q-1-min(q-1,q*x//r); w.append(r)
    return w

def construct(b,s,k):
    assert b>=2 and s>=b+2
    q=b*s+1; h=s-k
    assert 1<=k<=(s-3)//(b-1) and gcd(h,q)==1
    U=set(range(q));D=set(range(b));C={b*j for j in range(s)}
    H={0}|{b*(s-1+i*h)%q for i in range(b)}
    u=b*h%q; B={b*u*j%q for j in range(1,s+1)}
    A=[U-D,C-{0},H-{0},U-B-{0}]
    a=[b-1,q-b-s+1,s-2,1,q-1-s]
    assert [len(x) for x in A]==scalar(q,a)==[q-b,s-1,b,q-1-s]
    assert all(0 not in x for x in A) and 0 not in B
    assert len(B)==s
    p=Counter((x+y)%q for x in D for y in C);assert len(p)==q-1 and max(p.values())==1
    p=Counter((x+y)%q for x in A[1] for y in H);assert len(p)==q
    p=Counter((x+y)%q for x in A[2] for y in B);assert len(p)==q-1 and max(p.values())==1
    return a,A

def matrix(masks):return [[(x>>j)&1 for j in range(15)]for x in masks]
def mul(A,B):return [[sum(x*y for x,y in zip(row,col))for col in zip(*B)]for row in A]
def check15():
    X=matrix([18880,9752,9362,9362,4681,4681,9752,4135,3218,4135,18880,24868,18724,18724,4681])
    Y=matrix([24576,768,24,6,16385,192,48,12,3,384,96,12288,3072,6144,1536])
    Z=[[int((j-i)%15 in (2,4,6,8,10,12,14))for j in range(15)]for i in range(15)]
    for A,r in [(X,5),(Y,2),(Z,7)]:
        assert all(not A[i][i] and sum(A[i])==r and sum(row[i]for row in A)==r for i in range(15))
    XX,XY,YZ=mul(X,X),mul(X,Y),mul(Y,Z)
    assert all(XX[i][j]+X[i][j]==2 and XY[i][j]+X[i][j]==1 and YZ[i][j]<=1 for i in range(15)for j in range(15))
    return True
if __name__=='__main__':
    count=0
    for b in range(2,12):
        for s in range(b+3,4*b+12):
            q=b*s+1
            for k in range(1,(s-3)//(b-1)+1):
                if gcd(s-k,q)==1:
                    construct(b,s,k); count+=1
    for s in range(5,101):construct(2,s,s-4)
    assert check15()
    print('PASS',count,'admissible triples; all 96 odd palettes q=11..201; q15 matrices')
