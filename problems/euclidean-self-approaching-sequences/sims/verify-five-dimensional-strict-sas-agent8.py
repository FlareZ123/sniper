#!/usr/bin/env python3
"""Exact certificate; Python standard library only."""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
V=[
[-412,-411,-476,424,506],
[694,99,-110,35,-704],
[425,228,631,602,-74],
[552,-731,-386,99,47],
[-121,176,-716,516,-419],
[532,3,-305,776,145],
[-9,-327,585,-413,617],
[-723,638,235,30,119],
[-431,-301,-218,-684,-457],
[-465,-558,354,92,-582],
[292,466,-530,-493,417]]
q,t,f=F(2491,2500),F(3307,5000),512
r=[F(1),q,F(6687,10000),F(3331,5000),F(3319,5000),t,
   t/f,t/f**2,t/f**3,t*q/f**3,t*q/f**4]
P=[[s*v for v in row] for row,s in zip(V,r)]+[[F(0)]*5]
den=lcm(*(x.denominator for row in P for x in row))
X=[[int(den*x) for x in row] for row in P]
D={(i,j):sum((a-b)**2 for a,b in zip(X[i],X[j])) for i,j in combinations(range(len(X)),2)}
assert len(D)==66 and min(D.values())>0
gaps=[]
for i,j,k in combinations(range(len(X)),3):
    gaps.extend((D[i,j]-D[i,k],D[i,k]-D[j,k]))
assert len(gaps)==440 and min(gaps)>0
print(f"{len(X)} points; {len(D)} positive squared distances; {len(gaps)//2} strict SAS triples verified.")
print("Common coordinate denominator:",den)
print("Minimum integer squared-distance comparison gap:",min(gaps))
