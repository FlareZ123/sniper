#!/usr/bin/env python3
"""Explore whether all scalar shifted bayonet profiles admit rank<=3.
Only exact integer inequalities; a failure is a numerical candidate, not UD.
"""
from math import comb
from fractions import Fraction
import sys
LIMIT=int(sys.argv[1]) if len(sys.argv)>1 else 28
BIASES=[Fraction(1,2),Fraction(3,5),Fraction(2,3),Fraction(7,10),
        Fraction(5,7),Fraction(8,11),Fraction(3,4),Fraction(4,5),
        Fraction(5,6),Fraction(6,7),Fraction(7,8),Fraction(8,9),
        Fraction(9,10),Fraction(11,12),Fraction(15,16),Fraction(19,20),
        Fraction(29,30),Fraction(39,40)]
P=[(v.numerator,v.denominator) for v in BIASES]
G=P.index((2,3))
powA=[[a**k for k in range(LIMIT+2)] for a,b in P]
powB=[[b**k for k in range(LIMIT+2)] for a,b in P]
# Reserve feasibility after depth k using only triples, then ordinary one-b spines after marker.
def safe(k,total,A,B,C):
    # h3+t*h2+binom(t,2)*h1+binom(t,3) >= 11(k+t)-4 total.
    t=1
    while comb(t,3)<11*(k+t):
        if C+t*B+comb(t,2)*A+comb(t,3)<11*(k+t)-4*total:
            return False
        t+=1
    return True
nodes=[0]*(LIMIT+1); pruned=[0]*(LIMIT+1)
def dfs(k,total,A,B,C,M,profile):
    nodes[k]+=1
    if safe(k,total,A,B,C):
        pruned[k]+=1
        return None
    if k==LIMIT:
        return ('uncertified frontier',profile,(A,B,C),M)
    i=k+1
    A,B,C=A+1,B+A,C+B
    maxc=11*i//4-total
    maxc=min(maxc,(3**i-2**i-3*M[G])//2**(i-1))
    # Strong shifted mass gap (2/3)^10.
    den=3**max(10,i)
    rem=den-2**10*3**max(0,i-10)-3*M[G]*3**max(0,10-i)
    maxc=min(maxc,rem//(2**(i-1)*3**max(0,10-i)))
    for j,(a,b) in enumerate(P):
        maxc=min(maxc,(powB[j][i]-b*M[j])//((b-a)*powA[j][i-1]))
    if i==1: maxc=min(maxc,0)
    # Large early demand first to find difficult branches quickly.
    for c in range(maxc,-1,-1):
        m=[b*M[j]+c*(b-a)*powA[j][i-1] for j,(a,b) in enumerate(P)]
        x=max(0,c-(2*B+C)//4)
        y=max(0,2*(c-x)-C//2)
        z=4*(c-x)-2*y
        if x>A or y>B or z>C:
            return ('greedy failure',profile+[c],(A,B,C),(x,y,z))
        out=dfs(i,total+c,A-x,B-y,C-z,m,profile+[c])
        if out is not None: return out
    return None
if __name__=='__main__':
    out=dfs(0,0,0,0,0,[0]*len(P),[])
    print('nodes',nodes,'safe',pruned)
    print('RESULT',out if out else 'all branches safe')
