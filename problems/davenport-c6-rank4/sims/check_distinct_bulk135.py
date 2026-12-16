"""Exact all-prime pure one-large-row certificates, standard library only.
This verifies literal Laurent profiles, the two finite interval remainders,
grouped Walsh cancellations, and complete resultant-prime/root coverage.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb,gcd,isqrt,prod
from pathlib import Path
import json
E=(4,5,6,8)
U=tuple(g for g in range(4,16) if g not in E)
def hit(w,g):return (w&g).bit_count()%2
O=(F(0),F(1));V=(F(1),F(0))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def scale(a,k):return tuple(k*x for x in a)
def mul(a,b):
 # Affine inputs are slope,constant; return constant-first quadratic.
 return (a[1]*b[1],a[0]*b[1]+a[1]*b[0],a[0]*b[0])
def padd(a,b):return tuple(x+y for x,y in zip(a,b))
def psub(a,b):return tuple(x-y for x,y in zip(a,b))

def model(r,s,c,pool,branch):
 t=r+s;A=2*c+1;B=1-2*c-2*t;a=2*r+1;b=2*s+1
 if branch=='equal':q=V;x=y=(F(-A,a+b),F(-B,a+b))
 elif r==s:
  q=(F(0),F(-(B+b),A))if pool=='row'else(F(0),F(-B,A+b))
  x=V;y=sub(O,x)if pool=='row'else sub(q,x)
 else:
  q=V;x=(F(-A,2),F(c))if pool=='row'else(F(-(A+1),2),F(2*c+1,2))
  y=sub(O,x)if pool=='row'else sub(q,x)
 scalars=(O,x,y,q)if pool=='row'else(q,x,y,O)
 C=max(2,c+t);split=C-c-t;T=[];N=[];forms=[]
 poolindex=0 if pool=='row'else 3;minor=3-poolindex
 for i,g in enumerate(E):
  if i==poolindex:ns=[1+2*split]
  elif i==minor:ns=([2*c,1]if c else[1])
  else:ns=[2*(r if i==1 else s)+1]
  for n in ns:T.append(g);N.append(n);forms.append(scale(scalars[i],F(1,2)))
 assert sum(n*v[0]for n,v in zip(N,forms))==0
 assert sum(n*v[1]for n,v in zip(N,forms))==C
 u,x,y,z=scalars
 conic=padd(psub(psub(mul(x,z),mul(x,y)),mul(u,x)),
             psub(psub(mul(y,z),mul(u,y)),psub(mul(z,z),mul(u,z))))
 return tuple(T),tuple(N),tuple(forms),C,scalars,conic

def scalar_void(sc,value,p=0):
 def ev(a):
  z=a[0]*value+a[1]
  return z.numerator*pow(z.denominator,-1,p)%p if p else z
 vals=tuple(ev(a)for a in sc)
 return 0 in vals or vals[0]==vals[3] or len(set(vals))<=2


def evaluate(poly,v):return sum(a*v**i for i,a in enumerate(poly))
def prime_factors(n):
 n=abs(n);assert n
 out=set();q=2
 while q*q<=n:
  if n%q==0:
   out.add(q)
   while n%q==0:n//=q
  q=3 if q==2 else q+2
 if n>1:out.add(n)
 return out
def factors_fraction(v):
 assert v
 return prime_factors(v.numerator)|prime_factors(v.denominator)
def origin(z):return next(a for k,a in z['weights']if not any(k))

def badprimes(z):
 desc=z['desc'];r,s,c,pool,branch=desc
 T,N,forms,C,sc,conic=model(*desc);bad=set()
 for v in [q for a in sc for q in a]+list(conic):bad|=prime_factors(v.denominator)
 if z.get('void'):return []
 generic=z['generic'];bad|=prime_factors(origin(generic))
 for k,a in generic['weights']:
  A=sum(i*v[0]for i,v in zip(k,forms));B=sum(i*v[1]for i,v in zip(k,forms))
  for h in range(1,C):
   if not A:
    bad|=factors_fraction(B-h);continue
   bad|=factors_fraction(A);root=F(h-B,A)
   bad|=prime_factors(root.denominator)
   if c>=2:
    value=evaluate(conic,root)
    if value:bad|=factors_fraction(value)
 for node in z['special']:
  value=F(*node['value']);bad|=prime_factors(value.denominator)
  if node.get('void'):continue
  bad|=prime_factors(origin(node))
  for k,a in node['weights']:
   L=sum(i*(v[0]*value+v[1])for i,v in zip(k,forms))
   for h in range(1,C):bad|=factors_fraction(L-h)
 return sorted(p for p in bad if p>=max(7,2*c+r+s))

def mod(v,p):
 return v.numerator*pow(v.denominator,-1,p)%p
def sqrt_mod(n,p):
 n%=p
 if n==0:return 0
 if pow(n,(p-1)//2,p)!=1:return None
 if p%4==3:return pow(n,(p+1)//4,p)
 q=p-1;s=0
 while q%2==0:q//=2;s+=1
 z=2
 while pow(z,(p-1)//2,p)!=p-1:z+=1
 c=pow(z,q,p);x=pow(n,(q+1)//2,p);t=pow(n,q,p);m=s
 while t!=1:
  i=1;tt=t*t%p
  while tt!=1:tt=tt*tt%p;i+=1
  b=pow(c,1<<(m-i-1),p);x=x*b%p;t=t*b*b%p;c=b*b%p;m=i
 assert x*x%p==n
 return x
def roots(poly,p):
 c,b,a=(mod(v,p)for v in poly)
 if a==0:
  if b:return [(-c*pow(b,-1,p))%p]
  return list(range(p))if c==0 else[]
 disc=(b*b-4*a*c)%p;d=sqrt_mod(disc,p)
 if d is None:return []
 inv=pow(2*a,-1,p)
 return sorted({(-b+d)*inv%p,(-b-d)*inv%p})

def field_parameters(desc,p):
 r,s,c,pool,branch=desc;T,N,V,C,sc,conic=model(*desc)
 if any(v.denominator%p==0 for a in sc for v in a):
  assert branch=='sum'and pool=='row'and r==s==0 and(2*c+1)%p==0 and(2*c-2)%p!=0
  return None
 return roots(conic,p)if c>=2 else list(range(p))

def clean(p):return {e:a for e,a in p.items()if a}

def check_laurent(certs):
 targets={
  'RC':{(2,0,1):1,(0,2,1):-1,(1,0,1):-1,(0,1,1):1,
        (2,0,0):-1,(0,2,0):1,(1,0,0):1,(0,1,0):-1},
  'minusF':{(1,1,0):1,(1,0,1):-1,(1,0,0):1,(0,1,1):-1,
            (0,1,0):1,(0,0,2):1,(0,0,1):-1}}
 assert len(certs)==2 and{z['name']for z in certs}==set(targets)
 count=0
 for z in certs:
  cap=[2,0,0,0]if z['name']=='RC'else[0,0,0,2]
  assert z['cap']==cap
  left=defaultdict(int);right=defaultdict(int)
  for v,d,terms in z['rows']:
   assert isinstance(v,int)and 0<=v<16 and len(d)==4
   assert all(isinstance(t,int)and-k<=t<=k+1 for t,k in zip(d,cap))
   Q=set(z['Q0'])^{g for g in U if hit(v,g)}
   assert set(z['Q0'])<=set(U)and len(set(z['Q0']))==len(z['Q0'])
   assert sum(d)+len(Q)==3
   G=[sum(hit(w,g)*(1-2*(g in Q))for g in U)+sum(hit(w,g)*(1-2*t)for g,t in zip(E,d))for w in range(16)]
   assert min(G)==0;count+=1
   for e,a in terms:
    assert len(e)==3 and all(isinstance(t,int)for t in e)and isinstance(a,int)and a
    right[tuple(e)]+=a
    for w,gap in enumerate(G):
     if gap:continue
     ds=tuple(1-t if hit(w,g)else t for g,t in zip(E,d));s=sum(ds);assert s<=0
     if s<-1:continue
     ex=tuple(q+t for q,t in zip(e,ds[1:]));idx=v^w
     if s==-1:left[idx,0,ex]+=a
     else:
      left[idx,1,ex]+=a
      for i in range(3):left[idx,2+i,ex]+=a*ds[i]
  assert not clean(left),(z['name'],clean(left))
  assert clean(right)==targets[z['name']],(z['name'],clean(right))
 assert count==13
 return count

def interval_remainders():
 counts=[]
 for deficit,lo,hi in [(1,7,14),(2,8,23)]:
  count=0
  for c in range(lo,hi+1):
   bound=6*c if deficit==1 else 7*(c+1)
   for p in range(2*c+deficit,bound+1):
    for d in range(1,p-1):
     if gcd(d,p)!=1:continue
     assert sum(1<=d*x%p<=p-c-deficit for x in range(1,c+1))>=3
     count+=1
  counts.append(count)
 assert counts==[8700,63482]
 return counts

@lru_cache(None)
def K(n,j,k):
 return sum((-1)**h*comb(k,h)*comb(n-k,j-h)for h in range(max(0,j-(n-k)),min(j,k)+1))

@lru_cache(None)
def columns(T,N,Q):
 assert len(Q)in(1,2)and len(set(Q))==len(Q)and set(Q)<=set(U)
 G=[sum(hit(w,g)*(1-2*(g in Q))for g in U)for w in range(16)];assert min(G)==0
 degree=4-len(Q);out=set()
 for w,gap in enumerate(G):
  if gap>degree:continue
  for ds in product(range(degree+1),repeat=len(N)):
   if sum(ds)>degree-gap:continue
   J=tuple(n-d if hit(w,g)else d for n,g,d in zip(N,T,ds))
   if all(0<=j<=n for j,n in zip(J,N))and sum(J)%2==len(Q)%2:out.add(J)
 return tuple(sorted(out))

def check_dual(desc,z,value=None,p=0):
 T,N,V,C,sc,conic=model(*desc);J=columns(T,N,tuple(z['Q']))
 weights={}
 for k,a in z['weights']:
  k=tuple(k)
  assert len(k)==len(N)and all(isinstance(i,int)and 0<=i<=n for i,n in zip(k,N))
  assert k<=tuple(n-i for n,i in zip(N,k))and k not in weights
  assert isinstance(a,int)and(a%p if p else a);weights[k]=a
  A=sum(i*v[0]for i,v in zip(k,V));B=sum(i*v[1]for i,v in zip(k,V))
  if value is None:assert A or B not in range(1,C)
  else:
   L=A*value+B
   if p:L=mod(L,p)
   assert L not in range(1,C)
 assert weights.get((0,)*len(N),0)%p if p else weights.get((0,)*len(N),0)
 for js in J:
  total=sum(a*prod(K(n,j,i)for n,j,i in zip(N,js,k))for k,a in weights.items())
  assert total%p==0 if p else total==0
 return len(weights)

def descriptors():
 return {(r,s,c,pool,branch)for r,s in[(0,0),(1,0),(1,1)]
         for c in range((8 if r+s==2 else 7))
         for pool in(['row']if c<2 else['row','out'])
         for branch in['equal','sum']}

def check(data):
 assert __debug__
 nprofiles=check_laurent(data['laurent']);intervals=interval_remainders()
 cases={tuple(z['desc']):z for z in data['cases']}
 assert len(cases)==len(data['cases'])and set(cases)==descriptors()
 generic_count=special_count=special_void=whole_void=0
 field_count=field_void=source_void=0;rterms=fterms=0;bad_count=0
 for desc,z in cases.items():
  r,s,c,pool,branch=desc;T,N,V,C,sc,conic=model(*desc)
  # Verify the source scalar equations as polynomial identities.
  q=sc[3]if pool=='row'else sc[0]
  total=add((F(0),F(1-2*c-2*(r+s))),scale(q,2*c+1))
  total=add(total,add(scale(sc[1],2*r+1),scale(sc[2],2*s+1)))
  assert total==(F(0),F(0))
  assert sc[1]==sc[2]if branch=='equal'else add(sc[1],sc[2])==sc[0]
  least_odd=max(7,2*c+r+s+(1 if(r+s)%2==0 else 0))
  assert all(1<=n<least_odd for n in N)
  if z.get('void',False):
   assert desc in{(0,0,1,'row','sum'),(1,1,0,'row','sum')}
   assert any(a==(F(0),F(0))for a in sc)
   assert not z['fields'];whole_void+=1;continue
  rterms+=check_dual(desc,z['generic']);generic_count+=1
  required=set()
  for k,a in z['generic']['weights']:
   A=sum(i*v[0]for i,v in zip(k,V));B=sum(i*v[1]for i,v in zip(k,V))
   if not A:continue
   for h in range(1,C):
    root=F(h-B,A)
    if c<2 or not evaluate(conic,root):required.add(root)
  actual=set()
  for node in z['special']:
   value=F(*node['value']);assert value in required and value not in actual;actual.add(value)
   if node.get('void',False):assert scalar_void(sc,value);special_void+=1
   else:rterms+=check_dual(desc,node,value);special_count+=1
  assert actual==required
  bad=badprimes(z);bad_count+=len(bad)
  expected=set()
  for p in bad:
   assert all(p%d for d in range(2,isqrt(p)+1))
   values=field_parameters(desc,p)
   expected|={(p,None)}if values is None else{(p,b)for b in values}
  actual=set()
  for node in z['fields']:
   p=node['p'];value=None if node.get('source_void',False)else node['value']
   key=p,value;assert key in expected and key not in actual;actual.add(key)
   if node.get('source_void',False):assert field_parameters(desc,p)is None;source_void+=1
   elif node.get('void',False):assert scalar_void(sc,F(value),p);field_void+=1
   else:fterms+=check_dual(desc,node,F(value),p);field_count+=1
  assert actual==expected
 print(f'PASS: {nprofiles} literal Laurent profiles/{16*nprofiles} gaps; '
       f'interval remainders {intervals}; {len(cases)} affine families; '
       f'{generic_count} generic and {special_count} special integer duals/{rterms} terms; '
       f'{special_void} rational scalar degeneracies and {whole_void} empty families; '
       f'{field_count} field duals/{fterms} terms, {field_void} field scalar degeneracies, '
       f'{source_void} singular source equations; {bad_count} exact exceptional-prime instances fully covered.')
 return len(cases),field_count

if __name__=='__main__':
 check(json.loads(Path(__file__).with_name('distinct_bulk135_certificates.json').read_text()))

