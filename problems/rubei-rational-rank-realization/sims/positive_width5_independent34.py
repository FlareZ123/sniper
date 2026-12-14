"""Independent exact audit of the frozen Agent146 five-by-five construction.

No author checker is imported. Fractions and forward interval differentiation
evaluate the literal product expression on the full continuum parameter box.
"""
from fractions import Fraction as F
from pathlib import Path
import json

class I:
    def __init__(self,a,b=None): self.a=F(a); self.b=F(a if b is None else b)
    def __add__(self,o):
        o=iv(o); return I(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self): return I(-self.b,-self.a)
    def __sub__(self,o): return self+-iv(o)
    def __rsub__(self,o): return iv(o)+-self
    def __mul__(self,o):
        o=iv(o); z=[self.a*o.a,self.a*o.b,self.b*o.a,self.b*o.b]; return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=iv(o); assert o.a*o.b>0; return self*I(1/o.b,1/o.a)
    def __rtruediv__(self,o): return iv(o)/self
    def data(self): return [str(self.a),str(self.b)]
def iv(x): return x if isinstance(x,I) else I(x)

class AD:
    def __init__(self,v,g=None): self.v=iv(v); self.g={} if g is None else g
    def __add__(self,o):
        o=ad(o); keys=self.g.keys()|o.g.keys()
        return AD(self.v+o.v,{k:self.g.get(k,I(0))+o.g.get(k,I(0)) for k in keys})
    __radd__=__add__
    def __neg__(self): return AD(-self.v,{k:-v for k,v in self.g.items()})
    def __sub__(self,o): return self+-ad(o)
    def __rsub__(self,o): return ad(o)+-self
    def __mul__(self,o):
        o=ad(o); keys=self.g.keys()|o.g.keys()
        return AD(self.v*o.v,{k:self.g.get(k,I(0))*o.v+self.v*o.g.get(k,I(0)) for k in keys})
    __rmul__=__mul__
def ad(x): return x if isinstance(x,AD) else AD(x)

eps=F(1,1000)
spec={}
def group(prefix,bases,signs):
    out=[]
    for j,(base,sign) in enumerate(zip(bases,signs),1):
        base=F(base); name=f'{prefix}{j}'; spec[name]=(base,sign)
        value=I(base-eps,base) if sign<0 else I(base,base+eps)
        out.append(AD(value,{name:I(1)}))
    return out
a=group('a',[1,2,3],[-1,1,-1])
b=group('b',[-1,F(-1,2),F(-1,3)],[1,-1,1])
c=group('c',[0,F(-3,2),F(-8,3)],[-1,1,-1])
v=group('v',[1]*4,[1,1,1,-1])
u=group('u',[1]*4,[-1,1,-1,1])
t=AD(I(F(141,100),F(71,50)))
lam=[F(7,6),F(-8,3),F(3,2)]
C=[F(0),F(-3,2),F(-8,3)]
w=[lam[j]*(C[j]*t-1) for j in range(3)]
P=[t*a[j]-v[0]*u[j+1] for j in range(3)]
Q=[t*b[j]-v[j+1]*u[0] for j in range(3)]
D=[t*c[j]-v[j+1]*u[j+1] for j in range(3)]
H=AD(0)
for j in range(3):
    summand=-w[j]*P[j]*Q[j]
    for k in range(3):
        if k!=j: summand=summand*D[k]
    H=H+summand
bounds={name:(sign*H.g[name]).data() for name,(_,sign) in spec.items()}
assert len(bounds)==17
assert all(F(ab[0])>4 for ab in bounds.values()),bounds

# Independent symbolic checks are only for exact identities; interval positivity
# above is evaluated directly from the product expression, without sampling.
import sympy as sp
z=sp.symbols('z')
A=[sp.Rational(1),sp.Rational(2),sp.Rational(3)]
B=[sp.Rational(-1),sp.Rational(-1,2),sp.Rational(-1,3)]
CC=[sp.Rational(0),sp.Rational(-3,2),sp.Rational(-8,3)]
LL=[sp.Rational(7,6),sp.Rational(-8,3),sp.Rational(3,2)]
assert sum(LL)==0 and sum(LL[j]*CC[j] for j in range(3))==0
PP=[z*x-1 for x in A]; QQ=[z*x-1 for x in B]; DD=[z*x-1 for x in CC]
Hbase=-sum(LL[j]*(CC[j]*z-1)*PP[j]*QQ[j]*sp.prod(DD[k] for k in range(3) if k!=j) for j in range(3))
assert sp.expand(Hbase)==0
elim=sp.expand(PP[0]*QQ[0]*DD[1]-PP[1]*QQ[1]*DD[0])
assert sp.expand(elim-sp.Rational(3,2)*z*(z*z-2))==0

