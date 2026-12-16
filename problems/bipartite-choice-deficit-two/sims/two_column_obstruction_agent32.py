"""Exact rational obstruction to Agent31's U=2 H, not to the conjecture."""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod
L=F(1024,343)
a=list(map(F,['3/16','3/8','3/8','1/16']))
u=list(map(F,['0','1/2','1/2','0']))
v=list(map(F,['3/4','1/8','1/8','0']))
R=[1-a[i]-u[i]-v[i] for i in range(4)]
assert sum(a)==sum(u)==sum(v)==1 and min(R)>=0
pairs=list(combinations(range(4),2))
rem={p:tuple(i for i in range(4) if i not in p) for p in pairs}
q=[F(1,2)-L*x+x/(1-x) for x in a]
c=[1 if all(q[j]+q[k]>=0 for j,k in pairs if i not in (j,k))
   else F(5,1029) for i in range(4)]
assert c==[F(5,1029),1,1,F(5,1029)]
h=[F(0)]*5
t=sum(a)
for i,j in pairs:
    k,l=rem[i,j]; Q=max(0,L*(a[k]+a[l])-1)
    h[0]+=(u[i]*v[j]+v[i]*u[j])*(a[k]*a[l]+a[k]*R[l]+a[l]*R[k]-Q*R[k]*R[l])
    h[2]+=(1-L*t)*u[i]*u[j]*v[k]*v[l]
    for m,k in [rem[i,j],rem[i,j][::-1]]:
        Q=max(0,L*(a[i]+a[j]+a[k])-1)
        h[1]+=(u[i]*u[j]*v[m]+v[i]*v[j]*u[m])*(a[k]-Q*R[k])
for m in range(4):
    idx=[i for i in range(4) if i!=m]
    h[3]+=(1-L*(t-a[m]))*(v[m]*prod(u[i] for i in idx)+u[m]*prod(v[i] for i in idx))
    h[4]+=c[m]*u[m]*v[m]*prod(a[i] for i in idx)
assert h==[F(625,2048),-F(3393,10976),0,0,F(9,16384)]
assert sum(h)==-F(19129,5619712)
# Actual no-internal-edge, independent-raw-unary fiber.
# Enumerate ALL minimal edge/unary covers of the 6 vertices directly.
options=[]
for i in range(4):
    for w,vs,mark in [(a[i],{i},True),(R[i],{i},False),
                      (u[i],{i,4},False),(v[i],{i,5},False)]:
        if w: options.append((w,vs,mark))
nf=freeze=F(0)
for mask in range(1<<len(options)):
    T=[x for j,x in enumerate(options) if mask>>j&1]
    deg=[sum(i in x[1] for x in T) for i in range(6)]
    if not all(deg) or any(all(deg[i]>1 for i in x[1]) for x in T):continue
    w=prod(x[0] for x in T)
    z=F(0)
    if not any(x[2] for x in T):
        for i in range(4):
            # A noneligible marked row is a unary or a leaf of a multi-edge star.
            inc=[x for x in T if i in x[1]]
            if len(inc)==1 and (len(inc[0][1])==1 or
                  any(deg[j]>1 for j in inc[0][1] if j!=i)):
                z+=a[i]
    P=w*(1-L*z)
    if any(sum(i in x[1] and bool(x[1]&{4,5}) for x in T)==2 for i in range(4)):
        freeze+=P
    else:nf+=P
assert (nf,freeze,nf+freeze)==(-F(23,10976),F(3,256),F(845,87808))
# Deletion reserve: other high mark h has R_h=0 and no internal edges incident.
new=F(0)
for i,higher in [(1,2),(2,1)]:
    j,k=rem[tuple(sorted((i,higher)))]
    D=a[higher]*(a[j]*a[k]+a[j]*R[k]+a[k]*R[j])
    assert D==F(147,2048)
    new+=u[i]*v[i]*D
assert new==F(147,16384)
assert sum(h)-h[4]+new==F(28205,5619712)
print("H",sum(h),"actual P",nf+freeze,"repaired lower bound",sum(h)-h[4]+new)
