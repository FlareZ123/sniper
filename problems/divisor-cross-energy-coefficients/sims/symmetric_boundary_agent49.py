#!/usr/bin/env python3
"""Exact Bernstein certificate for the symmetric five-term divisor family.
Requires Python 3 and SymPy; all decisions use integers/rationals.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, lcm, prod
import sympy as S

s,x,v,r,z = S.symbols('s x v r z')
p=(1-s)**2+4*s*x*x
q=(1-s)**2+4*s*s*v*v+4*s*(1-s)*x*v
R=sum(comb(4,j)*comb(2,k)*(2*s*v)**(4-j)*(1-s)**j*s**k*S.chebyshevt(4+2*k-j,x) for j in range(5) for k in range(3))
F=S.cancel((2*(q-4*p)**3+27*p*q*q+27*R)/(8*s)).expand()
assert S.Poly(F,s,x,v).total_degree() > 0
assert S.expand(F.subs({x:0,v:0}))==0
assert S.expand(F.subs({x:1,v:1}))==0

def lines(dims, axis):
    stride=prod(dims[axis+1:]); n=dims[axis]
    for base in range(0,prod(dims),n*stride):
        for k in range(stride):
            yield [base+k+j*stride for j in range(n)]

def controls(poly, variables, box):
    """Integer controls scaled by a common strictly positive denominator."""
    P=S.Poly(poly,*variables)
    degrees=tuple(max(0,int(P.degree(y))) for y in variables)
    dims=tuple(d+1 for d in degrees)
    coeff=P.as_dict()
    vals=[Q(coeff.get(ind,0)) for ind in product(*(range(d) for d in dims))]
    den=lcm(*(a.denominator for a in vals)); vals=[int(a*den) for a in vals]
    for axis,(d,(lo,hi)) in enumerate(zip(degrees,box)):
        M=[[sum((Q(comb(j,k)*comb(m,k),comb(d,k))*lo**(m-k)*(hi-lo)**k for k in range(min(j,m)+1)),Q(0)) for m in range(d+1)] for j in range(d+1)]
        den=lcm(*(a.denominator for row in M for a in row)); M=[[int(a*den) for a in row] for row in M]
        for inds in lines(dims,axis):
            old=[vals[i] for i in inds]
            for i,row in zip(inds,M): vals[i]=sum(a*b for a,b in zip(row,old))
    return dims,vals

def bisect(dims,vals,axis):
    """Midpoint de Casteljau; both children scaled by 2**degree."""
    d=dims[axis]-1; left=vals.copy(); right=vals.copy()
    for inds in lines(dims,axis):
        old=[vals[i] for i in inds]
        left[inds[0]]=old[0]<<d; right[inds[-1]]=old[-1]<<d
        for k in range(1,d+1):
            old=[a+b for a,b in zip(old,old[1:])]
            left[inds[k]]=old[0]<<(d-k); right[inds[d-k]]=old[-1]<<(d-k)
    return left,right

def certify(poly, variables, box, strict=False):
    # Prove poly <= 0 (strict < 0 if requested).
    dims,vals=controls(poly,variables,box)
    axes=[i for i,n in enumerate(dims) if n>1]
    stack=[(vals,0)]; leaves=0; maxdepth=0
    while stack:
        a,depth=stack.pop(); maxdepth=max(maxdepth,depth)
        if max(a)<0 or (not strict and max(a)==0):
            leaves+=1; continue
        assert min(a)<=0 and (not strict or min(a)<0), ('wrong sign',box,depth)
        assert depth<60 and axes, ('unresolved',box,depth)
        # Split the axis with greatest current Bernstein adjacent variation.
        axis=max(axes,key=lambda j:max(abs(a[b]-a[c]) for inds in lines(dims,j) for b,c in zip(inds,inds[1:])))
        L,R=bisect(dims,a,axis); stack.append((L,depth+1));stack.append((R,depth+1))
    return leaves,maxdepth

lo=(Q(11,50),Q(111,500)); mid=(lo[1],Q(183,500)); hi=(mid[1],Q(367,1000)); band=(lo[0],hi[1]); delta=Q(1,16)
low_patch=(Q(3,10),Q(11,20)); high_patch=(Q(7,100),Q(3,20)); edge=(Q(19,20),Q(1))

# Removable zero at the origin: cover its square by three radial sectors.
for X,V,Z in [(r,r*z,(Q(-1),Q(1))),(r*z,r,(Q(0),Q(1))),(r*z,-r,(Q(0),Q(1)))]:
    G=S.cancel(F.subs({x:X,v:V},simultaneous=True)/r**2).expand()
    print('origin',certify(G,(s,r,z),(band,(Q(0),delta),Z),True),flush=True)
# Removable zero at (1,1): two inward radial sectors.
for X,V in [(1-r,1-r*z),(1-r*z,1-r)]:
    G=S.cancel(F.subs({x:X,v:V},simultaneous=True)/r).expand()
    print('corner',certify(G,(s,r,z),(band,(Q(0),delta),(Q(0),Q(1))),True),flush=True)

def inside(a,b): return b[0]<=a[0] and a[1]<=b[1]
def bulk(B,patch):
    xs={Q(0),delta,1-delta,Q(1)}; vs={Q(-1),-delta,delta,1-delta,Q(1)}
    if patch: xs.update(patch);vs.update(edge)
    xs=sorted(xs);vs=sorted(vs); L=0; D=0; N=0
    for X,V in product(zip(xs,xs[1:]),zip(vs,vs[1:])):
        if inside(X,(Q(0),delta)) and inside(V,(-delta,delta)):continue
        if inside(X,(1-delta,Q(1))) and inside(V,(1-delta,Q(1))):continue
        if patch and inside(X,patch) and inside(V,edge):continue
        l,d=certify(F,(s,x,v),(B,X,V),True);L+=l;D=max(D,d);N+=1
    print('bulk',B,'boxes',N,'leaves',L,'depth',D,flush=True)

bulk(lo,low_patch);bulk(mid,None);bulk(hi,high_patch)

# In each exceptional patch the worst v is exactly 1; the boundary slice
# is strictly concave in x and strictly monotone in s, in opposite senses.
for B,X,sgn in [(lo,low_patch,1),(hi,high_patch,-1)]:
    print('patch dv',certify(-S.diff(F,v),(s,x,v),(B,X,edge),True),flush=True)
    G=F.subs(v,1)
    print('patch ds',certify(sgn*S.diff(G,s),(s,x),(B,X),True),flush=True)
    print('patch dxx',certify(S.diff(G,x,2),(s,x),(B,X),True),flush=True)
    for a in X:
        print('patch x endpoint',certify(G.subs(x,a),(s,),(B,),True),flush=True)
    safe=B[1] if sgn==1 else B[0]
    print('safe endpoint',certify(G.subs(s,safe),(x,),(X,),True),flush=True)

# Fixed rational phase witnesses exclude all remaining s>0 outside bands.
for B,a in [((Q(0),lo[0]),Q(5,12)),((hi[1],Q(1)),Q(11,100))]:
    print('excluded',B,certify(-F.subs({x:a,v:1}),(s,),(B,),True),flush=True)
# Narrow rational root brackets. No floating root solver is involved.
for a,b,X,witness in [
    (Q(221921,1000000),Q(221920,1000000),low_patch,Q(413355,1000000)),
    (Q(366664,1000000),Q(366665,1000000),high_patch,Q(109288,1000000)),
]:
    print('narrow safe',a,certify(F.subs({s:a,v:1}),(x,),(X,),True),flush=True)
    assert F.subs({s:b,x:witness,v:1})>0
    print('narrow unsafe',b,'at',witness,flush=True)
print('PASS: sharp one-parameter classification by two unique critical roots',flush=True)
