#!/usr/bin/env python3
"""Exact scalar ledger and small abstract support types for effective minimax.
No sampling, no finite graph census, no numerical approximations.
The probabilistic and extremal lemmas are proved in the manuscript.
"""
from fractions import Fraction as F
from itertools import combinations
from math import factorial, comb

C1=10**12
C0=1000*C1
K=40
C2=10**25*K**8
M=10**7
H=10**50
N0=H*H//2
rho=F(7,10)
delta=F(1,10**16)
Kh=10**23
J=99
L=100
C=1000*(Kh+J+L+2)**2

# Poisson polynomial sums divided by exp(lambda), via falling factorials.
# E X^j at mean 6, j=0..4.
raw=[1,6,6**2+6,6**3+3*6**2+6,6**4+6*6**3+7*6**2+6]
moment=sum(comb(4,j)*raw[j] for j in range(5))
assert moment==4447
assert 200*3**6*moment+1<10**10
assert 81*(10+3*rho*8+rho**2*8)<3000
assert 81*2**44<10**17
assert 200*3**6*moment<10**9

# Hub exclusion: lower gap and all three error sources.
assert 3*F(Kh**2,N0)<delta/80
assert F(2**(J+1),factorial(J+1))<delta/10000
assert F(2,factorial(L+1))<delta/10000
assert F(216,Kh)<delta/40000
assert F(9*(C+2)+4,N0)<delta/10**6
assert F(1,720)-F(1,4000)>F(1,1000)
assert F(4,H)+F(5+4*C1,N0)<delta/1000
assert N0>4*J*(L+J)
assert N0>2*(L+3*Kh+2*J+10)
assert F(6,13)-F(2,5)>F(1,20)

# First-order and centered bounds, using deliberately broad constants.
assert 4*C1*delta<F(1,100)
assert F(3,1)/F(29,100)<20
assert 3+F(2,5)+4*C1+2*21**2*C1<C0
assert N0>10**14*K*K
assert 2*C2<H/1000
assert F(2*(10**18+1)**3+8*10**36,N0)+F(2*C2,H)<F(1,100)
assert F(C0+1,H)<F(1,8000)
assert F(6,5)+F(2,5)+F(2,1) <10  # conservative coefficient sanity
assert F(7,1)*K*K<10**5
assert 2*(2+10**5)<10**6
assert F(3*10**6,1)/F(9,10)<M
assert F(1000*M**3+28*M**2+2*C2,H)<F(1,100)
assert F(1,1)+2*F(7,5)*F(1,100)+F(2,100)<2
assert F(98,100)/(2*F(7,5))==F(35,100)

# Relative conversion error: all bad incidences and good forest Taylor errors.
bad=2*3**6*(64+7*512*2+2*4096*rho*2)
good=2*40*64*3**6*((6+3)**2+6)
assert bad<10**8
assert good<10**9
assert F(10**8,10**9)+F(10**9,10**18)<F(2,9)
print('PASS: exact constant ledger, h >= 10^50 (r >= 10^100 suffices)')

# Abstract support graph of 3 or 4 distinct marks on at most eight labels.
# A flag marks a singleton, an edge marks a pair. Cost = labels - unflagged components.
marks=[(i,) for i in range(8)]+list(combinations(range(8),2))
counts={}
for q in (3,4):
    nchecked=0
    low=0
    for ms in combinations(marks,q):
        nchecked+=1
        nodes=set(v for m in ms for v in m)
        flags={m[0] for m in ms if len(m)==1}
        adj={v:set() for v in nodes}
        for m in ms:
            if len(m)==2:
                x,y=m
                adj[x].add(y);adj[y].add(x)
        unseen=set(nodes)
        unflagged=0
        while unseen:
            todo=[unseen.pop()];component=set(todo)
            while todo:
                v=todo.pop()
                for w in adj[v]&unseen:
                    unseen.remove(w);component.add(w);todo.append(w)
            unflagged+=not bool(component&flags)
        cost=len(nodes)-unflagged
        if cost<=2:
            low+=1
            assert q==3 and cost==2
            assert (len(nodes),len(flags),unflagged) in ((3,0,1),(2,2,0))
    counts[q]=(nchecked,low)
assert counts=={3:(7140,84),4:(58905,0)},counts
print('PASS: exact abstract mark configurations',counts)
