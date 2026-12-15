#!/usr/bin/env python3
"""Exact supplemental verifier for uniform shifts |s-1| <= 10^-8.
Uses the frozen all-order verifier and data unchanged. The real-variable
perturbation estimates are in uniform-shift-stability-agent23.md.
"""
from fractions import Fraction as Q
from verify_shift23 import load, verify, unpack, choose, require

E = Q(1,10**8)
rows = load()
verify(rows)
budgets=[]
for row in rows:
    j,l,h,g,w,a,b,c=unpack(row)
    require(abs(b)<Q(1,5) and 0<=c<Q(1,6),'coefficient bounds')
    budget=a-c*g*h*(j-1)*(1+h)/(2+h)
    require(budget>Q(1,1200),'budget bound')
    budgets.append(budget)
    k=7*j-3
    d=choose(k,j)-w*choose(k,j-1)-(1-w)*choose(k,j+1)
    H=lambda r:r**j/(1+r)**k
    hs=[H(l),H(h)]
    if d<0 and k>j and l<Q(j,k-j)<h: hs.append(H(Q(j,k-j)))
    X=lambda r:(k-j+1)*r-(j-1)
    xs=[X(l),X(h)]
    if c>0 and min(xs)<b/(2*c)<max(xs): xs.append(b/(2*c))
    require(all(d*hh>=a+b*x-c*x*x for hh in hs for x in xs),
            ('additional fiber',j,l,h,k))

# Arithmetic constants used in the perturbation proof.
require(Q(4,3)+Q(7,3)*E/(1-E)<Q(267,200),'odds bound')
require(Q(7,3)/(1-E)<Q(12,5),'odds difference')
require(Q(12,5)*124<300,'centered displacement')
require(16*Q(267,200)*(1+Q(267,200))<50,'central variance error')
require(-4*Q(267,200)**2+4*Q(267,200)+8>Q(31,5),'central A endpoint')
r=Q(267,200)
require(9*r**3+30*r**2+32*r+16<134,'central B endpoint')
require(Q(31,5)-50*E>Q(619,100),'central margin')
require(Q(619,100)*22>134,'central rank cutoff')
require(5*(1+r)*21<12*(22-Q(3,2)),'upper root comparison')
require(5*(1+r)<12,'upper root comparison slope')
require(Q(5)*144+144+1/(Q(1,5)*(Q(1,5)-E))<900,'mixture perturbation')
require((Q(1,5)+Q(373,6))*300<19000,'quadratic perturbation')
require(19900*E<Q(1,4000),'combined perturbation')
require(19*Q(12,5)*(1+r+Q(4,3))<168,'variance perturbation')
require(Q(1,4000)+28*E<Q(1,1200),'remaining budget')
require(50*2**400*107**107*200**200*3**93<49*307**307*7**93,'strict log margin')
require(3*E<Q(1,10000),'log perturbation')
# At j=12+d, subtract j^2/1000 from the endpoint polynomials.
for a,b,c in [(Q(13,500),Q(229,1000),Q(127,500)),
              (Q(43,800),Q(113,160),Q(41,100))]:
    require(a-Q(1,1000)>0 and b-Q(24,1000)>0 and c-Q(144,1000)>0,
            'upper endpoint margins')
require(20*E<Q(1,1000),'upper endpoint perturbation')
print(f'PASS: {len(rows)} additional integer fibers, exact coefficient/budget and perturbation margins')
print('Minimum exact budget:',min(budgets))
