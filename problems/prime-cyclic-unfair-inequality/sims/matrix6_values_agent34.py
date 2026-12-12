#!/usr/bin/env python3
"""Exact coefficient filtering for (1,8) from C++ candidate gcd output.
No exponent cutoff; degree D<=3 follows from A34 analytic support theorem.
"""
from collections import Counter,defaultdict
from functools import lru_cache
from fractions import Fraction as Q
from itertools import combinations
import sympy as sp
import json,sys,time
X=sp.Symbol('x'); M=6

def matrix(k):
 E=[[] for _ in range(M)]; p=0
 for i in range(M):
  for j in range(M):
   if i!=j:
    if k>>p&1:E[i].append(j)
    p+=1
 return E

@lru_cache(maxsize=1000)
def cramer(k):
 E=matrix(k);A=[[int(i==j) for j in range(M)] for i in range(M)];tr=[0]
 for _ in range(M):
  A=[[sum(A[l][j] for l in E[i]) for j in range(M)] for i in range(M)];tr.append(sum(A[i][i] for i in range(M)))
 H=[0]*(M+1);H[M]=1
 for n in range(1,M+1):
  s=sum((-1)**(j-1)*H[M-n+j]*tr[j] for j in range(1,n+1));assert s%n==0;H[M-n]=s//n
 N=[[0]*M for _ in range(M)]
 for i in range(M):N[i][-1]=1
 for j in range(M-1,0,-1):
  for i in range(M):N[i][j-1]=H[j]-sum(N[l][j] for l in E[i])
 assert all(sum(N[l][0] for l in E[i])==H[0] for i in range(M))
 return E,H,N

def red(v,h):
 d=len(h)-1;v=list(v)+[0]*max(0,d-len(v))
 for k in range(len(v)-1,d-1,-1):
  c=v[k]
  if c:
   for i in range(d):v[k-d+i]-=c*h[i]
 return tuple(v[:d])
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def scale(a,s):return tuple(x*s for x in a)
def mul(a,b,h):
 d=len(h)-1;v=[0]*(2*d-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):v[i+j]+=x*y
 return red(v,h)
def iszero(a):return not any(a)
def det(A):
 d=len(A)
 if d==2:return A[0][0]*A[1][1]-A[0][1]*A[1][0]
 assert d==3
 return A[0][0]*(A[1][1]*A[2][2]-A[1][2]*A[2][1])-A[0][1]*(A[1][0]*A[2][2]-A[1][2]*A[2][0])+A[0][2]*(A[1][0]*A[2][1]-A[1][1]*A[2][0])

def div(a,b,h):
 d=len(h)-1;cols=[red([0]*i+list(b),h) for i in range(d)];A=list(map(list,zip(*cols)));D=det(A);assert D
 v=[]
 for j in range(d):
  B=[r.copy() for r in A]
  for i in range(d):B[i][j]=a[i]
  v.append(Q(det(B),D))
 return tuple(v)

@lru_cache(maxsize=None)
def roots(h):
 p=sp.Poly.from_list(list(reversed(h)),X,domain=sp.QQ)
 return tuple((Q(a),Q(b)) for (a,b),m in sp.polys.polytools.intervals(p,inf=0,sup=1,eps=sp.Rational(1,10**18)))
@lru_cache(maxsize=None)
def factors(c):
 p=sp.Poly.from_list(list(reversed(c)),X,domain=sp.QQ);out=[]
 for g,m in sp.factor_list(p)[1]:
  g=g.monic()
  if g.degree() not in (2,3) or any(t.q!=1 for t in g.all_coeffs()):continue
  h=tuple(int(t) for t in reversed(g.all_coeffs()))
  if roots(h):out.append(h)
 return tuple(out)
@lru_cache(maxsize=1000000)
def positive(v,h):
 p=sp.Poly.from_list(list(reversed(h)),X,domain=sp.QQ);ans=0
 if all(x==0 for x in v[1:]):return (1<<len(roots(h)))-1 if 0<v[0]<1 else 0
 for i,(lo,hi) in enumerate(roots(h)):
  for n in range(100):
   a=b=Q(0)
   for c in reversed(v):
    z=(a*lo,a*hi,b*lo,b*hi);a=min(z)+c;b=max(z)+c
   if 0<a and b<1:ans|=1<<i;break
   if b<=0 or a>=1:break
   aa,bb=sp.polys.polytools.refine_root(p,sp.Rational(lo),sp.Rational(hi),eps=sp.Rational(1,10**(20+2*n)));lo,hi=Q(aa),Q(bb)
  else:raise AssertionError(('unresolved positivity',h,v))
 return ans

@lru_cache(maxsize=None)
def vals(h):
 return red([0,1],h),red([1,-1],h),red([1,-1,1],h)
