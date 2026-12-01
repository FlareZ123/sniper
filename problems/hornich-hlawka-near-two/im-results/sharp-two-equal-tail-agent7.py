"""Exact two-equal-minimum-weight Popoviciu curvature-tail certificate.
Requires Python 3 and SymPy (integer polynomial factorization/root isolation).
No floating point is used in acceptance. See companion proof for completeness.
"""
from itertools import combinations
from fractions import Fraction as F
from math import gcd,comb
from functools import reduce,lru_cache
from collections import Counter,defaultdict
import sympy as sp
Z=()
ONE=(1,)
M=(0,1)

def trim(p):
 p=list(p)
 while p and p[-1]==0:p.pop()
 return tuple(p)
def add(a,b):return trim((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def scale(a,c):return trim(x*c for x in a)
def neg(a):return scale(a,-1)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 if not a or not b:return Z
 z=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):z[i+j]+=x*y
 return trim(z)
def psum(a):return reduce(add,a,Z)
def ev(a,x):
 z=0
 for c in reversed(a):z=z*x+c
 return z
def sign(a):return (a>0)-(a<0)
def prim(a):
 if not a:return a
 g=reduce(gcd,a);return tuple(x//g for x in a)
def det3(a,b,c):return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def cp(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))

def setup():
 c=(1,-2);om=(1,-1);L=scale(mul(mul(M,c),om),2)
 w=[M,M,c];I=[tuple(int(i==j) for j in range(3)) for i in range(3)];S=(1,1,1);pairs=[tuple(1-v for v in x) for x in I]
 terms=[]
 def add_terms(v,t,d):
  for s in [1,-1]:terms.append((tuple(s*x for x in v),neg(t),d))
 for i,v in enumerate(I):add_terms(v,mul(w[i],M),scale(mul(c,om),2) if i<2 else scale(mul(M,om),2))
 add_terms(S,M,L)
 for i,v in enumerate(pairs):add_terms(v,mul(sub(ONE,w[i]),M),scale(mul(M,c),-2) if i<2 else neg(mul(c,om)))
 for i,v in enumerate(I):add_terms(v,mul(w[i],om),scale(mul(M,c),-2) if i<2 else scale(mul(M,M),-2))
 add_terms(S,om,scale(mul(mul(M,M),c),2))
 # constraints S>=0,z2-z1>=0; r>=0 by construction
 cons=[(S,Z),((-1,1,0),Z)]
 planes=list(dict.fromkeys([(v,t) for v,t,d in terms]+cons))
 rays=set()
 for (a,A),(b,B),(c,C) in combinations(planes,3):
  d=det3(a,b,c)
  if not d:continue
  # z = -(A cross(b,c)+B cross(c,a)+C cross(a,b))/d, r=1
  cols=[cp(b,c),cp(c,a),cp(a,b)]
  z=tuple(scale(psum(scale(t,v[i]) for t,v in zip((A,B,C),cols)),-sign(d)) for i in range(3))
  r=abs(d)
  g=reduce(gcd,[r]+[x for p in z for x in p]);z=tuple(tuple(x//g for x in p) for p in z);r//=g
  rays.add(z+( (r,),))
 normals=list(dict.fromkeys(v for v,t in planes))
 for a,b in combinations(normals,2):
  p=cp(a,b);g=reduce(gcd,p)
  if g:
   for s in [1,-1]:rays.add(tuple(trim([s*x//g]) for x in p)+(Z,))
 rays=sorted(rays)
 def evalray(r,v,t):return add(psum(scale(r[i],v[i]) for i in range(3)),mul(r[3],t))
 vals=[[evalray(r,v,t) for v,t,d in terms] for r in rays]
 cvs=[[evalray(r,v,t) for v,t in cons] for r in rays]
 # discard rays violating any constraint for all m? later
 return rays,vals,cvs,[d for v,t,d in terms],terms

x=sp.symbols('m')
@lru_cache(None)
def poly(a):return sp.Poly.from_list(list(reversed(a)),x,domain='ZZ')
@lru_cache(None)
def mobius(a):
 # sign on 0<m<1/3 via m=t/(3*(1+t)). clear denom 3^n
 n=len(a)-1
 if n<0:return 0
 b=[0]*(n+1)
 for i,c in enumerate(a):
  for j in range(n-i+1):b[i+j]+=c*3**(n-i)*comb(n-i,j)
 if all(c>=0 for c in b):return 1
 if all(c<=0 for c in b):return -1
 return 0

def intervals_for(ps):
 ps=sorted(set(prim(p) if p[-1]>0 else neg(prim(p)) for p in ps if len(p)>1))
 # sympy isolate distinct real roots simultaneously. ignore endpoints
 roots=sp.intervals([poly(p) for p in ps],eps=sp.Rational(1,10**18),inf=0,sup=sp.Rational(1,3),strict=True)
 out=[];prev=(F(0),F(0));prev_poly=None
 for (a,b),ids in roots:
  a,b=F(a),F(b)
  if b<=0 or a>=F(1,3):continue
  assert prev[1]<a,(prev,(a,b))
  out.append((prev,(a,b),(prev[1]+a)/2,prev_poly,ps[next(iter(ids))]))
  prev=(a,b);prev_poly=ps[next(iter(ids))]
 if prev[1]<F(1,3):out.append((prev,(F(1,3),F(1,3)),(prev[1]+F(1,3))/2,prev_poly,None))
 return out,len(ps)

def sample_graph(vals,cvs,coeff,sample):
 elig=[i for i,c in enumerate(cvs) if all(ev(p,sample)>=0 for p in c)]
 d={i:[sign(ev(p,sample)) for p in vals[i]] for i in elig}
 masks={i:(sum((s>0)<<k for k,s in enumerate(d[i])),sum((s<0)<<k for k,s in enumerate(d[i]))) for i in elig}
 return elig,masks

@lru_cache(None)
def cross(i,j,pm):
 return prim(psum(mul(mul(VALS[i][k],VALS[j][k]),COEFF[k]) for k in range(len(COEFF)) if (pm>>k)&1))

def matrix_poly_det(A):
 n=len(A)
 if n==0:return ONE
 if n==1:return A[0][0]
 if n==2:return sub(mul(A[0][0],A[1][1]),mul(A[0][1],A[1][0]))
 return psum(scale(mul(A[0][j],matrix_poly_det([row[:j]+row[j+1:] for row in A[1:]])),(-1)**j) for j in range(n))

@lru_cache(None)
def cross_raw(i,j,pm):
 return psum(mul(mul(VALS[i][k],VALS[j][k]),COEFF[k]) for k in range(len(COEFF)) if (pm>>k)&1)

def exact_poly_factors(ps):
 factors=set()
 for p in ps:
  if len(p)<2:continue
  q=poly(prim(p))
  for f,k in q.factor_list()[1]:
   t=tuple(int(c) for c in reversed(f.all_coeffs()))
   if mobius(t)==0:factors.add(t)
 return factors

@lru_cache(None)
def cramer_products(indices,pm):
 A=[[cross_raw(i,j,pm) for j in indices] for i in indices]
 d=matrix_poly_det(A)
 if not d:return ()
 nums=[]
 for j in range(len(indices)):
  B=[row[:j]+[ONE]+row[j+1:] for row in A]
  n=matrix_poly_det(B)
  nums.append(prim(mul(d,n)))
 return tuple(nums)

def graph_for(s):
 elig,masks=sample_graph(VALS,CVS,COEFF,s);adj=defaultdict(set);n_adj=defaultdict(set);neg_edges=set();count=0
 for i0,i in enumerate(elig):
  p1,n1=masks[i]
  for j in elig[:i0+1]:
   p2,n2=masks[j]
   if p1&n2 or n1&p2:continue
   count+=1
   if i!=j:adj[i].add(j);adj[j].add(i)
   p=cross(i,j,p1&p2)
   if ev(p,s)<0:
    assert i!=j,(i,j,s)
    n_adj[i].add(j);n_adj[j].add(i);neg_edges.add((j,i))
 return elig,masks,adj,n_adj,neg_edges,count

def subsets_connected(adj,n_adj,neg_edges):
 sets={tuple(sorted(s)) for s in neg_edges}
 for d in range(2,5):
  yield from sorted(sets)
  if d==4:break
  nxt=set()
  for S in sets:
   for j in set.union(*(n_adj[i] for i in S))-set(S):
    if all(j in adj[i] for i in S):nxt.add(tuple(sorted(S+(j,))))
  sets=nxt

def main():
 global RAYS,VALS,CVS,COEFF,TERMS
 RAYS,VALS,CVS,COEFF,TERMS=setup()
 aps={p for row in VALS+CVS for p in row if len(p)>1 and mobius(p)==0}
 arrints,_=intervals_for(aps)
 badpols=set();pairs=0
 for _,_,s,_,_ in arrints:
  elig,masks=sample_graph(VALS,CVS,COEFF,s)
  for i0,i in enumerate(elig):
   p1,n1=masks[i]
   for j in elig[:i0+1]:
    p2,n2=masks[j]
    if p1&n2 or n1&p2:continue
    pairs+=1;p=cross(i,j,p1&p2)
    if p and mobius(p)!=1:badpols.add(p)
 print('rays',len(RAYS),'arrangement intervals',len(arrints),'pairs',pairs,'cross polynomials to factor',len(badpols),flush=True)
 facts=exact_poly_factors(badpols|aps);newints,_=intervals_for(facts)
 print('cross sign intervals',len(newints),'factors',len(facts),flush=True)
 unresolved=set();all_products=set();stats=Counter()
 for _,_,s,_,_ in newints:
  elig,masks,adj,n_adj,neg_edges,count=graph_for(s);stats['pairs']+=count;stats['negative_edges']+=len(neg_edges)
  for S in subsets_connected(adj,n_adj,neg_edges):
   pm=0
   for i in S:pm|=masks[i][0]
   stats['subsets']+=1
   ps=cramer_products(S,pm)
   if not ps:stats['identically singular']+=1;continue
   if any(not p or mobius(p)==1 for p in ps):stats['global excluded']+=1;continue
   assert any(ev(p,s)>=0 for p in ps),('negative stationary point',S,pm,s)
   unresolved.add(ps);all_products.update(ps);stats['unresolved']+=1
 more=exact_poly_factors(all_products)
 print('preliminary',stats,'distinct unresolved',len(unresolved),'extra factors',len(more),flush=True)
 finalints,n=intervals_for(facts|more);print('final refined intervals',len(finalints),'factor count',n,flush=True)
 tot=Counter()
 for _,_,s,_,_ in finalints:
  elig,masks,adj,n_adj,neg_edges,count=graph_for(s);tot['pairs']+=count;tot['negative_edges']+=len(neg_edges)
  for S in subsets_connected(adj,n_adj,neg_edges):
   pm=0
   for i in S:pm|=masks[i][0]
   tot['subsets']+=1
   ps=cramer_products(S,pm)
   if not ps or any(not p or mobius(p)==1 for p in ps):continue
   assert ps in unresolved,('missing product set',S,pm,s)
   assert any(ev(p,s)>=0 for p in ps),('negative stationary point',S,pm,s,ps)
   tot['stationary_exclusions']+=1
 print('PASS',tot,flush=True)

if __name__=='__main__':main()
