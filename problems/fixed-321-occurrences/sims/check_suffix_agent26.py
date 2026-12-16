#!/usr/bin/env python3
"""Check exact maximum-insertion counts; no floating point."""
import csv, sys, itertools
from math import comb, factorial
from pathlib import Path
BASE = Path(__file__).parent
def read(p):
    rows = list(csv.reader(open(p)))
    assert all(int(row[0]) == i for i,row in enumerate(rows))
    return [list(map(int,row[1:])) for row in rows]
def gc(a,k):
    return comb(a,k) if a>=0 else (-1)**k*comb(-a+k-1,k)
def tr(rows,r,m,j):
    return sum(row[r]*gc(m-2*n,j-n) for n,row in enumerate(rows[:j+1]))
def diff(rows,r):
    a=[]
    for n in range(r,3*r+2):
        num=rows[n][r]*factorial(n+2*r+1)*factorial(n-r)
        den=factorial(2*n-r)
        assert num%den==0
        a.append(num//den)
    while len(a)>1:a=[y-x for x,y in zip(a,a[1:])]
    return a[0]
a=read(sys.argv[1] if len(sys.argv)>1 else BASE/'suffix321_counts_agent26.csv')
b=read(sys.argv[2] if len(sys.argv)>2 else BASE/'suffix321_counts7_agent26.csv')
assert len(a)==26 and len(b)==28
assert all(x[:8]==y for x,y in zip(a,b))
for n in range(10):
    counts=[0]*9
    for p in itertools.permutations(range(n)):
        c=sum(p[i]>p[j]>p[k] for i,j,k in itertools.combinations(range(n),3))
        if c<=8:counts[c]+=1
    assert a[n]==counts
assert tr(a,8,7,25)==-2
coeff=[tr(b,7,12,j) for j in range(28)]
back=[sum(coeff[j]*comb(j,k)*(-1)**(j-k) for j in range(k,28)) for k in range(28)]
assert back==[0]*6+[-3,-119,1079,-4095,9096,-13284,13397,-9341,4035,-189,-1516,1776,-1445,979,-515,131,80,-108,51,-7,-3,1]
assert diff(b,7)==-845552707743744000
assert diff(a,8)==-12371677337878290432000
print("exact counts overlap, literal n<=9, degree obstruction, full L7, both factorial differences: PASS")
