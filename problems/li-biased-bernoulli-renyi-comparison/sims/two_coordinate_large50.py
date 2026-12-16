#!/usr/bin/env python3
"""Exact rational interval certificate for two-coordinate sharp entropy blocks n_i>=3."""
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache
Z=Q(0); O=Q(1)
@lru_cache(None)
def F(x):
    if x>20:x=Q(20)
    if x<=0:return None
    t=sum(x**j/factorial(j) for j in range(17));r=O/t
    return (O+2*r/(O-r**3))**2
def c(p,b):
    return 2/(3+2*b) if p=='o' else min(2/(3-b),Q(45,64))
def d(p,b):
    return c(p,b)*(O+b+Q(3,5)*b*b) if p=='o' else c(p,b)
def upper(box,par):
    (l1,h1),(l2,h2),(p,q)=box
    Bh=h1+h2;Bl=l1+l2
    Ah=O-(O-h1)*(O-h2);Al=O-(O-l1)*(O-l2)
    a=min(O,Ah+q/3)
    e=c(par[0],h1 if par[0]=='e' else l1)*c(par[1],h2 if par[1]=='e' else l2)
    z=d(par[0],h1)*d(par[1],h2)
    rl=Al/Bl if Bl else O
    V=(Bh*rl+p/3)/(Bh+p) if Bh+p else O
    if Bl+p:V=min(V,O/(Bl+p))
    g1=V*Q(11,7)*F(Q(49,10)/(Bh+q))
    g2=a*F(2*(Bl+p)) if Bl+p else None
    return e*a+z*(min(g1,g2) if g2 is not None else g1)
ORDER=[2,2,0,1,2,0,1,2,0,1,2,0,1,2,0,1,2]
def certify(root,par):
    stack=[(root,0)];visited=leaves=depth_max=0
    while stack:
        box,depth=stack.pop()
        visited+=1;depth_max=max(depth_max,depth)
        if upper(box,par)<=1:
            leaves+=1;continue
        assert depth<40,(par,box)
        i=ORDER[depth%len(ORDER)];lo,hi=box[i];m=(lo+hi)/2
        a=list(box);b=list(box);a[i]=(lo,m);b[i]=(m,hi)
        stack.extend([(tuple(a),depth+1),(tuple(b),depth+1)])
    print(par,visited,leaves,depth_max)
for par,root in [
    (('e','e'),((Z,Q(1,7)),(Z,Q(1,7)),(Z,Q(4)))),
    (('e','o'),((Z,Q(1,5)),(Z,Q(1,4)),(Z,Q(4)))),
    (('o','o'),((Z,Q(1,4)),(Z,Q(1,4)),(Z,Q(4))))]:
    certify(root,par)
    hi=[Q(1,7) if par==('e','e') else (Q(1,5) if p=='e' else Q(1,4)) for p in par]
    e=c(par[0],hi[0] if par[0]=='e' else Z)*c(par[1],hi[1] if par[1]=='e' else Z)
    z=d(par[0],hi[0])*d(par[1],hi[1])
    assert e+z*F(Q(8))<=1,('tail',par)
C=Q(45,64)**2
def theta(ql,qh):
    return min(F(2*ql),Q(11,7)/ql*F(Q(49,10)/qh))
def special(s1,s2,tail):
    high=O if tail else min(Q(1,7),O/s2)
    stack=[(Z,high,0)];visited=0
    while stack:
        l,h,dep=stack.pop();visited+=1
        if tail:
            a=O-(O-Q(s1,5))*(O-h)
            ql=Q(s1*s1,5)+9*l;qh=Q(s1*s1,5)+9*h
        else:
            a=O-(O-Q(s1,5))*(O-s2*h)
            ql=Q(s1*s1,5)+s2*s2*l;qh=Q(s1*s1,5)+s2*s2*h
        if C*a*(O+theta(ql,qh))<=1:continue
        assert dep<40,(s1,s2,tail,l,h)
        m=(l+h)/2;stack.extend([(l,m,dep+1),(m,h,dep+1)])
    return visited
v=0
for s1 in range(1,6):
    for s2 in range(1,9):v+=special(s1,s2,False)
    v+=special(s1,9,True)
print('n4/large-even',v,'nodes')
p=[comb(4,k) for k in range(5)]
for s in range(1,6):
    for t in range(1,6):
        origins=25-max(5-s,0)*max(5-t,0)
        A=B=0
        for x in range(5):
            for y in range(5):
                if x>=s and y>=t:continue
                vals=[];xx=x;yy=y
                while xx<5 and yy<5:
                    vals.append(p[xx]*p[yy]);xx+=s;yy+=t
                A=max(A,sum(vals));B=max(B,max(vals))
        assert origins*(A*A+B*B)<=4**8,(s,t)
print('ALL CASES PASS')
