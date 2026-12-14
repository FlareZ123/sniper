#!/usr/bin/env python3
"""Independent exact support for Agent133's five-dimensional analytic review.

No author code is read or imported.  Seventeen coefficients are derived
explicitly from the theta polynomial; interval computations cover full boxes.
"""
from fractions import Fraction as F
from dataclasses import dataclass
from functools import reduce
from operator import mul
from pathlib import Path
import json

@dataclass(frozen=True)
class I:
    lo: F
    hi: F
    def __post_init__(self):
        object.__setattr__(self,'lo',F(self.lo))
        object.__setattr__(self,'hi',F(self.hi))
        assert self.lo <= self.hi
    @staticmethod
    def lift(x): return x if isinstance(x,I) else I(x,x)
    def __add__(self,x):
        x=self.lift(x); return I(self.lo+x.lo,self.hi+x.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,x): return self+-self.lift(x)
    def __rsub__(self,x): return self.lift(x)+-self
    def __mul__(self,x):
        x=self.lift(x); p=[a*b for a in (self.lo,self.hi) for b in (x.lo,x.hi)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def reciprocal(self):
        assert self.hi<0 or self.lo>0
        return I(1/self.hi,1/self.lo)
    def __truediv__(self,x): return self*self.lift(x).reciprocal()
    def __rtruediv__(self,x): return self.lift(x)*self.reciprocal()
    def contains(self,x): return self.lo<=x<=self.hi
    def encode(self): return [str(self.lo),str(self.hi)]

def prod(xs): return reduce(mul,xs,1)
E=F(1,1000); T=I(F(141,100),F(71,50)); K=I(-10,10)
A=list(map(F,[1,2,3])); B=[F(-1),F(-1,2),F(-1,3)]
C=[F(0),F(-3,2),F(-8,3)]; lam=[F(7,6),F(-8,3),F(3,2)]
assert all(a*b==-1 and c==-a-b for a,b,c in zip(A,B,C))
assert sum(lam)==sum(l*c for l,c in zip(lam,C))==0
base={'a':A,'b':B,'c':C,'v':[F(1)]*4,'u':[F(1)]*4}
sign={'a':[-1,1,-1],'b':[1,-1,1],'c':[-1,1,-1],
      'v':[1,1,1,-1],'u':[-1,1,-1,1]}
V={g:[I(min(x,x+s*E),max(x,x+s*E)) for x,s in zip(base[g],sign[g])]
   for g in base}
a,b,c,v,u=(V[g] for g in ('a','b','c','v','u'))
P=[T*a[j]-v[0]*u[j+1] for j in range(3)]
Q=[T*b[j]-v[j+1]*u[0] for j in range(3)]
D=[T*c[j]-v[j+1]*u[j+1] for j in range(3)]
w=[lam[j]*(C[j]*T-1) for j in range(3)]
Dh=[prod(D[k] for k in range(3) if k!=j) for j in range(3)]
# E_j is the sum of the two terms in which D_j occurs in the product.
Ej=[sum(w[l]*P[l]*Q[l]*prod(D[k] for k in range(3) if k!=l and k!=j)
        for l in range(3) if l!=j) for j in range(3)]
coeff={
 'a':[-w[j]*T*Q[j]*Dh[j] for j in range(3)],
 'b':[-w[j]*T*P[j]*Dh[j] for j in range(3)],
 'c':[-T*Ej[j] for j in range(3)],
 'v':[sum(w[j]*u[j+1]*Q[j]*Dh[j] for j in range(3))]+
     [w[j]*P[j]*u[0]*Dh[j]+u[j+1]*Ej[j] for j in range(3)],
 'u':[sum(w[j]*v[j+1]*P[j]*Dh[j] for j in range(3))]+
     [w[j]*v[0]*Q[j]*Dh[j]+v[j+1]*Ej[j] for j in range(3)],
}
signed={f'{g}{j+1}':sign[g][j]*coeff[g][j] for g in coeff for j in range(len(coeff[g]))}
assert len(signed)==17
assert all(x.lo>4 for x in signed.values()),signed

def pmul(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): out[i+j]+=x*y
    return out
def padd(p,q):
    out=[F(0)]*max(len(p),len(q))
    for i,x in enumerate(p):out[i]+=x
    for i,x in enumerate(q):out[i]+=x
    return out
pj=[[-F(1),a] for a in A]; qj=[[-F(1),b] for b in B]; dj=[[-F(1),c] for c in C]
h=[F(0)]
for j in range(3):
    term=reduce(pmul,[dj[j],pj[j],qj[j]]+[dj[k] for k in range(3) if k!=j],[F(1)])
    h=padd(h,[-lam[j]*x for x in term])
assert all(x==0 for x in h)
cycle=padd(reduce(pmul,[pj[0],qj[0],dj[1]],[F(1)]),
           [-x for x in reduce(pmul,[pj[1],qj[1],dj[0]],[F(1)])])
assert cycle==[0,-3,0,F(3,2)]
assert T.lo**2<2<T.hi**2

box=[[K for _ in range(5)] for _ in range(5)]
box[0][0]=T
for i in range(4):box[0][i+1]=u[i];box[i+1][0]=v[i]
for j in range(3):
    box[1][j+2]=a[j];box[j+2][1]=b[j];box[j+2][j+2]=c[j]
assert sum(x.hi-x.lo==E for row in box for x in row)==17
assert sum(x.hi-x.lo==20 for row in box for x in row)==7
assert all(x.lo<x.hi for row in box for x in row)

def R(q):
    return [[q,1,1,1,1],[1,2/q,1,2,3],
            [1,-1,0,-q-1,-2*q-2],
            [1,F(-1,2),(q-1)/2,F(-3,2),-(q+5)/2],
            [1,F(-1,3),(2*q-2)/3,(q-5)/3,F(-8,3)]]

def minor3(M):
    a,b,c=M[0][:3];d,e,f=M[1][:3];g,h,i=M[2][:3]
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def check_rational(q):
    M=[[F(x) for x in row] for row in R(q)]
    assert all(box[i][j].contains(M[i][j]) for i in range(5) for j in range(5))
    assert all(M[3][j]==-M[0][j]/2+q*M[1][j]/2+M[2][j] for j in range(5))
    assert all(M[4][j]==-2*M[0][j]/3+2*q*M[1][j]/3+M[2][j] for j in range(5))
    assert minor3(M)==q-2/q!=0
    # Independent check of the full scaled Schur decomposition (14).
    pp=[q*a-1 for a in A];qq=[q*b-1 for b in B]
    for i in range(4):
        for j in range(4):
            outer=([1]+qq)[i]*([1]+pp)[j]
            correction=q*q-2 if i and j else 0
            assert q*M[i+1][j+1]-1==outer+correction
    return M

original_q=F(141,100); original_M=check_rational(original_q)
assert minor3(original_M)==F(-119,14100)
# The seven free-coordinate bounds hold uniformly, including the two witnesses.
rt=R(T)
broad={}
for i in range(5):
    for j in range(5):
        if box[i][j]==K:
            z=I.lift(rt[i][j]);assert -10<z.lo<=z.hi<10
            broad[f'{i},{j}']=z

# Literal lower endpoints from the separate unit-width manuscript.
L=[[F(1414),F(999),F(1000),F(999),F(1000)],
   [F(1000),F(35343,25),F(999),F(2000),F(2999)],
   [F(1000),F(-1000),F(-1),F(-60368,25),F(-241447,50)],
   [F(1000),F(-501),F(20661,100),F(-1500),F(-320761,100)],
   [F(999),F(-1000,3),F(41347,150),F(-29894,25),F(-8003,3)]]
unit=[[I(x,x+1) for x in row] for row in L]
small=[[I(x/1000,(x+1)/1000) for x in row] for row in L]
assert all(box[i][j].lo<=small[i][j].lo<small[i][j].hi<=box[i][j].hi
           for i in range(5) for j in range(5))
assert all(x.hi-x.lo==1 for row in unit for x in row)
assert all(x.hi-x.lo==E for row in small for x in row)

root_bracket=I(F(141421,100000),F(70711,50000))
assert root_bracket.lo**2<2<root_bracket.hi**2
real_enclosures=R(root_bracket)
for i in range(5):
    for j in range(5):
        z=1000*I.lift(real_enclosures[i][j])
        assert unit[i][j].lo<=z.lo<=z.hi<=unit[i][j].hi,(i,j,z,unit[i][j])
unit_q=F(7071,5000); unit_M=check_rational(unit_q)
assert all(unit[i][j].contains(1000*unit_M[i][j]) for i in range(5) for j in range(5))
assert minor3(unit_M)==F(-959,35355000)

# Real witness identities are independently checked in Q[s]/(s^2-2).
@dataclass(frozen=True)
class Q2:
    a:F
    b:F=F(0)
    def __post_init__(self):
        object.__setattr__(self,'a',F(self.a));object.__setattr__(self,'b',F(self.b))
    @staticmethod
    def lift(x):return x if isinstance(x,Q2) else Q2(x)
    def __add__(self,x):
        x=self.lift(x);return Q2(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return Q2(-self.a,-self.b)
    def __sub__(self,x):return self+-self.lift(x)
    def __rsub__(self,x):return self.lift(x)+-self
    def __mul__(self,x):
        x=self.lift(x);return Q2(self.a*x.a+2*self.b*x.b,self.a*x.b+self.b*x.a)
    __rmul__=__mul__
    def reciprocal(self):
        n=self.a*self.a-2*self.b*self.b;assert n
        return Q2(self.a/n,-self.b/n)
    def __truediv__(self,x):return self*self.lift(x).reciprocal()
    def __rtruediv__(self,x):return self.lift(x)*self.reciprocal()

s=Q2(0,1); real_M=[[Q2.lift(x) for x in row] for row in R(s)]
pp=[s*a-1 for a in A];qq=[s*b-1 for b in B]
assert real_M[1][1]==s
assert all(s*real_M[i+1][j+1]-1==Q2.lift(([1]+qq)[i]*([1]+pp)[j])
           for i in range(4) for j in range(4))
assert real_M[0][0]*real_M[1][1]-1==Q2(1)
assert all(real_M[1][j+2]==Q2(A[j]) and real_M[j+2][1]==Q2(B[j])
           and real_M[j+2][j+2]==Q2(C[j]) for j in range(3))

report={
 'reviewer':'Agent133; one persistent review identity',
 'theta_proof_blob':'da946933e4da9b9c3b9595620216b04acb657caf',
 'unit_width_proof_blob':'33a65e6a73812a46671a6eba57054c5b80fbba4a',
 'status':'PASS',
 'method':'exact rational interval enclosures and exact quadratic-field identities',
 'signed_theta_coefficients':{k:v.encode() for k,v in signed.items()},
 'smallest_lower_endpoint':str(min(x.lo for x in signed.values())),
 'smallest_lower_endpoint_parameter':min(signed,key=lambda k:signed[k].lo),
 'base_H_polynomial_low_to_high':[str(x) for x in h],
 'elimination_polynomial_low_to_high':[str(x) for x in cycle],
 'original_broad_bounds':{k:v.encode() for k,v in broad.items()},
 'unit_lower_endpoints':[[str(x) for x in row] for row in L],
 'all_25_normalized_unit_intervals_inside_original_box':True,
 'all_25_real_witness_interval_enclosures_pass':True,
 'all_25_rational_witness_memberships_pass':True,
 'real_scaled_schur_exact_rank_one_factorization':True,
 'real_anchor_minor_before_scaling':'1',
 'rational_two_row_dependencies_checked':True,
 'rational_three_minor_before_scaling':str(minor3(unit_M)),
 'unit_rational_witness':[[str(1000*x) for x in row] for row in unit_M],
}
script_dir=Path(__file__).resolve().parent
outdir=script_dir.parent/'im-results' if script_dir.name=='sims' else script_dir
out=outdir/'five_width133_report.json'
out.write_text(json.dumps(report,indent=2)+'\n')
print('PASS: all 17 theta signed coefficients exceed 4 on the full box.')
print('Minimum:',report['smallest_lower_endpoint_parameter'],report['smallest_lower_endpoint'])
print('PASS: both polynomial identities, all 25 subset inclusions and both unit-width witnesses.')
print('PASS: real Schur factorization, determinant-one anchor, rational row dependencies and minor',minor3(unit_M))
print('Report:',out)
