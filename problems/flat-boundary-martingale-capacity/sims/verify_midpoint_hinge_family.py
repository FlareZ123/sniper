"""Exact certificate for the full isosceles midpoint hinge sector.
Run with Python 3 (stdlib only), without -O. No LP solver or floating arithmetic.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from functools import total_ordering
import itertools, math, json, time
from pathlib import Path

SAMPLE=Q(53,10);cmp_set=set()
@total_ordering
@dataclass(frozen=True)
class L:
 a:Q=Q(0);b:Q=Q(0)
 def __post_init__(self):
  object.__setattr__(self,'a',Q(self.a));object.__setattr__(self,'b',Q(self.b))
 @staticmethod
 def c(z):return z if isinstance(z,L) else L(z)
 def __add__(self,z):z=L.c(z);return L(self.a+z.a,self.b+z.b)
 __radd__=__add__
 def __neg__(self):return L(-self.a,-self.b)
 def __sub__(self,z):return self+-L.c(z)
 def __rsub__(self,z):return L.c(z)+-self
 def __mul__(self,z):z=L.c(z);assert not self.b or not z.b;return L(self.a*z.a,self.b*z.a+self.a*z.b)
 __rmul__=__mul__
 def __truediv__(self,z):z=L.c(z);assert not z.b;return L(self.a/z.a,self.b/z.a)
 def ev(self,r):return self.a+self.b*r
 def __eq__(self,z):z=L.c(z);return self.a==z.a and self.b==z.b
 def __lt__(self,z):
  w=self-L.c(z);e=w.ev(SAMPLE)
  if w.a or w.b:
   assert e,('exceptional',w,SAMPLE)
   cmp_set.add(w if e>0 else -w)
  return e<0
Z=L();O=L(1);r=L(0,1);A=r-1

def poly_mesh(sample,k=1,extra=False):
 global SAMPLE,cmp_set
 SAMPLE=Q(sample);cmp_set=set();A0=A.ev(SAMPLE)
 xx=[L(Q(i,k))for i in range(math.floor(A0*k)+1)]+[A]
 assert all(a<b for a,b in zip(xx,xx[1:]))
 # horizontal and vertical grid, diagonal sums at step 1/k and r plus optionally shifted grid
 zz=[L(Q(i,k))for i in range(1,math.floor(SAMPLE*k)+1)]+[r]
 if extra:zz+= [r-Q(i,k)for i in range(1,math.floor(SAMPLE*k)+1)]
 zz=sorted(set([Z]+[z for z in zz if Z<z<=r]))
 pol=[];orig=[]
 for a,b in zip(xx,xx[1:]):
  for c,e in zip(xx,xx[1:]):
   if a+c>=r:continue
   for lo,hi in zip(zz,zz[1:]):
    if hi<=a+c or lo>=b+e:continue
    # polygon vertices from intersections of 6 boundary lines
    verts=[]
    for t,s in itertools.product((a,b),(c,e)):
     if lo<=t+s<=hi:verts.append((t,s))
    for d in (lo,hi):
     for t in (a,b):
      s=d-t
      if c<=s<=e:verts.append((t,s))
     for s in (c,e):
      t=d-s
      if a<=t<=b:verts.append((t,s))
    verts=sorted(set(verts))
    assert len(verts)>=3
    pol.append((a,b,c,e,lo,hi,verts));orig.append((a,c))
 # projection breakpoints
 tt=sorted(set([Z,O,A,r]+[v for *_,T in pol for x,y in T for v in (x,y,x+y)]))
 # each slice: fixed boundary lines from poly constraints, transverse coordinates affine in x and r
 # store endpoint affine in r for x=lo,mid,hi for each interval
 rows=[[]for _ in range(6*(len(tt)-1))];pairs=[];verts=[]
 dic={tuple(T):i for i,(*_,T)in enumerate(pol)}
 assert len(dic)==len(pol)
 for j,(a,b,c,e,lo,hi,T)in enumerate(pol):
  for t,s in T:verts.append((j,t-a,s-c))
  j2=dic[tuple(sorted((y,x)for x,y in T))]
  if j<=j2:
   for t,s in T:pairs.append((j,t-a,s-c,j2,s-c,t-a))
  for m in range(3):
   ps=[x if m==0 else y if m==1 else x+y for x,y in T]
   pmin,pmax=min(ps),max(ps)
   for i,(l,h)in enumerate(zip(tt,tt[1:])):
    if l<pmin or h>pmax:continue
    mid=(l+h)/2
    # transverse interval: y for m0, x for m1, x for m2
    if m==0:lower=[lambda x:c,lambda x:lo-x];upper=[lambda x:e,lambda x:hi-x]
    elif m==1:lower=[lambda x:a,lambda x:lo-x];upper=[lambda x:b,lambda x:hi-x]
    else:lower=[lambda x:a,lambda x:x-e];upper=[lambda x:b,lambda x:x-c]
    lf=max(lower,key=lambda f:f(mid));uf=min(upper,key=lambda f:f(mid))
    assert lf(mid)<uf(mid),(j,m,i,lf(mid),uf(mid))
    for z,x in enumerate((l,mid,h)):
     u,v=lf(x),uf(x);assert all(u>=f(x) for f in lower) and all(v<=f(x) for f in upper) and u<=v
     w=v-u;mean=(u+v)/2
     if m==0:p=x-a;q=mean-c
     elif m==1:p=mean-a;q=x-c
     else:p=mean-a;q=x-mean-c
     # contribution w*(b0+b1*p+b2*q)
     row=6*i+2*z
     if m==0:rows[row].append((j,1,w,p,q));rows[row+1].append((j,1,w,p,q))
     else:rows[row+1].append((j,1 if m==1 else -1,w,p,q))
 # record geometry interval
 low=Q(3);high=Q(6)
 for w in cmp_set:
  if w.b>0:low=max(low,-w.a/w.b)
  if w.b<0:high=min(high,-w.a/w.b)
 return pol,tt,rows,verts,pairs,low,high

ZERO=Q(0);ONE=Q(1)
def bp(a,b):
 m,n=len(a)-1,len(b)-1;c=[ZERO]*(m+n+1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):
   c[i+j]+=x*y*Q(math.comb(m,i)*math.comb(n,j),math.comb(m+n,i+j))
 return c

def elev(a,n):
 assert n>=len(a)-1
 return bp(a,[ONE]*(n-len(a)+2))

def add(row,i,z):
 if z:
  w=row.get(i,ZERO)+z
  if w:row[i]=w
  elif i in row:del row[i]

def build(lo,hi,deg=2,factor=False):
 sample=(lo+hi)/2
 pol,tt,rows,verts,pairs,low,high=poly_mesh(sample,1,True)
 assert low<=lo<hi<=high
 N0=len(pol)*3*(deg+1);ng=len(verts)+len(pairs);N=N0+(2*ng if factor else 0)
 # each row is sparse coefficient dict; rhs separately
 eq=[];rhs=[];D=[3*(2*lo-1),3*(2*hi-1)];R=[lo,hi];R2=bp(R,R);dd=[2*lo/3,2*hi/3]
 lin=lambda x:[x.ev(lo),x.ev(hi)]
 for i,row in enumerate(rows):
  e=[{}for _ in range(deg+3)]
  for j,sg,w,p,q in row:
   for l,x in enumerate((O,p,q)):
    wpx=[sg*z for z in bp(lin(w),lin(x))]
    for m in range(deg+1):
     B=[ZERO]*(deg+1);B[m]=ONE
     for k,c in enumerate(bp(wpx,B)):add(e[k],j*3*(deg+1)+l*(deg+1)+m,c)
  a,b=tt[i//6:i//6+2];mid=(a+b)/2;x=(a,mid,b)[(i%6)//2];X=lin(x)
  if i%2==0:B=elev(R2,deg+2) if mid<A else [ZERO]*(deg+3)
  else:
   B=elev(bp(D,[u-v for u,v in zip(dd,X)]),deg+2)
   if mid<A:
    C=elev(bp(R2,lin(max(Z,1-x))),deg+2)
   else:
    C=elev(bp(R2,lin(r-x-max(Z,x-A))),deg+2)
   B=[u-v for u,v in zip(B,C)]
  eq.extend(e);rhs.extend(B)
 # Bernstein inequalities of degree deg+1
 U=[];v=[]
 def add_vertex(row,j,t,s,sg,k):
  for l,x in enumerate((O,t,s)):
   if k<=deg:add(row,j*3*(deg+1)+l*(deg+1)+k,sg*Q(deg+1-k,deg+1)*x.ev(lo))
   if k>0:add(row,j*3*(deg+1)+l*(deg+1)+k-1,sg*Q(k,deg+1)*x.ev(hi))
 for i,(j,t,s)in enumerate(verts):
  for k in range(deg+2):
   row={};add_vertex(row,j,t,s,-1,k);U.append(row);v.append(ZERO)
 for i,(j,t,s,j2,t2,s2)in enumerate(pairs):
  for k in range(deg+2):
   row={};add_vertex(row,j,t,s,1,k);add_vertex(row,j2,t2,s2,1,k);U.append(row);v.append(D[0]+(D[1]-D[0])*Q(k,deg+1))
 if factor:
  assert (lo,hi,deg)==(Q(5),Q(11,2),2)
  H=[u-w for u,w in zip(elev(D,2),R2)]
  assert H==[Q(2),Q(1),Q(-1,4)]
  for i in range(ng):
   for j in range(2):
    B=[ZERO,ZERO];B[j]=ONE
    for k,c in enumerate(bp(H,B)):add(U[4*i+k],N0+2*i+j,c)
  for i in range(2*ng):U.append({N0+i:-ONE});v.append(ZERO)
 assert all(w.ev(lo)>=0 and w.ev(hi)>=0 for w in cmp_set)
 return N,eq,rhs,U,v,(pol,tt,rows,verts,pairs)

def mat_eval(rows,x):return [sum(a*x[j]for j,a in row.items())for row in rows]

def eliminate(rows,b,N,free_values):
 """Sparse exact elimination with minimum-fill pivot choice, full consistency."""
 rows=[dict(row) for row in rows]
 for r,v in zip(rows,b):
  if v:r[N]=v
 # remove duplicate rows (normalize proportional rows once)
 M=[];seen=set()
 for r in rows:
  if not r:continue
  k=min(r)
  if k==N:raise RuntimeError('inconsistent initial row')
  w=r[k];r={j:v/w for j,v in r.items()};key=tuple(sorted(r.items()))
  if key not in seen:seen.add(key);M.append(r)
 cols=[set()for _ in range(N)]
 for i,r in enumerate(M):
  for j in r:
   if j<N:cols[j].add(i)
 live=set(range(len(M)));unused=set(range(N));piv=[];t0=time.time()
 while live:
  # find a low fill pivot, prefer row with few entries
  j=min((j for j in unused if cols[j]),key=lambda j:(len(cols[j]),j),default=None)
  if j is None:
   if any(M[i].get(N,ZERO) for i in live):raise RuntimeError('inconsistent')
   break
  # choose minimum row fill across fewest-density columns
  mn=len(cols[j]);cand=[j2 for j2 in unused if 0<len(cols[j2])<=mn+2]
  i,j=min(((i,j)for j in cand for i in cols[j]),key=lambda ij:((len(M[ij[0]])-1)*(len(cols[ij[1]])-1),len(M[ij[0]]),len(cols[ij[1]]),M[ij[0]][ij[1]].numerator.bit_length()+M[ij[0]][ij[1]].denominator.bit_length(),ij))
  r=M[i];w=r[j];r={k:v/w for k,v in r.items()};M[i]=r
  # remove pivot row from active columns
  for k in r:
   if k<N:cols[k].remove(i)
  live.remove(i);unused.remove(j);piv.append((j,r))
  for i2 in list(cols[j]):
   r2=M[i2];w=r2[j]
   for k,v in r.items():
    a=r2.get(k,ZERO)-w*v
    if a:
     if k not in r2 and k<N:cols[k].add(i2)
     r2[k]=a
    elif k in r2:
     if k<N:cols[k].remove(i2)
     del r2[k]
   if not r2:live.remove(i2)
   elif len(r2)==1 and N in r2:raise RuntimeError('inconsistent elimination')
  if len(piv)%50==0:print('rank',len(piv),'live',len(live),'maxrow',max((len(M[i])for i in live),default=0),'time',time.time()-t0,flush=True)
 print('rank final',len(piv),'free',len(unused),'time',time.time()-t0,flush=True)
 def backsolve(free):
  x=[ZERO]*N
  assert len(free)==len(unused)
  for j,v in zip(sorted(unused),free):x[j]=Q(v)
  for j,row in reversed(piv):x[j]=row.get(N,ZERO)-sum(w*x[k]for k,w in row.items()if k<N and k!=j)
  return x
 return backsolve(free_values)



def reconstruct(recipe):
 lo,hi=Q(recipe['lo']),Q(recipe['hi']);factor=recipe['factor']
 N,e,b,u,v,meta=build(lo,hi,factor=factor)
 mask=int(recipe['active'],16);assert 0<=mask<1<<len(u)
 active=[i for i in range(len(u))if (mask>>i)&1]
 x=eliminate(e+[u[i]for i in active],b+[v[i]for i in active],N,recipe['free'])
 assert mat_eval(e,x)==b
 assert all(a<=b for a,b in zip(mat_eval(u,x),v))
 print('EXACT POLYNOMIAL PASS',lo,hi,'cells',len(meta[0]),'knots',len(meta[1]),'equalities',len(e),'inequalities',len(u),'vars',N,flush=True)
 return x,(N,e,b,u,v,meta)

if __name__=='__main__':
 recipes=json.loads(Path(__file__).with_name('midpoint-hinge-family-cert.json').read_text())
 assert [(Q(x['lo']),Q(x['hi']),x['factor']) for x in recipes]==[(Q(17,5),Q(7,2),False),(Q(7,2),Q(4),False),(Q(4),Q(9,2),False),(Q(9,2),Q(5),False),(Q(5),Q(11,2),True)]
 for recipe in recipes:reconstruct(recipe)
