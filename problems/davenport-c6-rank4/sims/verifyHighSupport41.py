#!/usr/bin/env python3
"""Integer check of the two normal forms in high-support-rank-two-agent41.md.
No finite-field enumeration; independent of p (except stated characteristics).
"""
from itertools import combinations, product

labels=tuple(range(4,16))
rows=[sum(1<<j for j,t in enumerate(labels) if (t&w).bit_count()%2) for w in range(16)]
classes={}
for t in combinations(range(12),3):
    mask=sum(1<<i for i in t)
    classes.setdefault(min(mask^r for r in rows),[]).append(t)
assert len(classes)==116
assert sorted(map(len,classes.values())).count(1)==28
assert sorted(map(len,classes.values())).count(2)==72
assert sorted(map(len,classes.values())).count(3)==16

# t(a,a,b)=1, t(a,b,b)=-1, and t(a,a,a)=t(b,b,b)=0.
def rootT(u,v,w):
    a,b=u; c,d=v; e,f=w
    return a*c*f+a*d*e+b*c*e-a*d*f-b*c*f-b*d*e

def diagA(u,v,w): return u[0]*v[0]*w[0]
def diagB(u,v,w): return u[1]*v[1]*w[1]

def check(Y,T):
    assert all(sum(T(*(Y[i] for i in t)) for t in group)==0 for group in classes.values())

def signs(t,x):
    return [(-1 if t==-1 and i else 1)*(-1 if (x&i).bit_count()%2 else 1) for i in range(4)]

n=0
for t,x,y in product((-1,1),range(4),range(4)):
    for scales in product((-1,1),repeat=3):
        Y=[]
        for s,u,v in zip(scales,(x,y,x^y),((1,0),(0,1),(1,1))):
            Y.extend(tuple(s*e*w for w in v) for e in signs(t,u))
        check(Y,rootT); n+=1
assert n==256
print('root form:',n,'integer sign patterns satisfy all 116 classes')

# Normalize common difference to 1 and both a-axis cosets to {0,1}.
# For each axis independently choose six signs with product -1.
choices=[s for s in product((-1,1),repeat=6) if __import__('math').prod(s)==-1]
n=0
for a,b in product(choices,repeat=2):
    Y=[(a[0],0),(a[1],0),(0,b[0]),(0,b[1]),
       (a[2],0),(a[3],0),(0,b[2]),(0,b[3]),
       (0,0),(0,0),(a[4],b[4]),(a[5],b[5])]
    check(Y,diagA); check(Y,diagB); n+=1
assert n==1024
print('axis form:',n,'integer sign patterns satisfy all classes separately for both diagonal coefficients')
