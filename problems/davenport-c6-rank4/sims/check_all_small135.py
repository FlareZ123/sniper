"""Exact all-small same-row conic certificate, standard library only."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb,gcd,lcm,isqrt,prod
from pathlib import Path
import json
E=(4,5,6,8)
U=tuple(g for g in range(4,16)if g not in E)
def hit(w,g):return (w&g).bit_count()%2
def mul(a,b):return(a[1]*b[1],a[0]*b[1]+a[1]*b[0],a[0]*b[0])
def padd(a,b):return tuple(x+y for x,y in zip(a,b))
def psub(a,b):return tuple(x-y for x,y in zip(a,b))
def evaluate(poly,v):return sum(a*v**i for i,a in enumerate(poly))
ORBIT=((0,0,0),(1,0,0),(1,1,0),(1,1,1))

def model(masses):
 r,s,t=masses;total=r+s+t;C=max(2,total)
 T=(4,5,6,8);N=(2*r+1,2*s+1,2*t+1,1+2*(C-total))
 sc=((F(1),F(0),F(0)),(F(0),F(1),F(0)),
     (F(-(2*r+1),2*t+1),F(-(2*s+1),2*t+1),F(2*total-1,2*t+1)),
     (F(0),F(0),F(1)))
 V=tuple(tuple(a/2 for a in v)for v in sc)
 assert all(sum(n*v[i]for n,v in zip(N,V))==(C if i==2 else 0)for i in range(3))
 return T,N,V,C,sc

def scalar_void(sc,values,p=0):
 vals=[]
 for v in sc:
  a=sum(q*x for q,x in zip(v[:-1],values))+v[-1]
  if p:a=a.numerator*pow(a.denominator,-1,p)%p
  vals.append(a)
 return 0 in vals or len(set(vals))<=2

def normalize(line):
 den=lcm(*(x.denominator for x in line));v=[int(x*den)for x in line]
 g=gcd(*v);v=[x//g for x in v]
 if next(x for x in v if x)<0:v=[-x for x in v]
 return tuple(v)

def line_model(masses,line):
 T,N,V,C,sc=model(masses);A,B,D=line
 if B:a=(F(1),F(0));b=(F(-A,B),F(-D,B))
 else:a=(F(0),F(-D,A));b=(F(1),F(0))
 def restrict(v):return(v[0]*a[0]+v[1]*b[0],v[0]*a[1]+v[1]*b[1]+v[2])
 ss=tuple(restrict(v)for v in sc);vv=tuple(restrict(v)for v in V)
 aa,bb,cc,one=ss
 conic=padd(padd(mul(aa,bb),mul(aa,cc)),mul(bb,cc))
 for v in(aa,bb,cc):conic=psub(conic,(v[1],v[0],F(0)))
 conic=padd(conic,(F(1),F(0),F(0)))
 return T,N,vv,C,ss,conic,a,b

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

def badprimes(z):
 m=tuple(z['masses']);T,N,V,C,sc=model(m);bad=set()
 for v in [q for a in sc for q in a]:bad|=prime_factors(v.denominator)
 bad|=prime_factors(origin(z['generic']))
 for k,a in z['generic']['weights']:
  form=tuple(sum(i*v[j]for i,v in zip(k,V))for j in range(3))
  for h in range(1,C):
   L=form[:2]+(form[2]-h,)
   if not any(L[:2]):bad|=factors_fraction(L[2]);continue
   line=normalize(L);j=next(i for i,v in enumerate(line)if v)
   bad|=factors_fraction(L[j]/line[j])
 for node in z['lines']:
  TT,NN,VV,CC,ss,conic,a,b=line_model(m,node['line'])
  for v in [q for pair in ss for q in pair]+list(conic):bad|=prime_factors(v.denominator)
  if node.get('void'):continue
  bad|=prime_factors(origin(node['generic']))
  for k,w in node['generic']['weights']:
   A=sum(i*v[0]for i,v in zip(k,VV));B=sum(i*v[1]for i,v in zip(k,VV))
   for h in range(1,C):
    if not A:bad|=factors_fraction(B-h);continue
    bad|=factors_fraction(A);root=F(h-B,A);bad|=prime_factors(root.denominator)
    value=evaluate(conic,root)
    if value:bad|=factors_fraction(value)
  for pt in node['special']:
   value=F(*pt['value']);bad|=prime_factors(value.denominator)
   if pt.get('void'):continue
   bad|=prime_factors(origin(pt))
   for k,w in pt['weights']:
    L=sum(i*(v[0]*value+v[1])for i,v in zip(k,VV))
    for h in range(1,C):bad|=factors_fraction(L-h)
 return sorted(p for p in bad if p>=7)

def line_points(m,line,p):
 A,B,C=(x%p for x in line)
 if A==B==0:return None if C==0 else set()
 T,N,V,CC,sc,conic,a,b=line_model(m,(A,B,C))
 return {(mod(a[0]*v+a[1],p),mod(b[0]*v+b[1],p))for v in roots(conic,p)}

def field_points(z,p):
 m=tuple(z['masses']);T,N,V,C,sc=model(m);whole=origin(z['generic'])%p==0;out=set()
 for k,a in z['generic']['weights']:
  form=tuple(sum(i*v[j]for i,v in zip(k,V))for j in range(3))
  for h in range(1,C):
   L=form[:2]+(form[2]-h,);points=line_points(m,tuple(mod(v,p)for v in L),p)
   if points is None:whole=True
   else:out|=points
 if whole:
  for a in range(p):out|=line_points(m,(1,0,-a),p)
 return sorted(out)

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

def check_conic(z):
 assert z['cap']==[0,0,0,2]and z['Q0']==[9,10,12]and len(z['rows'])==7
 target={(1,1,0):1,(1,0,1):-1,(1,0,0):1,(0,1,1):-1,(0,1,0):1,(0,0,2):1,(0,0,1):-1}
 left=defaultdict(int);right=defaultdict(int)
 for v,d,terms in z['rows']:
  assert 0<=v<16 and len(d)==4 and all(-k<=t<=k+1 for t,k in zip(d,z['cap']))
  Q=set(z['Q0'])^{g for g in U if hit(v,g)};assert len(Q)+sum(d)==3
  gaps=[sum(hit(w,g)*(1-2*(g in Q))for g in U)+sum(hit(w,g)*(1-2*t)for g,t in zip(E,d))for w in range(16)]
  assert min(gaps)==0
  for e,a in terms:
   assert len(e)==3 and isinstance(a,int)and all(isinstance(t,int)for t in e)
   right[tuple(e)]+=a
   for w,G in enumerate(gaps):
    if G:continue
    ds=tuple(1-t if hit(w,g)else t for g,t in zip(E,d));s=sum(ds);assert s<=0
    if s<-1:continue
    ex=tuple(x+y for x,y in zip(e,ds[1:]));idx=v^w
    if s==-1:left[idx,0,ex]+=a
    else:
     left[idx,1,ex]+=a
     for j in range(3):left[idx,2+j,ex]+=a*ds[j]
 assert not any(left.values())
 assert{k:v for k,v in right.items()if v}==target

def check_dual(T,N,V,C,z,values=None,p=0):
 cols=columns(T,N,tuple(z['Q']));weights={}
 for k,a in z['weights']:
  k=tuple(k);assert k not in weights and len(k)==len(N)
  assert all(isinstance(i,int)and 0<=i<=n for i,n in zip(k,N))
  assert k<=tuple(n-i for n,i in zip(N,k))and isinstance(a,int)and(a%p if p else a)
  weights[k]=a
  form=tuple(sum(i*v[j]for i,v in zip(k,V))for j in range(len(V[0])))
  if values is None:assert any(form[:-1])or form[-1]not in range(1,C)
  else:
   L=sum(q*x for q,x in zip(form[:-1],values))+form[-1]
   if p:L=mod(L,p)
   assert L not in range(1,C)
 assert weights.get((0,)*len(N),0)%p if p else weights.get((0,)*len(N),0)
 for js in cols:
  total=sum(a*prod(K(n,j,i)for n,j,i in zip(N,js,k))for k,a in weights.items())
  assert total%p==0 if p else total==0
 return len(weights)

def check(data):
 assert __debug__
 check_conic(data['conic_certificate'])
 cases={tuple(z['masses']):z for z in data['cases']}
 assert set(cases)==set(ORBIT)and len(cases)==len(data['cases'])
 ng=nl=np=nvoid=field_duals=field_void=0;rterms=fterms=nprimes=0
 for m,z in cases.items():
  T,N,V,C,sc=model(m);assert all(1<=n<=5 for n in N)
  rterms+=check_dual(T,N,V,C,z['generic']);ng+=1
  required=set()
  for k,a in z['generic']['weights']:
   form=tuple(sum(i*v[j]for i,v in zip(k,V))for j in range(3))
   if not any(form[:2]):continue
   for h in range(1,C):required.add(normalize((form[0],form[1],form[2]-h)))
  actual=set()
  for node in z['lines']:
   line=tuple(node['line']);assert line in required and line not in actual;actual.add(line)
   TT,NN,VV,CC,ss,conic,a,b=line_model(m,line)
   if node.get('void',False):
    assert any(v==(F(0),F(0))for v in ss)or len(set(ss))<=2;nvoid+=1;continue
   rterms+=check_dual(TT,NN,VV,CC,node['generic']);nl+=1
   points=set()
   for k,w in node['generic']['weights']:
    A=sum(i*v[0]for i,v in zip(k,VV));B=sum(i*v[1]for i,v in zip(k,VV))
    if not A:continue
    for h in range(1,C):
     value=F(h-B,A)
     if not evaluate(conic,value):points.add(value)
   done=set()
   for pt in node['special']:
    value=F(*pt['value']);assert value in points and value not in done;done.add(value)
    if pt.get('void',False):assert scalar_void(ss,(value,));nvoid+=1
    else:rterms+=check_dual(TT,NN,VV,CC,pt,(value,));np+=1
   assert done==points
  assert actual==required
  bad=badprimes(z);nprimes+=len(bad)
  expected=set()
  for p in bad:
   assert all(p%d for d in range(2,isqrt(p)+1))
   expected|={(p,a,b)for a,b in field_points(z,p)}
  done=set()
  for pt in z['fields']:
   p=pt['p'];a,b=pt['point'];key=p,a,b
   assert key in expected and key not in done;done.add(key)
   if pt.get('void',False):assert scalar_void(sc,(F(a),F(b)),p);field_void+=1
   else:fterms+=check_dual(T,N,V,C,pt,(F(a),F(b)),p);field_duals+=1
  assert done==expected
 print(f'PASS: seven conic profiles/112 gaps; {ng} generic plane duals, '
       f'{nl} generic line duals, {np} point duals/{rterms} integer terms; '
       f'{nvoid} rational scalar-degenerate branches; {field_duals} field duals/{fterms} terms; '
       f'{field_void} field scalar degeneracies; {nprimes} exact exceptional-prime instances; '
       'complete affine-line/conic intersection coverage.')
 return ng,field_duals

if __name__=='__main__':
 check(json.loads(Path(__file__).with_name('all_small135_certificates.json').read_text()))

