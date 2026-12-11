#!/usr/bin/env python3
"""All-order two-class certificate at D<=16; exact rational and modular arithmetic.
Requires sympy and the existing cone_defect_certificate8.py."""
from fractions import Fraction as Q
from itertools import combinations,product
from functools import lru_cache
from math import gcd,isqrt
from sympy import factorint
import cone_defect_certificate8 as dc
INF=10**9

def divisors(n):
 return [x for i in range(1,isqrt(n)+1)if n%i==0 for x in ([i]if i*i==n else [i,n//i])]

def all_two(D):
 for dL in range(2,D+1):
  for dH in range(1,dL):
   delta=dL-dH
   for g in divisors(delta):
    if g<2:continue
    h=delta//g
    for j in range(1,g):
     c=dH+j*h+2; A=j*(g-j)*h+g-2*j
     for L in divisors(A*c):
      s=c+L;k=s-dL-1;l=s-dH-1
      if k<3 or gcd(k+1,l+1)!=g:continue
      a=(k+1)//g*j-1;b=(l+1)//g*(g-j)-1
      if min(a,b)<1 or s*a%(a+b):continue
      NH=s*a//(a+b);NL=s-NH;u=k-a;v=l-b
      if min(u,v)<1 or NL<u+1 or NH<v+1 or NL<b or NH<a:continue
      if NL*u%2 or NH*v%2:continue
      yield s,(k,l),Q(k*NL+l*NH,s),(NL,NH),[(u,a),(b,v)]

@lru_cache(maxsize=16384)
def factors(n):return set(factorint(abs(n))) if abs(n)>1 else set()
def primes(xs):
 return set().union(*(factors(x.numerator)|factors(x.denominator)for x in xs if x))
def val(x,p):
 if not x:return INF
 return dc.val(x,p)

def global_gate(s,S,K,N,P,R):
 z=[Q(1,k+1)for k in S];t=Q(1,s);h=2*t/(K+2)
 C=[[1/(1-x-y)for y in z]for x in z]
 B=[1/(1-t-z[i])+sum(P[i][r]*C[i][r]for r in range(2))for i in range(2)]
 D=[(1-t-x)*(x+t-h)for x in z];U=[[(1-2*t)*(t-h/2)+(x-t)*(y-t)for y in z]for x in z]
 for p in primes(B+D+sum(C,[])+sum(U,[])):
  b=[val(x,p)for x in B];c=val(C[0][1],p)
  diag=[val(C[i][i],p)-b[i] if P[i][i] else INF for i in range(2)]
  cyc=2*c-b[0]-b[1]
  if min(diag+[cyc])<=0:continue
  for i in range(2):
   if val(D[i],p)!=-b[i]:return (p,'global diagonal',i,val(D[i],p),-b[i])
   if P[i][i] and val(U[i][i],p)<-b[i]+min(diag[i],cyc):return(p,'global same edge',i)
  if val(U[0][1],p)<c-b[0]-b[1]:return(p,'global cross edge')
 return None

def column_gate(s,S,K,N,P,R,j):
 m,Z,C0,C1,Lam,C,F=dc.data(s,S,K,N,P,R,j)
 cap,low=dc.caps(m,F,N,j)
 T=[m[i]*C1[i]-Lam[i]*Z[i]for i in range(2)]
 iv=dc.intervals(s,S,K,N,P,R,j)
 L,U=iv[-2:]if iv is not None else ([0,0],[0,0])
 allow=[[cap[i][r]>0 and cap[r][i]>0 for r in range(2)]for i in range(2)]
 if iv is not None:
  for i in range(2):
   if 2*C[i][i]*L[i]>T[i]:allow[i][i]=False
  if C[0][1]*L[1]>T[0]or C[1][0]*L[0]>T[1]:allow[0][1]=allow[1][0]=False
 for p in primes(Z+C1+Lam+sum(C,[])+T):
  b=[val(x,p)for x in Lam];c=val(C[0][1],p)
  diag=[val(C[i][i],p)-b[i] if allow[i][i] else INF for i in range(2)]
  cross=allow[0][1]
  cyc=2*c-b[0]-b[1] if cross else INF
  if any(diag[i]<=0 for i in range(2)if m[i])or cyc<=0:continue
  rhs=[val(C1[i],p)-b[i] for i in range(2)]
  lb=[min(rhs[i],c-b[i]+rhs[1-i])if cross else rhs[i]for i in range(2)]
  for i in range(2):
   if not m[i]:continue
   if val(Z[i],p)<lb[i]:return(p,'column class sum',j,i,val(Z[i],p),lb[i])
   err=min(diag[i]+lb[i],c-b[i]+lb[1-i]if cross else INF)
   if val(Z[i]-m[i]*C1[i]/Lam[i],p)<err:return(p,'column residue',j,i)
   tlb=min(val(C[i][i],p)+lb[i] if allow[i][i]else INF,c+lb[1-i] if cross else INF)
   if val(T[i],p)<tlb:return(p,'column overlap valuation',j,i)
 return None

def mod(x,p):
 x=Q(x);assert x.denominator%p!=0
 return x.numerator*pow(x.denominator,-1,p)%p

def rank_consistent(A,rhs,p):
 n=len(A[0]) if A else 0
 a=[[(v%p) for v in row]+[b%p]for row,b in zip(A,rhs)];r=0
 for j in range(n):
  i=next((i for i in range(r,len(a))if a[i][j]),None)
  if i is None:continue
  a[i],a[r]=a[r],a[i]
  inv=pow(a[r][j],-1,p);a[r]=[v*inv%p for v in a[r]]
  for i in range(r+1,len(a)):
   if a[i][j]:v=a[i][j];a[i]=[(x-v*y)%p for x,y in zip(a[i],a[r])]
  r+=1
 return r, all(not row[-1] for row in a[r:])

@lru_cache(maxsize=256)
def graphs(m,lo,hi,ec):
 # Labeled enumeration only of same-class blocks of at most six vertices.
 ed=list(combinations(range(m),2));out=[]
 for mask in range(1<<len(ed)):
  if mask.bit_count() not in ec:continue
  deg=[0]*m;A=[[0]*m for _ in range(m)]
  for j,(u,v) in enumerate(ed):
   if mask>>j&1:deg[u]+=1;deg[v]+=1;A[u][v]=A[v][u]=1
  if min(deg,default=0)<lo or max(deg,default=0)>hi:continue
  out.append(tuple(tuple(r)for r in A))
 return out

def edge_count_sets(m,Z,C1,Lam,C,cap,low,L,U):
 a=[range((m[i]*low[i][i]+1)//2, m[i]*cap[i][i]//2+1)for i in range(2)]
 b=range(max(m[0]*low[0][1],m[1]*low[1][0]),min(m[0]*cap[0][1],m[1]*cap[1][0])+1)
 E=[set(),set()];X=set()
 for e0,e1,e01 in product(*a,b):
  EE=[[2*e0,e01],[e01,2*e1]]
  if all(sum(C[i][r]*L[r]*EE[i][r]for r in range(2))<=m[i]*C1[i]-Lam[i]*Z[i]<=sum(C[i][r]*U[r]*EE[i][r]for r in range(2))for i in range(2)):
   E[0].add(e0);E[1].add(e1);X.add(e01)
 return E,X

def block_gate(s,S,K,N,P,R,j,maxm=6):
 iv=dc.intervals(s,S,K,N,P,R,j)
 if iv is None:return None
 m,Z,C0,C1,Lam,C,cap,low,L,U=iv
 E,X=edge_count_sets(m,Z,C1,Lam,C,cap,low,L,U)
 if not X:return ('no E',j)
 if not all(m):return None
 for p in sorted(primes(Z+C1+Lam+sum(C,[]))):
  b=[min(val(Lam[i],p),val(C[i][i],p)if max(E[i]) else INF)for i in range(2)]
  c=val(C[0][1],p)
  if 2*c-b[0]-b[1]<=0:continue
  w=[min(val(C1[i],p)-b[i],val(Z[i],p))for i in range(2)]
  w=[min(w[i],c-b[i]+w[1-i])for i in range(2)]
  cross=[c-b[i]+w[1-i]-w[i]for i in range(2)]
  assert min(cross)>=0 and max(cross)>0
  full=[];consistent=[];nn=[]
  for i in range(2):
   alpha=mod(Lam[i]*Q(p)**(-b[i]),p)
   beta=mod(C[i][i]*Q(p)**(-b[i]),p)if max(E[i]) else 0
   rhs=mod(C1[i]*Q(p)**(-b[i]-w[i]),p);zz=mod(Z[i]*Q(p)**(-w[i]),p)
   if beta==0 and alpha:
    full.append(True);consistent.append((m[i]*rhs-zz*alpha)%p==0);nn.append(1)
    continue
   if m[i]>maxm:full.append(False);consistent.append(True);nn.append(-1);continue
   gs=graphs(m[i],low[i][i],cap[i][i],tuple(sorted(E[i])))
   fs=True;cs=False
   for A in gs:
    M=[[ (alpha if r==h else beta*A[r][h])%p for h in range(m[i])]for r in range(m[i])]
    rk,ok=rank_consistent(M+[[1]*m[i]],[rhs]*m[i]+[zz],p)
    fs &= rk==m[i];cs |= ok
    if not fs and cs:break
   full.append(fs);consistent.append(cs);nn.append(len(gs))
  if all(full)and any(cross[i]>0 and not consistent[i]for i in range(2)):
   return('block congruence',j,p,b,w,cross,nn)
 return None

if __name__=='__main__':
 import sys,time
 Dmax=int(sys.argv[1]) if len(sys.argv)>1 else 16
 assert Dmax in (15,16)
 surv=[];counts=[0]*7;t=time.monotonic()
 for s,S,K,N,P in all_two(Dmax):
  counts[0]+=1
  R=dc.quotient(s,S,K,N,P)
  if R is None:continue
  counts[1]+=1
  if global_gate(s,S,K,N,P,R):continue
  counts[2]+=1
  if not all(dc.overlap_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  counts[3]+=1
  if not all(dc.interval_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  counts[4]+=1
  if any(column_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  counts[5]+=1
  v=next((v for j in (1,0)if(v:=block_gate(s,S,K,N,P,R,j))),None)
  if v:print('EXCLUDE',s,S,N,v);continue
  counts[6]+=1;surv.append((s,S,N))
 print('counts',counts,'time',time.monotonic()-t,'surv',surv)
 assert surv==([(18,(3,5),(12,6))] if Dmax==15 else [(18,(3,5),(12,6)),(34,(17,19),(18,16))])
 # A94 weighted-cycle / exact quotient gate excludes the (3,5) profile at s=18.
 surv.remove((18,(3,5),(12,6)))
 print('after A94:',surv)
