"""All-prime quadratic/cubic certificates for coincident bulk projections.

Standard library only. Reconstructs every Boolean Walsh column, every affine
parameter branch, and the complete exceptional-prime set from integer factors.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from pathlib import Path
import json

E=(4,5,6,8)
U=tuple(g for g in range(4,16) if g not in E)
SHAPES=((0,0),(1,0),(1,1))
def hit(w,g): return (w&g).bit_count()%2
def factors(n):
 n=abs(n);assert n
 out=set();q=2
 while q*q<=n:
  if n%q==0:
   out.add(q)
   while n%q==0:n//=q
  q=3 if q==2 else q+2
 if n>1:out.add(n)
 return out
def prime(p):return p>=2 and not any(p%d==0 for d in range(2,isqrt(p)+1))
def mod(v,p):
 assert v.denominator%p
 return v.numerator*pow(v.denominator,-1,p)%p

@lru_cache(None)
def model(r,s):
 assert (r,s) in SHAPES
 t=r+s
 T=(4,)*(5-2*t)+(5,)*(2*r+1)+(6,)*(2*s+1)+(8,)
 V=[(F(0),F(1))]*(5-2*t)+[(F(1),F(0))]*(2*r+1)
 V += [(F(-(2*r+1),2*s+1),F(2*t-2,2*s+1))]*(2*s+1)+[(F(0),F(1))]
 assert len(T)==len(V)==8
 assert sum(a for a,b in V)==0 and sum(b for a,b in V)==4
 forms=tuple((sum(V[i][0] for i in range(8) if q>>i&1),
              sum(V[i][1] for i in range(8) if q>>i&1)-2) for q in range(128))
 special=frozenset(-b/a for a,b in forms if a)
 return T,forms,special

def scalar_void(r,s,b,p=0):
 if p:
  c=(2*(r+s)-2-(2*r+1)*b)*pow(2*s+1,-1,p)%p
 else:c=(F(2*(r+s)-2)-(2*r+1)*b)/(2*s+1)
 return b in (0,1) or c in (0,1) or b==c

@lru_cache(None)
def columns(r,s,Q):
 assert len(Q) in (1,2) and len(set(Q))==len(Q) and set(Q)<=set(U)
 T,forms,special=model(r,s)
 G=tuple(sum(hit(w,g)*(1-2*(g in Q)) for g in U) for w in range(16))
 assert min(G)==0
 words=tuple(sum(hit(w,g)<<i for i,g in enumerate(T)) for w in range(16))
 degree=4-len(Q)
 return tuple(j for j in range(256) if j.bit_count()%2==len(Q)%2
              and any(G[w]+(j^words[w]).bit_count()<=degree for w in range(16)))

def weights_check(z,value,p=0):
 r,s=z['r'],z['s'];T,forms,special=model(r,s)
 J=columns(r,s,tuple(z['Q']))
 weights=dict(z['weights'])
 assert len(weights)==len(z['weights']) and weights.get(0,0)
 assert all(type(q)is int and 0<=q<128 and type(a)is int and a for q,a in weights.items())
 assert weights[0]%p if p else weights[0]
 bad=factors(weights[0])
 for q in weights:
  a,b=forms[q]
  if value is None:
   assert a or b
  else:
   v=a*value+b
   if p:assert mod(v,p),(r,s,p,value,q)
   else:
    assert v
    bad|=factors(v.numerator)|factors(v.denominator)
 for j in J:
  total=sum(a*(-1 if(q&j).bit_count()%2 else 1) for q,a in weights.items())
  assert total%p==0 if p else total==0
 return bad,len(weights)

def check(data):
 assert tuple(data['E'])==E
 records=data['rational_cases'];actual=set();required=set();bad_by_shape={}
 rational_duals=0;rational_voids=0;rational_terms=0;cubic=0
 for r,s in SHAPES:
  T,forms,special=model(r,s)
  required|={(r,s,v) for v in special|{None}}
  bad=set()
  for a,b in forms:
   bad|=factors(a.denominator)|factors(b.denominator)
   if a:bad|=factors(a.numerator)
   elif b:bad|=factors(b.numerator)
  bad_by_shape[r,s]=bad
 for z in records:
  r,s=z['r'],z['s'];value=None if z['value']is None else F(*z['value'])
  k=(r,s,value);assert k not in actual and k in required;actual.add(k)
  if z.get('void',False):
   assert value is not None and scalar_void(r,s,value);rational_voids+=1
  else:
   bad,n=weights_check(z,value);bad_by_shape[r,s]|=bad
   rational_duals+=1;rational_terms+=n;cubic+=len(z['Q'])==1
 assert actual==required
 bad_by_shape={k:{p for p in v if p>=7} for k,v in bad_by_shape.items()}
 required_fields={(r,s,p,b) for (r,s),ps in bad_by_shape.items() for p in ps for b in range(p)}
 actual_fields=set();field_duals=0;field_voids=0;field_terms=0
 for z in data['finite_fields']:
  r,s,p,b=z['r'],z['s'],z['p'],z['value'];k=(r,s,p,b)
  assert k in required_fields and k not in actual_fields and prime(p) and 0<=b<p
  actual_fields.add(k)
  if z.get('void',False):assert scalar_void(r,s,b,p);field_voids+=1
  else:
   _,n=weights_check(z,F(b),p);field_duals+=1;field_terms+=n
 assert actual_fields==required_fields
 print(f'PASS: {rational_duals} rational duals ({rational_terms} terms; {cubic} cubic), '
       f'{rational_voids} rational scalar degeneracies; '
       f'{field_duals} exceptional-field duals ({field_terms} terms), '
       f'{field_voids} field scalar degeneracies; exact complete branch and prime coverage.')
 print('Exceptional primes:',{str(k):sorted(v) for k,v in bad_by_shape.items()})
 return rational_duals,field_duals

if __name__=='__main__':
 check(json.loads(Path(__file__).with_name('coincident_bulk135_certificates.json').read_text()))
