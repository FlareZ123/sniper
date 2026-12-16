#!/usr/bin/env python3
"""Exact rational certificate for uniform high-rho five-vertex path stability.
Requires Python 3 and SymPy. All sign tests use integer/Fraction arithmetic.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import reduce
from itertools import combinations, product
import sympy as s

# Abstract H4 coefficient dictionaries (unit diagonal before scaling).
cs=[defaultdict(list) for _ in range(6)]
for i in range(1,32):
    cs[i.bit_count()][tuple((i>>j)&1 for j in range(5))].append((1, () if i.bit_count()==1 else (i,)))
def mul(L,R):
    out=defaultdict(list)
    for e,x in L.items():
        for f,y in R.items():
            g=tuple(a+b for a,b in zip(e,f))
            out[g].extend((a*b,tuple(sorted(v+w))) for a,v in x for b,w in y)
    return out
H=defaultdict(lambda:defaultdict(int))
for k,*args in [(1,1,2,3,4),(-1,3,3,4),(-1,1,1,4,4),(2,1,4,5),(-1,1,2,2,5),(1,2,3,5),(-1,5,5)]:
    for e,terms in reduce(mul,(cs[j] for j in args)).items():
        for v,t in terms: H[e][t]+=k*v
H={e:{t:k for t,k in K.items() if k} for e,K in H.items()}
H={e:K for e,K in H.items() if K}
assert len(H)==291
# Normalize A=c^2*a, t=c^2*b, z=c*u.
c,q,a,b,u=s.symbols('c q a b u'); r=1-c
B=s.Matrix([[1,r,q,q,0],[r,1,0,1,1],[c*c*a,0,1,r,r],[c*u,c*u,r,1,r],[0,c*c*b,r,r,1]])
m={i:s.Poly(B.extract(S,S).det(),c,q,a,b,u) for i in range(1,32) for S in [[j for j in range(5) if i>>j&1]]}
# Check the three constraint identities used to map to the limiting polytope.
assert m[23].as_expr().expand()==(c*c*((1+r)**2-(r*r+q)*a-(1+r*r*q)*b+c*c*q*a*b)).expand()
assert m[31].as_expr().expand()==(c**3*((1+r)*(1+2*r)-(2*r*r+q-q*u)*a-(1+2*r*r*q-q*u)*b-(1+q)*u-(2*r-1)*c*q*a*b)).expand()
assert m[14].as_expr().expand()==(c*(1+r-u)).expand()
assert m[7].as_expr().expand()==(c*(1+r)-c*c*q*a).expand()
assert m[19].as_expr().expand()==(c*(1+r)-c*c*b).expand()
# Remove every common abstract principal minor factor and c-adic valuation.
leading=[]; errors=[]
for e,K in H.items():
    fac=reduce(lambda x,y:x&y,(Counter(v) for v in K))
    C=s.Poly(0,c,q,a,b,u)
    for v,k in K.items():
        f=s.Poly(k,c,q,a,b,u)
        for i in (Counter(v)-fac).elements(): f*=m[i]
        C+=f
    assert not C.is_zero
    d=min(ij[0] for ij,k in C.terms())
    p=s.Poly.from_dict({ij[1:]:k for ij,k in C.terms() if ij[0]==d},q,a,b,u).as_expr()
    assert s.Poly(p,a,b).total_degree()<=1
    leading.append(p)
    rem=sum(F(abs(int(k))*5**(ia+ib)*2**iu,100**(ic-d-1))
            for (ic,iq,ia,ib,iu),k in C.terms() if ic>d)
    deriv=sum(abs(int(k))*2**iu for w in (a,b) for (iq,iu),k in s.Poly(s.diff(p,w),q,u).terms())
    errors.append(rem+100*deriv)
assert len(set(leading))==109
assert max(errors)==F(41825370016291,2500000000)
assert max(errors)<16731
# Exact leading polynomial lower bound on limiting polytope:
# a,b>=0; (1+q)(a+b)<=4;
# (2+q-q*u)a+(1+2*q-q*u)b <= 6-(1+q)*u.
# q in [0,1], u in [0,2]. Outer linear polygon on every small q,u box.
ps=sorted(set(leading),key=str)
polys=[]
for p in ps:
    polys.append([[(int(k),*ij) for ij,k in s.Poly(t,q,u).terms()]
                  for t in (p.subs({a:0,b:0}),s.diff(p,a),s.diff(p,b))])
D=max(i+j for p in polys for t in p for k,i,j in t)
assert D==4
N=32; den=N**D
def lb(t,i,j):
    return sum(k*(i if k>0 else i+1)**x*(j if k>0 else j+1)**y*N**(D-x-y) for k,x,y in t)
mn=F(10**9); checks=0
for i,j in product(range(N),range(2*N)):
    # Each inequality written A*a+B*b<=C with integer entries.
    am=min(2*N*N+x*(N-y) for x,y in product([i,i+1],[j,j+1]))
    bm=N*N+i*(2*N-j-1)
    ineqs=[(-1,0,0),(0,-1,0),(N+i,N+i,4*N),(am,bm,6*N*N-(N+i)*j)]
    vertices=[]
    for (x,y,z),(X,Y,Z) in combinations(ineqs,2):
        d=x*Y-y*X
        if not d:continue
        aa,bb=z*Y-y*Z,x*Z-z*X
        if d<0:aa,bb,d=-aa,-bb,-d
        if any(A*aa+B*bb>C*d for A,B,C in ineqs):continue
        vertices.append((aa,bb,d))
    assert vertices
    for p in polys:
        p0,pa,pb=[lb(t,i,j) for t in p]
        for aa,bb,d in vertices:
            val=p0*d+pa*aa+pb*bb
            assert val>=d*den
            checks+=1
            if val*mn.denominator<mn.numerator*d*den:mn=F(val,d*den)
assert mn==1
print('PASS: 291 coefficients, 109 distinct limiting polynomials,',checks,'exact vertex checks; lower bound',mn)
print('Maximum error constant:',max(errors),'< 16731; strict positivity for 0<c<=1/16731.')
