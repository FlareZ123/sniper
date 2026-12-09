#!/usr/bin/env python3
"""Exact labeled transport for the one-box and two-box examples.
No finite search is used in the theorem. Standard-library only.
"""
from itertools import product
from math import gcd, lcm

def member(p,q,n):
    if n<0:return False
    g=gcd(p,q)
    if n%g:return False
    p,q,n=p//g,q//g,n//g
    i=0 if q==1 else (n*pow(p,-1,q))%q
    return i*p<=n

def digits(boxes):
    return list(product(*(range(B//w) for w,B in boxes)))

def degree(boxes,j):
    return sum(w*t for (w,B),t in zip(boxes,j))

def triangular(g,boxes,R,label):
    gs=[g]
    for w,B in boxes:
        assert B%gs[-1]==0
        gs.append(gcd(gs[-1],w))
    assert R%gs[-1]==0
    out=list(label);D=0
    for i in reversed(range(len(boxes))):
        w,B=boxes[i];gi,h=gs[i:i+2]
        assert (R-D)%h==0
        n=gi//h
        r=0 if n==1 else ((R-D)//h*pow(w//h,-1,n))%n
        out[i]=(out[i]+r)%(B//w)
        D+=(out[i]-label[i])*w
    assert (D-R)%g==0
    return tuple(out)

def verify(p,q,W,Z,boxes,r,nonwrap,wrap):
    labels=digits(boxes)
    source=set(product(range(Z),labels));target=set();translations=set()
    for i,j in source:
        i2=(i+r)%Z
        f=wrap if i+r>=Z else nonwrap
        j2=f(j)
        assert j2 in labels
        t=W-(i2-i)-degree(boxes,j2)+degree(boxes,j)
        assert member(p,q,t),(i,j,i2,j2,t)
        assert (i2,j2) not in target
        target.add((i2,j2));translations.add(t)
    assert target==source
    return len(source),sorted(translations)

def polynomial(p,q,T,W,Z,boxes):
    den=[1,p,q]+[w for w,B in boxes]
    num=[T,W,Z]+[B for w,B in boxes]
    n=sum(num)-sum(den)
    A=[0]*(n+max(den+num)+1);A[0]=1
    for w in den:
        for i in range(w,len(A)):A[i]+=A[i-w]
    for w in num:
        for i in range(len(A)-1,w-1,-1):A[i]-=A[i-w]
    assert A[n]==1 and not any(A[n+1:])
    assert min(A[:n+1])>=0
    return n,min(A[:n+1]),max(A[:n+1])

# Both previous single-box sufficient inequalities fail, even after swapping W,Z.
C,p,q,T,W,Z=101,20,25,100,52,51
boxes=[(19,95)];g=gcd(p,q)
for A,B in [(W,Z),(Z,W)]:
    D=next(x for x in range(0,95,19) if x%g==B%g)
    assert T+D>=2*A+B
    assert A+B-min(p,q)-D<T-p-q
r=13
print('reverse one-box',verify(p,q,W,Z,boxes,r,lambda j:((j[0]+1)%5,),lambda j:j),polynomial(p,q,T,W,Z,boxes))

# Genuine two-box chain; no one-box route, and old saturation fails in both orientations.
C,p,q,T,W,Z=764,150,125,750,421,411
boxes=[(140,700),(119,595)];g=gcd(p,q);h=gcd(g,140)
assert h==5 and W%h and Z%h and 595%g and gcd(h,119)==1
for A,B in [(W,Z),(Z,W)]:
    delta={degree(boxes,triangular(g,boxes,B,j))-degree(boxes,j) for j in digits(boxes)}
    assert A+B-min(p,q)-max(delta)<T-p-q
R,r=9,37
assert (W-r-R)%g==0
print('two-sided two-box',verify(p,q,W,Z,boxes,r,lambda j:triangular(g,boxes,R,j),lambda j:triangular(g,boxes,R+Z,j)),polynomial(p,q,T,W,Z,boxes))