def masks(v,h):
 T=vals(h)[2];d=len(h)-1;S=[(0,)*d]*(1<<M);out=[]
 for s in range(1,1<<M):
  i=(s&-s).bit_length()-1;S[s]=add(S[s&(s-1)],v[i]);
  if S[s]==T:out.append(s)
 return out

def admissible(k,h,v,stat):
 d=len(h)-1
 if any(any(Q(c).denominator!=1 for c in z) for z in v):stat['non-Z[a]']+=1;return None
 v=tuple(tuple(int(c) for c in z) for z in v)
 if sum(z in vals(h) for z in v)<2:stat['boundary']+=1;return None
 ma=masks(v,h)
 if not ma:stat['subset']+=1;return None
 ps=(1<<len(roots(h)))-1
 for z in v:ps&=positive(z,h)
 if not ps:stat['nonpositive']+=1;return None
 stat['positive']+=1
 return v,ps,ma

def evalint(h,t):
 x=0
 for c in reversed(h):x=x*t+c
 return x

def gate(k,h,v,ps,ma,stat):
 d=len(h)-1;a,b,T=vals(h);vv=v+(b,b)
 pp=[(-1)**(d-1)*z[d-1] for z in vv if z[d-1]];s=sum(pp)
 if not 1<=len(pp)<=8-2*(d-2) or pp.count(1)<2:stat['P support/endpoints']+=1;return None
 if s<=0:stat['P(1)<=0']+=1;return None
 if -(d-1) not in pp:stat['required negative P coeff']+=1;return None
 if all(z==b for z in v):stat['uniform']+=1;return None
 tau=-h[-2];u=None
 if d==3:
  num=-sum(z[1] for z in vv);q=Q(num,s)-tau
  if q.denominator!=1 or q<2:stat['U sum']+=1;return None
  u=int(q)
  B1=div(red([(-1)**d*evalint(h,-u)*s],h),red([u,1],h),h)
  V=tuple(sum(z[i] for z in vv) for i in range(d));dif=sub(B1,V)
  if any(dif[1:]) or Q(dif[0]).denominator!=1 or dif[0]<2:stat['B sum']+=1;return None
  if u>2 and len(pp)>5:stat['interior extra bound']+=1;return None
  if u==2:
   E=matrix(k);deg=list(map(len,E))
   if max(deg)>2 or deg.count(1)<2 or any(i in E[j] for i in range(M) for j in E[i]):stat['binomial geometry']+=1;return None
 stat['gate survivors']+=1
 return {'key':k,'h':h,'v':v,'roots':ps,'masks':ma,'P':pp,'U':u}

# Exact RREF over Q[a], including all singular boundary choices.  If the base
# rank is five, one nonconstant boundary determines the last free variable.
# If lower rank, impose two boundary equations and the endpoint subset;
# unresolved positive-dimensional affine sets are retained, never discarded.
def rref(A,h,cols):
 A=[list(r) for r in A];row=0;piv=[]
 for i in range(cols):
  k=next((k for k in range(row,len(A)) if not iszero(A[k][i])),None)
  if k is None:continue
  A[row],A[k]=A[k],A[row];inv=div(red([1],h),A[row][i],h);A[row]=[mul(z,inv,h) for z in A[row]]
  for k in range(len(A)):
   if k==row or iszero(A[k][i]):continue
   c=A[k][i];A[k]=[sub(z,mul(c,w,h)) for z,w in zip(A[k],A[row])]
  piv.append(i);row+=1
  if row==len(A):break
 if any(all(iszero(z) for z in r[:cols]) and not iszero(r[-1]) for r in A):return None,[]
 return A,piv

def singular(k,h,stat):
 E,H,N=cramer(k);a,b,T=vals(h);z=red([0],h);one=red([1],h)
 assert iszero(red(H,h)) and all(iszero(red(n,h)) for n in N)
 A=[[a if i==j else one if j in E[i] else z for j in range(M)]+[one] for i in range(M)]
 rr,piv=rref(A,h,M)
 if rr is None:stat['singular inconsistent']+=1;return [],[]
 free=[i for i in range(M) if i not in piv];rank=len(piv);stat['singular rank'+str(rank)]+=1
 # Express all coordinates v_i = c_i + sum_f t_f slope_if.
 f=len(free);slopes=[[z]*f for _ in range(M)];c=[z]*M
 for i,j in enumerate(free):slopes[j][i]=one
 for i,j in enumerate(piv):c[j]=rr[i][-1];slopes[j]=[scale(rr[i][k],-1) for k in free]
 if k==106312241 and h==(-1,1,1):
  assert f==1 and tuple(c)==(b,b,a,a,z,b)
  assert tuple(row[0] for row in slopes)==(z,z,scale(a,-1),scale(a,-1),one,z)
 opts=[]
 for i in range(M):
  for v in (a,b,T):
   rhs=sub(v,c[i]);
   if any(not iszero(w) for w in slopes[i]) or iszero(rhs):opts.append((i,v,slopes[i]+[rhs]))
 out=set();unknown=[]
 # two boundary equations at distinct vertices, then one subset-sum equation
 for i,v,e in opts:
  for j,w,g in opts:
   if j<=i:continue
   R,p=rref([e,g],h,f)
   if R is None:continue
   if len(p)==f:
    t=[R[i][-1] for i in range(f)];out.add(tuple(add(c[i],sumfield((mul(slopes[i][j],t[j],h) for j in range(f)),z)) for i in range(M)));continue
   for s in range(1,1<<M):
    inds=[i for i in range(M) if s>>i&1]
    q=[sumfield((slopes[i][j] for i in inds),z) for j in range(f)]+[sub(T,sumfield((c[i] for i in inds),z))]
    R2,p2=rref([*R,q],h,f)
    if R2 is None:continue
    if len(p2)!=f:unknown.append((k,h,i,j,s,len(p2),f,v,w));continue
    t=[R2[i][-1] for i in range(f)];out.add(tuple(add(c[i],sumfield((mul(slopes[i][j],t[j],h) for j in range(f)),z)) for i in range(M)))
 return sorted(out),unknown

