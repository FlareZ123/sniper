#!/usr/bin/env python3
"""Read the output of CorankFinite11.py --max-rank 7 and certify rank8 anchor."""
import ast, re, sys
from pathlib import Path
from fractions import Fraction as F
from math import comb
import CorankFinite11 as c

c.terms = c.terms_python
R=F(373,100); r=1/R
log=Path(sys.argv[1]).read_text()
history={}
for b,a in zip(range(3,8),[490779,124930,60816,93253,10251]):
    exc=ast.literal_eval(re.search(r'^EXCEPTIONS '+str(b)+r' (.*)$',log,re.M).group(1))
    history[b]={'R':c.RADII[b],'anchor':F(a,10**6),'exc':exc}
T=c.terms(2,[(0,1)]*8)
ls=[2]*7+[3]
raw=sum(abs(a)*r**(sum(ls[i] for i in f)-j) for f,p in T for j,a in enumerate(p))
p=[0]*17;p[0]=1
for f,co in T:
    for j,a in enumerate(co): p[2*len(f)-j]+=a
while not p[-1]:p.pop()
assert p==[1,0,0,28,56,14,-14,42,36,-35,-21,21,7,-7,-1,1]
assert raw<1
margin=min(1-raw,(1-r*r)**7,c.inverse_bound(p,r)[0])
assert margin>0
old=c.theta_margin
c.theta_margin=lambda b,r0: margin if b==7 and r0==r else old(b,r0)
a,audit=c.anchor(8,r,history)
q=[comb(9,i)*(-1)**i for i in range(10)];q[1]+=1
assert c.schur_status(q,R)==-1
assert a==F(42371,10**6)
print("rank8 anchor",a,"audit",audit,"raw",raw)
