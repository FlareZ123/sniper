#!/usr/bin/env python3
"""Exact recurrence certificate for Agent27 coupled growth bound.
Every row is a nonnegative linear expression in u_j=S_(n-j).
The first family is Agent8's ordinary table, with two core refinements;
the second is its five direct special-one-sided cases;
then the shifted ordinary table with shared-prefix bounds;
finally ordinary one-sided is replaced using the side-factor dichotomy.
No external libraries or floating-point decisions.
"""
from collections import Counter
from fractions import Fraction as Q

def add(*ps):
    d=Counter()
    for p in ps:d.update(p)
    return dict(d)

def shift(p,k,a=1):return {j+k:a*v for j,v in p.items()}

# H3 is original ordinary one-sided Case 2.1. Retain it ONLY in
# a shifted bound on an inner word, never as a final row by itself.
H = [
    {1:2},
    {2:4,3:1},
    {2:4,4:2,5:2},
    {2:4,3:1,4:1},
    {2:3,3:2,4:2},
    {2:1,3:7,4:1,5:1},
    {2:3,3:3},
    {2:3,3:3,5:1},
    {2:3,3:2,4:2,5:2,6:2},
    {2:3,3:2,4:2,5:2},
    {2:3,3:2,4:2,5:1,6:3,7:3},
]
D = [
    {2:1,3:5,4:3,5:3},
    {3:10},
    {2:1,3:5,5:9,6:6},
    {2:3,3:2,4:2,5:2},
    {2:3,3:2,4:2,5:1},
]
# In deepest double-repeat case, its inner core has neither outer repeat.
# Retain its exact tail sum, replacing 3u2 by 3*H1 or 3*H2 shifted 2.
H10 = [add({3:2,4:2,5:1,6:3,7:3},shift(H[i],2,3)) for i in (1,2)]
P=[]
for i,r in enumerate(H):
    if i not in (3,10):P.append((f'H{i}',r))
P.extend((f'H10_{i}',r) for i,r in enumerate(H10))
P.extend((f'D{i}',r) for i,r in enumerate(D))
# Outer F+Z (strict special factor and omission), excluding P prefix.
b={3:2,4:1,5:1}
for i,r in enumerate(H):
    if i in (0,10):continue # inner core is crossing; J0 unnecessary
    if i in (1,2):prefixes=[('no_repeat',{4:2})]
    elif i==3:prefixes=[('left',{4:1,5:1,6:1}),('right',{4:2})]
    elif i==8:prefixes=[('ordinary',{4:1,5:1,6:1}),('special',{4:1,5:1,6:1,7:2,8:2})]
    else:prefixes=[('generic',{3:1})]
    P.extend((f'J{i}_{name}',add(shift(r,2,3),b,p)) for name,p in prefixes)
P.extend((f'J10_{i}',add(shift(r,2,3),b,{3:1})) for i,r in enumerate(H10))
# P is a preliminary table for every word EXCEPT ordinary one-sided H3.
# If F and its full right-special suffix P are both crossing, F has a
# special repeat, hence F is covered by this preliminary table.
R=[('H3_prefix_smaller',{2:4,3:1,5:1}),
   ('H3_prefix_noncrossing',{2:4,3:1,5:2}),
   ('H3_factor_noncrossing',{2:4,4:3})]
R.extend(('H3_coupled_'+name,add({2:4,4:1},shift(row,3))) for name,row in P)
rows=P+R

def val(row,x):return sum(Q(a)/x**j for j,a in row.items())
lo,hi=Q(2162275,10**6),Q(2162276,10**6)
target='H3_coupled_J3_right'
crit=dict(rows)[target]
assert crit=={2:4,4:1,6:2,7:15,8:4,9:3}
assert val(crit,lo)>1>val(crit,hi)
assert all(val(row,lo)<1 for name,row in rows if name!=target)
assert len(set(name for name,row in rows))==len(rows)
print('PASS',len(P),'preliminary rows,',len(R),'replacement rows, all',len(rows),'constraints')
print('critical',target,sorted(crit.items()))
print('2.162275 < beta < 2.162276; beta^9=4 beta^7+beta^5+2 beta^3+15 beta^2+4 beta+3')
