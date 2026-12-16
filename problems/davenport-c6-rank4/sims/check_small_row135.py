"""Exact all-prime certificates for constant three-plus-one small-row fibers.

Run with Python 3's standard library. The companion JSON contains literal
Laurent rows and grouped Walsh duals; this program reconstructs every matrix
column, checks every coefficient, and derives the entire exceptional-prime set.
It does not search for certificates or enumerate hyperplane labels.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb, isqrt, prod
from pathlib import Path
import json

E=(4,5,6,8)
U=tuple(g for g in range(4,16) if g not in E)
def hit(w,g): return (w&g).bit_count()%2
def clean(p): return {a:b for a,b in p.items() if b}
def add(p,q):
 out=defaultdict(int,p)
 for e,a in q.items(): out[e]+=a
 return clean(out)
def neg(p): return {e:-a for e,a in p.items()}
def mul(p,q):
 out=defaultdict(int)
 for e,a in p.items():
  for f,b in q.items(): out[tuple(i+j for i,j in zip(e,f))]+=a*b
 return clean(out)
def sub(p,q): return add(p,neg(q))
ONE={(0,0,0):1}
X={(1,0,0):1};Y={(0,1,0):1};Z={(0,0,1):1}
TARGETS={
 'R_B':mul(mul(sub(X,Z),sub(Y,ONE)),sub(sub(X,Y),ONE)),
 'R_C':mul(mul(sub(X,Y),sub(Z,ONE)),sub(add(X,Y),ONE)),
}

def check_laurent(certs):
 assert {c['name'] for c in certs}==set(TARGETS) and len(certs)==2
 rows=0
 for c in certs:
  assert c['cap']==[2,2,0,0]
  left=defaultdict(int);right=defaultdict(int)
  for v,d,terms in c['rows']:
   assert isinstance(v,int) and 0<=v<16 and len(d)==4
   assert all(isinstance(a,int) and -b<=a<=b+1 for a,b in zip(d,c['cap']))
   Q=set(c['Q0'])^set(g for g in U if hit(v,g))
   assert set(c['Q0'])<=set(U) and len(set(c['Q0']))==len(c['Q0'])
   assert len(Q)+sum(d)==3
   gaps=[sum(hit(w,g)*(1-2*(g in Q)) for g in U)
         +sum(hit(w,g)*(1-2*a) for g,a in zip(E,d)) for w in range(16)]
   assert min(gaps)==0
   rows+=1
   for exponent,a in terms:
    assert len(exponent)==3 and all(isinstance(i,int) for i in exponent)
    assert isinstance(a,int) and a
    right[tuple(exponent)]+=a
    for w,gap in enumerate(gaps):
     if gap: continue
     ds=tuple(1-b if hit(w,g) else b for g,b in zip(E,d))
     s=sum(ds);assert s<=0
     if s<-1: continue
     ex=tuple(b+q for b,q in zip(exponent,ds[1:]))
     idx=v^w
     if s==-1:
      left[idx,0,ex]+=a
     else:
      left[idx,1,ex]+=a
      for i in range(3): left[idx,2+i,ex]+=a*ds[i]
  assert not clean(left),(c['name'],clean(left))
  assert clean(right)==TARGETS[c['name']],(c['name'],clean(right))
 assert rows==12
 return rows

def source_values(r,c,kind):
 y=F(2*r-3,2*(c+r+1)) if kind=='A' else F(3-2*r,2*(c-1))
 return 1+y,y

def groups(r,c,kind,allocation):
 assert r in (0,1) and 2<=c<=14 and kind in ('A','B')
 x,y=source_values(r,c,kind)
 if kind=='A':
  assert allocation is None
  T=(4,5,5,6,8);N=(1,2*c,1,2*r+1,1)
  V=(F(1,2),x/2,x/2,y/2,F(1,2))
 else:
  a=allocation;assert isinstance(a,int) and 2<=a<=c
  T=(4,4,5,6,8);N=(2*a,1,1,2*r+1,2*(c-a)+1)
  V=(1/(2*x),1/(2*x),F(1,2),y/(2*x),1/(2*x))
 assert sum(n*v for n,v in zip(N,V))==c+r
 assert all(1<=n<=2*c for n in N)
 return T,N,V

@lru_cache(None)
def columns(T,N,Q):
 assert len(Q)==2 and len(set(Q))==2 and set(Q)<=set(U)
 G=tuple(sum(hit(w,g)*(1-2*(g in Q)) for g in U) for w in range(16))
 assert min(G)==0
 out=set()
 for w,gap in enumerate(G):
  if gap>2: continue
  for ds in product(range(3),repeat=len(N)):
   if sum(ds)>2-gap: continue
   j=tuple(n-d if hit(w,t) else d for n,t,d in zip(N,T,ds))
   if all(0<=a<=n for a,n in zip(j,N)) and sum(j)%2==0: out.add(j)
 return tuple(sorted(out))

@lru_cache(None)
def krawtchouk(n,j,k):
 return sum((-1)**h*comb(k,h)*comb(n-k,j-h)
            for h in range(max(0,j-(n-k)),min(j,k)+1))

def prime_factors(n):
 n=abs(n);assert n
 out=set();q=2
 while q*q<=n:
  if n%q==0:
   out.add(q)
   while n%q==0: n//=q
  q=3 if q==2 else q+2
 if n>1: out.add(n)
 return out

def prime(p): return p>=2 and not any(p%d==0 for d in range(2,isqrt(p)+1))
def residue(v,p):
 assert v.denominator%p
 return v.numerator*pow(v.denominator,-1,p)%p
def void(r,c,kind,p):
 x,y=source_values(r,c,kind)
 a,b=residue(x,p),residue(y,p)
 return a==0 or b in (0,1)

def check_dual(record,p=0):
 r,c,kind,allocation=record['r'],record['c'],record['kind'],record['allocation']
 T,N,V=groups(r,c,kind,allocation)
 C=columns(T,N,tuple(record['Q']))
 weights={}
 for k,a in record['terms']:
  k=tuple(k)
  assert len(k)==len(N) and all(isinstance(i,int) and 0<=i<=n for i,n in zip(k,N))
  assert k<=tuple(n-i for n,i in zip(N,k))
  assert k not in weights and isinstance(a,int) and (a%p if p else a)
  weights[k]=a
 assert weights.get((0,)*len(N),0)%p if p else weights.get((0,)*len(N),0)
 if p: assert prime(p) and p>=max(5,2*c+1) and not void(r,c,kind,p)
 bad=set()
 for v in V: bad|=prime_factors(v.denominator)
 for k,a in weights.items():
  L=sum(v*i for v,i in zip(V,k))
  for h in range(1,c+r):
   difference=L-h
   if p:
    assert residue(difference,p),(r,c,kind,allocation,p,k,h)
   else:
    assert difference,(r,c,kind,allocation,k,h)
    bad|=prime_factors(difference.numerator)|prime_factors(difference.denominator)
 for J in C:
  total=sum(a*prod(krawtchouk(n,j,i) for n,j,i in zip(N,J,k)) for k,a in weights.items())
  assert total%p==0 if p else total==0
 bad|=prime_factors(weights[(0,)*len(N)])
 return {p for p in bad if p>=max(5,2*c+1)},len(weights),len(C)

def key(record): return record['r'],record['c'],record['kind'],record['allocation']

def check(data):
 n_laurent=check_laurent(data['laurent'])
 expected={(r,c,kind,a) for r in (0,1) for c in range(2,15)
           for kind,a in [('A',None)]+[('B',a) for a in range(2,c+1)]}
 rational={key(z):z for z in data['rational']}
 assert len(rational)==len(data['rational']) and set(rational)==expected
 required=set();nterms=0
 for k,z in rational.items():
  bad,n,cols=check_dual(z)
  required|={(*k,p) for p in bad};nterms+=n
 actual=set();nfield=0;nvoid=0;nfieldterms=0
 for z in data['finite_fields']:
  k=key(z);p=z['p'];kp=(*k,p)
  assert kp not in actual and k in expected and prime(p) and p>=max(5,2*k[1]+1)
  actual.add(kp)
  if z.get('void',False):
   assert void(k[0],k[1],k[2],p);nvoid+=1
  else:
   _,n,cols=check_dual(z,p);nfield+=1;nfieldterms+=n
 assert actual==required,('uncovered',required-actual,'unexpected',actual-required)
 print(f'PASS: {n_laurent} literal Laurent rows and {16*n_laurent} exact gaps; '
       f'{len(rational)} rational grouped-Walsh duals ({nterms} terms); '
       f'{nfield} exceptional-field duals ({nfieldterms} terms); '
       f'{nvoid} excluded scalar degeneracies; complete prime-factor coverage.')
 return len(rational),nfield,nvoid

if __name__=='__main__':
 check(json.loads(Path(__file__).with_name('small_row135_certificates.json').read_text()))
