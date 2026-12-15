#!/usr/bin/env python3
"""Finite rank-three scalar search with all-bias continuation bounds.
Forbidden profiles are lower bounds on shifted literal counts, independently
excluded by exact UD compatibility queries (not assumed from scalar tests).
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
powA=[[a**k for k in range(LIMIT+60)] for a,b in P]
powB=[[b**k for k in range(LIMIT+60)] for a,b in P]
FORBIDDEN=[[0,2,1,2]]
if len(sys.argv)>2:
    FORBIDDEN += [list(map(int,p.split(','))) for p in sys.argv[2:]]
nodes=[0]*(LIMIT+1); pruned=[0]*(LIMIT+1); forbidden=[0]*len(FORBIDDEN)
def upper(k,total,M,t):
    n=k+t
    cap=11*n//4-total
    cap=min(cap,(3**n-2**n-M[G]*3**t)//2**(n-1))
    # Strong shifted mass gap (2/3)^10 at final depth n.
    u=max(0,10-n)
    den=3**max(10,n)
    rem=den-2**10*3**max(0,n-10)-M[G]*3**(t+u)
    cap=min(cap,rem//(2**(n-1)*3**u))
    for j,(a,b) in enumerate(P):
        cap=min(cap,(powB[j][n]-M[j]*powB[j][t])//((b-a)*powA[j][n-1]))
    return cap
def safe(k,total,A,B,C,M):
    # Every future layer <=H can be paid using only rank-three descendants.
    # After H one-b spines suffice, by total count <=H.
    t=1
    while comb(t,3)<11*(k+t):
        stock=C+t*B+comb(t,2)*A+comb(t,3)
        if stock<11*(k+t)-4*total and stock<4*upper(k,total,M,t):
            return False
        t+=1
    return True
def is_forbidden(profile):
    for i,f in enumerate(FORBIDDEN):
        if len(profile)>=len(f) and all(a>=b for a,b in zip(profile,f)):
            forbidden[i]+=1
            return True
    return False
def dfs(k,total,A,B,C,M,profile):
    nodes[k]+=1
    if safe(k,total,A,B,C,M):
        pruned[k]+=1
        return None
    if k==LIMIT:
        return ('uncertified frontier',profile,(A,B,C),M)
    i=k+1
    A,B,C=A+1,B+A,C+B
    maxc=upper(k,total,M,1)
    if i==1: maxc=min(maxc,0)
    for c in range(maxc,-1,-1):
        pp=profile+[c]
        if is_forbidden(pp): continue
        m=[b*M[j]+c*(b-a)*powA[j][i-1] for j,(a,b) in enumerate(P)]
        x=max(0,c-(2*B+C)//4)
        y=max(0,2*(c-x)-C//2)
        z=4*(c-x)-2*y
        if x>A or y>B or z>C:
            return ('greedy failure',pp,(A,B,C),(x,y,z))
        out=dfs(i,total+c,A-x,B-y,C-z,m,pp)
        if out is not None: return out
    return None
if __name__=='__main__':
    out=dfs(0,0,0,0,0,[0]*len(P),[])
    print('nodes',nodes,'safe',pruned,'forbidden',forbidden,flush=True)
    print('RESULT',out if out else 'all branches safe',flush=True)
