#!/usr/bin/env python3
"""Exact finite census for the h=1,t=2 theorem; directed integer intervals."""
from math import prod
def ceildiv(n,d):return -((-n)//d)
def F(k,l):return (l+1)*(l+2)*(l+3)-(k+1)*(k+2)*(l+k+3)
def mag(k,l,b):return (k-b)*prod(k-i for i in range(b))==b*prod(l-i for i in range(b))
assert 13**40>4000*10**40
assert 13**1000>10**20*1000**12*10**1000
assert 13*1000**12>10*1001**12
small_anchors=[]; small_candidates=0; hits=[]
for k in range(5,160000):
    lo,hi=k+1,2*k
    while lo<hi:
        m=(lo+hi)//2
        if F(k,m)<0:lo=m+1
        else:hi=m
    l=lo
    if F(k,l) or (l-k)%2==0:continue
    small_anchors.append((k,l))
    for b in range(2,min((k-1)//2,49 if k<100 else 39)+1):
        if k>=100*b*b:continue
        small_candidates+=1
        if mag(k,l,b):hits.append((k,l,b))
print('small signed-compatible anchors',small_anchors,'magnitude candidates',small_candidates)
S=10**160
lo,hi=S,2*S
while hi-lo>1:
    m=(lo+hi)//2
    if m*m*m-m*S*S-S**3<0:lo=m
    else:hi=m
A,B=lo,hi
assert A**3-A*S*S-S**3<0<B**3-B*S*S-S**3
assert 132*S<100*A<100*B<133*S
A2=A*A//S;B2=ceildiv(B*B,S)
powlo=powhi=S
large_candidates=0; large_anchors=[]; max_width=0; mag_candidates=0
for b in range(1,1000):
    powlo=powlo*A//S;powhi=ceildiv(powhi*B,S)
    if b<2:continue
    den=46*S
    p=(46*b*b+156*b)*S; c=23*b*b+73*b
    low=46*b*powlo+p-c*B2+6*b*A
    high=46*b*powhi+p-c*A2+6*b*B
    en,ed=40*b**3*10**b,13**b
    if 5*en>2*b*b*ed:en,ed=2*b*b,5
    klo=max(100*b*b,ceildiv(low*ed-den*en,den*ed))
    khi=(high*ed+den*en)//(den*ed)
    max_width=max(max_width,khi-klo+1)
    for k in range(klo,khi+1):
        large_candidates+=1
        denl=23*S
        ll=23*A*k+3*A2+30*A-48*S
        lh=23*B*k+3*B2+30*B-48*S
        llo=max(k+1,ceildiv(ll*k-30*denl,denl*k))
        lhi=min(2*k,(lh*k+30*denl)//(denl*k))
        for l in range(llo,lhi+1):
            if F(k,l) or (l-k)%2==0:continue
            large_anchors.append((k,l,b));mag_candidates+=1
            if mag(k,l,b):hits.append((k,l,b))
print('large k candidates',large_candidates,'max interval width',max_width,'signed anchor triples',large_anchors,'magnitude candidates',mag_candidates)
print('hits',hits)
assert not small_anchors and not large_anchors and not hits
assert large_candidates==5675 and max_width==720