def sumfield(it,z):
 for v in it:z=add(z,v)
 return z

def classify_residual(surv,unknown):
 c=Counter()
 for o in surv:
  h=tuple(o['h']);v=tuple(map(tuple,o['v']));E=matrix(o['key'])
  if h==(-1,1,1):
   if min(o['P'])>=-1:
    assert all(z[0]>=0 for z in v) and -1 in o['P']
    c['golden nonnegative constant']+=1;continue
   assert sorted(v)==sorted([(-1,2),(-1,2),(0,1),(2,-3),(2,-3),(2,-2)])
   i=v.index((0,1));assert sorted(v[j] for j in E[i])==sorted([(-1,2),(-1,2),(2,-3)])
   c['golden signed exception']+=1;continue
  assert h==(-1,3,-2,1) and o['U']==3
  assert sum(z in vals(h) for z in v)==2 and v.count((0,1,0))==2
  c['cubic two interior units']+=1
 for k,h,i,j,s,rank,f,v,w in unknown:
  assert k==106312241 and h==(-1,1,1) and rank==0 and f==1
  assert i in (0,1,5) and j in (0,1,5) and i!=j and v==w==(1,-1)
  assert s in (3,33,34) and all(set(matrix(k)[l])==set((0,1,5))-{l} for l in (0,1,5))
  c['singular affine b triangle']+=1
 assert c==Counter({'golden nonnegative constant':101,'golden signed exception':2,'cubic two interior units':2,'singular affine b triangle':9}),c
 print('EXACT RESIDUAL TYPES',dict(c),flush=True)
 print('PASS: every candidate has one of the analytically excluded types.',flush=True)


def main():
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('file');ap.add_argument('--slot',type=int,default=0);ap.add_argument('--slots',type=int,default=1);ap.add_argument('--out',default='matrix6_values.json');args=ap.parse_args()
 counts=Counter();seen=set();surv=[];unknown=[];start=time.monotonic()
 for line in open(args.file):
  a=line.split();k=int(a[0]);typ=a[1];co=tuple(map(int,a[2:]));
  if k%args.slots!=args.slot:continue
  counts['gcd lines']+=1
  for h in factors(co):
   if (k,h,typ) in seen:continue
   seen.add((k,h,typ));counts[typ+' pairs']+=1
   E,H,N=cramer(k);hh=red(H,h)
   if typ=='N':
    if iszero(hh):counts['N singular']+=1;continue
    vs=[tuple(div(red(n,h),hh,h) for n in N)]
   else:
    vs,un=singular(k,h,counts);unknown.extend(un)
   for v in vs:
    g=admissible(k,h,v,counts)
    if g is None:continue
    o=gate(k,h,*g,counts)
    if o is not None:surv.append(o)
  if counts['gcd lines']%10000==0:print('progress',dict(counts),'time',time.monotonic()-start,flush=True)
 print('FINAL',dict(counts),'unknown',len(unknown),'survivors',len(surv),'seconds',time.monotonic()-start,flush=True)
 if args.slots==1:
  assert counts==Counter({'gcd lines':150920,'N pairs':30749,'positive':6760,'required negative P coeff':6207,'gate survivors':105,'nonpositive':16976,'P support/endpoints':317,'N singular':374,'non-Z[a]':7442,'P(1)<=0':131,'S pairs':310,'singular rank5':310,'subset':69}),counts
  classify_residual(surv,unknown)
 # JSON conversion keeps Fraction-valued boundary entries exact as strings.
 json.dump({'stats':counts,'survivors':surv,'unknown':unknown},open(args.out,'w'),default=str)
if __name__=='__main__':main()
