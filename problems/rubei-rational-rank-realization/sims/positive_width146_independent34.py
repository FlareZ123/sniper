"""Independent exact arithmetic audit of A146, blob 6cd716967279067d5d8d9c40544572d1439a9bdd.

No author checker is imported. Interval enclosures cover the full continuum;
the radical witness is compared in Q(sqrt(10)), and the rational witness is
rank-reduced exactly. The paper review supplies telescoping and uniqueness.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from pathlib import Path
import json

@dataclass(frozen=True)
class I:
    lo: F
    hi: F
    def __init__(self, lo, hi=None):
        object.__setattr__(self, 'lo', F(lo))
        object.__setattr__(self, 'hi', F(lo if hi is None else hi))
        assert self.lo <= self.hi
    def __add__(self, other):
        b = other if isinstance(other, I) else I(other)
        return I(self.lo+b.lo, self.hi+b.hi)
    __radd__ = __add__
    def __neg__(self): return I(-self.hi, -self.lo)
    def __sub__(self, other): return self + -(other if isinstance(other, I) else I(other))
    def __rsub__(self, other): return I(other) + -self
    def __mul__(self, other):
        b = other if isinstance(other, I) else I(other)
        v = [self.lo*b.lo, self.lo*b.hi, self.hi*b.lo, self.hi*b.hi]
        return I(min(v), max(v))
    __rmul__ = __mul__
    def inverse(self):
        assert not self.lo <= 0 <= self.hi
        return I(1/self.hi, 1/self.lo)
    def __truediv__(self, other):
        return self * (other if isinstance(other, I) else I(other)).inverse()
    def __rtruediv__(self, other): return I(other) * self.inverse()

@dataclass(frozen=True)
class Q10:
    a: F = F(0)
    b: F = F(0)
    def __init__(self, a=0, b=0):
        object.__setattr__(self, 'a', F(a))
        object.__setattr__(self, 'b', F(b))
    @staticmethod
    def of(x): return x if isinstance(x, Q10) else Q10(x)
    def __add__(self, x):
        z=Q10.of(x); return Q10(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self): return Q10(-self.a,-self.b)
    def __sub__(self,x): return self+-Q10.of(x)
    def __rsub__(self,x): return Q10.of(x)+-self
    def __mul__(self,x):
        z=Q10.of(x)
        return Q10(self.a*z.a+10*self.b*z.b,self.a*z.b+self.b*z.a)
    __rmul__=__mul__
    def inverse(self):
        norm=self.a*self.a-10*self.b*self.b
        assert norm != 0
        return Q10(self.a/norm,-self.b/norm)
    def __truediv__(self,x): return self*Q10.of(x).inverse()
    def __rtruediv__(self,x): return Q10.of(x)*self.inverse()
    def __eq__(self,x):
        z=Q10.of(x); return self.a==z.a and self.b==z.b

def product(values):
    out=1
    for v in values: out=out*v
    return out

def rank(matrix):
    m=[row[:] for row in matrix]
    r=0
    for j in range(len(m[0])):
        pivot=next((i for i in range(r,len(m)) if m[i][j]!=0),None)
        if pivot is None: continue
        m[r],m[pivot]=m[pivot],m[r]
        p=m[r][j]
        m[r]=[a/p for a in m[r]]
        for i in range(len(m)):
            if i!=r:
                t=m[i][j]
                m[i]=[a-t*b for a,b in zip(m[i],m[r])]
        r+=1
        if r==len(m): break
    return r

eps=F(1,1000)
plus=lambda a:I(F(a),F(a)+eps)
minus=lambda a:I(F(a)-eps,F(a))
T=I(F(79,100),F(4,5))
K=I(-100,100)
box=[
    [T,minus(1),plus(1),minus(1),plus(1),plus(1)],
    [plus(1),minus(1),plus(-1),K,K,K],
    [plus(1),K,minus(1),plus(-1),K,K],
    [plus(1),K,K,minus(-4),minus(4),K],
    [plus(1),K,K,K,minus(-4),minus(4)],
    [minus(1),plus(F(8,7)),K,K,K,minus(F(-8,7))],
]
widths=[b.hi-b.lo for row in box for b in row]
assert widths.count(eps)==20 and widths.count(F(1,100))==1 and widths.count(F(200))==15
assert all(w>0 for w in widths)
u=[box[0][j] for j in range(1,6)]
v=[box[i][0] for i in range(1,6)]
d=[box[i][i] for i in range(1,6)]
e=[box[i][i%5+1] for i in range(1,6)]
P=[T*d[i]-v[i]*u[i] for i in range(5)]
R=[T*e[i]-v[i]*u[(i+1)%5] for i in range(5)]
claimedP=[I('-.22','-.19'),I('-.22','-.19'),I('-4.3','-4.1'),I('-4.3','-4.1'),I('-2','-1.9')]
claimedR=[I('-1.9','-1.7'),I('-1.9','-1.7'),I('2.1','2.3'),I('2.1','2.3'),I('-.11','-.07')]
for actual,claim in zip(P+R,claimedP+claimedR):
    assert claim.lo <= actual.lo <= actual.hi <= claim.hi
ph=[product(P[k] for k in range(5) if k!=i) for i in range(5)]
rh=[product(R[k] for k in range(5) if k!=i) for i in range(5)]
coeff={
    'd':[-T*ph[i] for i in range(5)],
    'e':[T*rh[i] for i in range(5)],
    'v':[u[i]*ph[i]-u[(i+1)%5]*rh[i] for i in range(5)],
    'u':[v[i]*ph[i]-v[(i-1)%5]*rh[(i-1)%5] for i in range(5)],
}
signs={'d':[-1]*5,'e':[1,1,-1,-1,1],'v':[1,1,1,1,-1],'u':[-1,1,-1,1,1]}
signed={group:[sgn*c for sgn,c in zip(signs[group],cs)] for group,cs in coeff.items()}
assert all(c.lo>F(1,20) for cs in signed.values() for c in cs)

def polymul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): r[i+j]+=a*b
    return r
A=list(map(F,[1,1,-4,-4]))+[F(-8,7)]
pp=rr=[F(1)]
for a in A:
    pp=polymul(pp,[F(-1),a])
    rr=polymul(rr,[F(-1),-a])
g=[a-b for a,b in zip(rr,pp)]
assert g==[F(0),F(100,7),F(0),F(-320,7),F(0),F(256,7)]
assert g==polymul([F(0),F(4,7)],polymul([F(-5),F(0),F(8)],[F(-5),F(0),F(8)]))
assert T.lo*T.lo<F(5,8)<T.hi*T.hi

def path_vectors(t,one):
    h=one/t
    ss=[a-h for a in A]
    cc=[-a-h for a in A]
    beta=[one]
    for i in range(4): beta.append(beta[-1]*cc[i]/ss[i])
    alpha=[ss[i]/beta[i] for i in range(5)]
    return h,ss,cc,alpha,beta

s=Q10(0,1)
t0=s/4
h,ss,cc,alpha,beta=path_vectors(t0,Q10(1))
derived=[[t0]+[Q10(1)]*5]+[[Q10(1)]+[h+alpha[i]*beta[j] for j in range(5)] for i in range(5)]
literal=[
    [s/4,1,1,1,1,1],
    [1,1,-1,(-29-8*s)/3,5+2*s,(-23-4*s)/9],
    [1,(29-8*s)/3,1,-1,(1+2*s)/3,(5+4*s)/27],
    [1,-100+32*s,-12+4*s,-4,4,(-52+16*s)/9],
    [1,52-16*s,(20-4*s)/3,(52+16*s)/9,-4,4],
    [1,F(8,7),(-8+4*s)/21,F(-40,9)-64*s/63,(16+8*s)/7,F(-8,7)],
]
literal=[[Q10.of(a) for a in row] for row in literal]
assert literal==derived
assert alpha[4]*beta[0]==cc[4]
assert rank(literal)==2
broad=[(i,j) for i in range(1,6) for j in range(1,6) if j not in (i,i%5+1)]
assert len(broad)==15
sbound=I(F(316,100),F(317,100))
assert sbound.lo*sbound.lo<10<sbound.hi*sbound.hi
radical_bounds={}
for i,j in broad:
    value=literal[i][j]
    enclosure=I(value.a)+I(value.b)*sbound
    assert -21<enclosure.lo<=enclosure.hi<21
    radical_bounds[f'{i},{j}']=[str(enclosure.lo),str(enclosure.hi)]

hi,ssi,cci,ai,bi=path_vectors(T,I(1))
all_t_bounds={}
for i,j in broad:
    enclosure=hi+ai[i-1]*bi[j-1]
    assert -21<enclosure.lo<=enclosure.hi<21
    all_t_bounds[f'{i},{j}']=[str(enclosure.lo),str(enclosure.hi)]

q=F(79,100)
hq,sq,cq,aq,bq=path_vectors(q,F(1))
rq=[[q]+[F(1)]*5]+[[F(1)]+[hq+aq[i]*bq[j] for j in range(5)] for i in range(5)]
rq[5][1]=F(8,7)
assert all(box[i][j].lo<=rq[i][j]<=box[i][j].hi for i in range(6) for j in range(6))
assert rank(rq)==3
report={
    'target_blob':'6cd716967279067d5d8d9c40544572d1439a9bdd',
    'status':'PASS',
    'interval_width_counts':{'1/1000':20,'1/100':1,'200':15},
    'factor_bounds':{'P':[[str(a.lo),str(a.hi)] for a in P],'R':[[str(a.lo),str(a.hi)] for a in R]},
    'signed_coefficient_lower_bounds':{k:[str(a.lo) for a in z] for k,z in signed.items()},
    'least_signed_coefficient_lower_bound':str(min(a.lo for z in signed.values() for a in z)),
    'base_polynomial_coefficients':[str(a) for a in g],
    'literal_radical_matrix_equals_recurrence':True,
    'literal_radical_rank':2,
    'radical_broad_entry_bounds':radical_bounds,
    'all_T_broad_entry_bounds':all_t_bounds,
    'rational_witness_rank':3,
    'rational_witness_in_literal_box':True,
    'rational_witness':[[str(a) for a in row] for row in rq],
}
out=Path(__file__).with_name('positive_width146_independent34_report.json')
out.write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:report[k] for k in ['status','interval_width_counts','least_signed_coefficient_lower_bound','literal_radical_rank','rational_witness_rank','rational_witness_in_literal_box']},indent=2))
