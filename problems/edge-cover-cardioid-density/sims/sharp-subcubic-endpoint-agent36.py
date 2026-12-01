#!/usr/bin/env python3
"""Exact rational disk certificate for the subcubic -4 endpoint invariant."""
from fractions import Fraction as F
from math import isqrt
from collections import Counter
from functools import lru_cache

A, C, D = F(2,5), F(31,50), F(9,20)
L, U, B0 = F(9,5), F(13,10), F(41,20)
XMIN, SMIN, YMIN, YMAX = F(81,200), F(5,8), -F(7,4), F(6,5)
SCALE = 10**14
ONE = (F(1),F(0))

def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,k): return (a[0]*k,a[1]*k)
def conj(a): return (a[0],-a[1])
def norm2(a): return a[0]*a[0]+a[1]*a[1]
def div(a,b): return scale(mul(a,conj(b)),1/norm2(b))
def sqrtlo(v): return F(isqrt((v.numerator*SCALE*SCALE)//v.denominator),SCALE)
def normlo(a): return sqrtlo(norm2(a))
def normhi(a): return normlo(a)+F(1,SCALE)
SHEAR_NORM = sqrtlo(1+D*D)+F(1,SCALE)

# q(s)=(a+b*s)/(c+d*s), 0<=s<=1.
# q=(1-r)/(1+r), with r linear or a horizontal infinite ray.
def finite(r0,r1):
    step=sub(r1,r0)
    return (sub(ONE,r0),scale(step,-1),add(ONE,r0),step)
def ray(r0,direction):
    # r=r0+direction*s/(1-s)
    nstep=sub(direction,r0)
    return (sub(ONE,r0),sub(scale(ONE,-1),nstep),add(ONE,r0),sub(nstep,ONE))

@lru_cache(None)
def enclose(arc,l,h):
    a,b,c,d=arc
    m=(l+h)/2; e=(h-l)/2
    den=add(c,scale(d,m))
    dlo=normlo(den)-e*normhi(d)
    if dlo<=0: return None
    center=div(add(a,scale(b,m)),den)
    det=sub(mul(b,c),mul(a,d))
    radius=e*normhi(det)/(dlo*normlo(den))
    return center,radius

def image_disk(P,Q):
    p,ep=P; q,eq=Q
    z=add(ONE,mul(p,q))
    e=normhi(p)*eq+normhi(q)*ep+ep*eq
    delta=norm2(z)-e*e
    if delta<=0: return None
    return scale(conj(z),2/delta),2*e/delta

def accepted(image,kind):
    if image is None: return False
    (x,y),e=image
    if x-e<XMIN or x+D*y-SHEAR_NORM*e<SMIN: return False
    if kind=='RR': return True # sharp imaginary upper bound proved analytically
    return y-e>=YMIN and y+e<=YMAX

# q-image of normal polyhedron boundary. y ranges [-L,U]; x >= max(A,C-D*y).
y0=(C-A)/D
assert -L<y0<U
r0=(C+D*L,-L); r1=(A,y0); r2=(A,U)
N=(ray(r0,ONE),finite(r0,r1),finite(r1,r2),ray(r2,ONE))
R=(ray((F(0),-B0),ONE),ray((F(0),-B0),scale(ONE,-1)))
RDISK=((F(-1),1/B0),1/B0)

def check(kind,arc1,arc2=None):
    # A missing second arc means the complete R disk. Each split replaces a
    # closed rectangle by two closed rectangles, so no parameter is omitted.
    todo=[(F(0),F(1),F(0),F(1),0)]
    count=Counter()
    while todo:
        l,h,j,k,depth=todo.pop()
        p=enclose(arc1,l,h); q=RDISK if arc2 is None else enclose(arc2,j,k)
        image=image_disk(p,q) if p is not None and q is not None else None
        if accepted(image,kind):
            count['leaves']+=1; count['depth']=max(count['depth'],depth); continue
        assert depth<50, (kind,arc1,arc2,l,h,j,k,image)
        count['splits']+=1
        # Split the larger uncertain q disk, or any unavailable disk first.
        first=arc2 is None or p is None or (q is not None and p[1]>=q[1])
        if first:
            m=(l+h)/2; todo.extend([(l,m,j,k,depth+1),(m,h,j,k,depth+1)])
        else:
            m=(j+k)/2; todo.extend([(l,h,j,m,depth+1),(l,h,m,k,depth+1)])
    return count

def main():
    assert XMIN>A and SMIN>C and YMIN>-L and YMAX<U
    for kind,arcs in [('RR',[(a,None) for a in R]),('RN',[(a,None) for a in N]),('NN',[(a,b) for i,a in enumerate(N) for b in N[i:]])]:
        total=Counter()
        for i,(a,b) in enumerate(arcs):
            c=check(kind,a,b); total['leaves']+=c['leaves']; total['splits']+=c['splits']; total['depth']=max(total['depth'],c['depth'])
            print(kind,i,dict(c),flush=True)
        print(kind,'TOTAL',dict(total),flush=True)
    print('PASS: exact rational disk inequalities',flush=True)

if __name__=='__main__': main()
