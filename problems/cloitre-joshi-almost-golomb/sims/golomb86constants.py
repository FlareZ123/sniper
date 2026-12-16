#!/usr/bin/env python3
"""Exact rational arithmetic for the effective all-order proof; no floats."""
from fractions import Fraction as F
from functools import lru_cache
q0,q1=F(309,500),F(619,1000)
assert q0*q0+q0<1<q1*q1+q1
l,u=F(117,100),F(124,100)
D=4
G=[0,1,2,2];m=3
while len(G)<=5000:
    assert 0<m<len(G) and G[m]>=1
    G.extend([m]*G[m]);m+=1
for n in range(100,5001):
    assert (100*G[n])**1000>=117**1000*n**619
    assert (100*G[n])**500<=124**500*n**309
for n in range(10,100):assert (10*G[n])**1000>=11**1000*n**619
# Enclose x^e on a decimal rational grid by integer power comparisons.
@lru_cache(None)
def rootgrid(x,e):
    if not x:return F(0),F(0)
    a,b=e.numerator,e.denominator
    assert a>=0
    scale=10**6
    A=scale**b*x.numerator**a;B=x.denominator**a
    lo,hi=0,scale
    while hi**b*B<=A:hi*=2
    while hi-lo>1:
        k=(lo+hi)//2
        if k**b*B<=A:lo=k
        else:hi=k
    return F(lo,scale),F(hi,scale)
def power(x,a=q0,b=q1):
    x=F(x)
    if x>=1:return rootgrid(x,a)[0],rootgrid(x,b)[1]
    return rootgrid(x,b)[0],rootgrid(x,a)[1]
def Ilow(t):
    t=F(t);return (power(t,1+q0,1+q1)[0]-power(max(t-1,0),1+q0,1+q1)[1])/(1+q1)
def Ihigh(t):
    t=F(t);return (power(t,1+q0,1+q1)[1]-power(max(t-1,0),1+q0,1+q1)[0])/(1+q0)
def Llow(t):
    t=F(t);return l*power(t)[0]-u*power(max(t-1,0))[1]
def gaplow(t):
    t=F(t);return l*Ilow(t)-u*power(max(t-1,0))[1]
# Total early deviations, with safe directed enclosures.
plus=minus=F(0)
for n in range(1,100):
    lo,hi=power(n);plus+=max(0,G[n]-u*lo);minus+=max(0,l*hi-G[n])
    assert G[n]<=u*lo+1
assert plus<D and minus<D
# Global induction: transformed constants and margins.
assert power((1+q0)/u)[0]>F('1.178')
assert power((1+q1)/l)[1]<F('1.223')
Q5=power(5000)[0]
assert (F('1.178')*(1-F(D,5000))-l)*Q5>1
assert (u-F('1.223')*(1+F(D,5000)))*Q5>1
Q=power(2000)[0];Rlo,Rhi=power(2000,1-q1,1-q0)
assert Q>109 and Rlo>18 and Rhi<19
assert power(2000,q0-F(1,2),q1-F(1,2))[0]>2
# Localization inequalities; early S correction <=6 and M/s<.07.
assert u/18<F('.07')
assert l*Ilow(F('1.3995'))/F('1.4')>F('.772')
assert l/F(2000)+F(4,2000*109)+u/F(1999)<F('.002')
assert u*Ihigh(3)/3+F('1.1')/(3*109)<F('.77')
assert u/(1+q0)*power(F('.75'))[1]+F('1.1')/(F('.75')*109)<F('.77')
assert power(F(1,2000),q0/2,q1/2)[1]<F('.1')
assert power(F(1,2000),q0-F(1,2),q1-F(1,2))[1]<F('.41')
assert u/(1+q0)*F('.1')+F('1.13')*F('.41')<F('.77')
# Local three bands, including shifted run labels.
rows=[('A','.748','1.25','.73','1.27','.75','.41',3,'.017'),
      ('B','1.25','2','1.22','2.03','.52','.25',4,'.023'),
      ('C','2','3.002','1.96','3.04','.37','.145',5,'.032')]
for name,a,b,c,d,ell,gap,T,rad in rows:
    a,b,c,d,ell,gap,rad=map(F,(a,b,c,d,ell,gap,rad))
    assert F('1.2')/ell/109+F(3,2000)<rad
    assert a-rad>=c and b+rad<=d
    assert min(Llow(c),Llow(d))-F(2,109)>ell
    assert min(gaplow(a),gaplow(b))>gap
    assert F(3,4)*(T-1)>1/ell+F(2,18)
    # l*n^q/r + 4/r <= .1 on all three bands (decreases with r).
    assert l*power(b)[1]/18+F(4,2000)<F('.2')
    # Bound using .2 rather than .1; A permits extra 2 for the early values.
    if name=='A':assert gap*109>F('1.6')*19+F('11.2')
    elif name=='B':assert gap*109-F('.2')>12
    else:assert gap*109-F('.2')>12
# Lower multiplicities for classical G over the shifted label intervals.
for t,c,B,delta in [(F('.22'),F('.67'),F('.52'),5),(F('.96'),F('1.15'),F('.37'),4)]:
    assert l*power(t*2000)[0]>10
    assert F('1.1')*power(l)[0]*power(t,1-q1,1-q0)[0]>c
    assert (F('1.2')/B+F(3,18))/c+1<delta
assert 1/u-F(1,18)>F(3,4)
assert F('.07')*F(2001,1999)+3+F('.07')+F('.07')**2*F(2001,2000)<4
print('PASS: 4901 literal classical envelope rows; early deviations, induction margins, localization, and all three effective neighboring-order bands.')