def R(q):
    return [[q,1,1,1,1],[1,2/q,1,2,3],[1,-1,0,-q-1,-2*q-2],
            [1,F(-1,2),(q-1)/2,F(-3,2),-(q+5)/2],
            [1,F(-1,3),(2*q-2)/3,(q-5)/3,F(-8,3)]]

L=[[1414,999,1000,999,1000],
   [1000,F(35343,25),999,2000,2999],
   [1000,-1000,-1,F(-60368,25),F(-241447,50)],
   [1000,-501,F(20661,100),-1500,F(-320761,100)],
   [999,F(-1000,3),F(41347,150),F(-29894,25),F(-8003,3)]]
L=[[F(x) for x in row] for row in L]

basebox=[[I(F(141,100),F(71,50)),I(1-eps,1),I(1,1+eps),I(1-eps,1),I(1,1+eps)],
         [I(1,1+eps),I(-10,10),I(1-eps,1),I(2,2+eps),I(3-eps,3)],
         [I(1,1+eps),I(-1,-1+eps),I(-eps,0),I(-10,10),I(-10,10)],
         [I(1,1+eps),I(F(-1,2)-eps,F(-1,2)),I(-10,10),I(F(-3,2),F(-3,2)+eps),I(-10,10)],
         [I(1-eps,1),I(F(-1,3),F(-1,3)+eps),I(-10,10),I(-10,10),I(F(-8,3)-eps,F(-8,3))]]
assert sum(x.b-x.a==eps for row in basebox for x in row)==17
assert all(x.a<x.b for row in basebox for x in row)
for i in range(5):
    for j in range(5):
        assert basebox[i][j].a<=L[i][j]/1000
        assert (L[i][j]+1)/1000<=basebox[i][j].b

rootlo=F(141421,100000); roothi=F(70711,50000)
assert rootlo*rootlo<2<roothi*roothi
realinterval=R(I(rootlo,roothi))
for i in range(5):
    for j in range(5):
        entry=1000*iv(realinterval[i][j])
        assert L[i][j]<=entry.a<=entry.b<=L[i][j]+1,(i,j,entry.data())
q=F(7071,5000)
RQ=[[F(x) for x in row] for row in R(q)]
for i in range(5):
    for j in range(5): assert L[i][j]<=1000*RQ[i][j]<=L[i][j]+1,(i,j)
for j in range(5):
    assert RQ[3][j]==-RQ[0][j]/2+q*RQ[1][j]/2+RQ[2][j]
    assert RQ[4][j]==-2*RQ[0][j]/3+2*q*RQ[1][j]/3+RQ[2][j]
QS=sp.Matrix([[sp.Rational(x.numerator,x.denominator) if isinstance(x,F) else x for x in row] for row in RQ])
assert QS[:3,:3].det()==sp.Rational(-959,35355000)
assert QS.rank()==3

# Real witness identities use the quadratic relation, not numerical roots.
RS=sp.Matrix(R(z))
rem=lambda x: sp.rem(sp.together(x).as_numer_denom()[0],z*z-2,z)
for j in range(5): assert rem(RS[2,j]-(1+z)*(RS[0,j]-RS[1,j]))==0
for j in range(5):
    assert sp.cancel(RS[3,j]+RS[0,j]/2-z*RS[1,j]/2-RS[2,j])==0
    assert sp.cancel(RS[4,j]+2*RS[0,j]/3-2*z*RS[1,j]/3-RS[2,j])==0
assert sp.cancel(RS[:2,:2].det())==1

report={'source_proof_blob':'da946933e4da9b9c3b9595620216b04acb657caf',
        'source_unit_width_blob':'33a65e6a73812a46671a6eba57054c5b80fbba4a',
        'signed_derivative_intervals':bounds,
        'minimum_signed_lower_bound':str(min(F(x[0]) for x in bounds.values())),
        'all_signed_derivatives_strictly_greater_than_four':True,
        'seventeen_narrow_entries':True,'H_base_identically_zero':True,
        'elimination_polynomial':'3*t*(t^2-2)/2',
        'all_25_unit_intervals_inside_scaled_original':True,
        'all_25_real_witness_interval_enclosures_pass':True,
        'all_25_rational_witness_memberships_pass':True,
        'rational_witness_unscaled_three_minor':'-959/35355000',
        'rational_witness_rank':3,'real_witness_quadratic_factorization':True,
        'real_witness_unscaled_two_minor':1}
out=Path(__file__).with_name('positive_width5_independent34_report.json')
out.write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
