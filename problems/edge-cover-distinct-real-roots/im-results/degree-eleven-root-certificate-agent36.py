#!/usr/bin/env python3
"""Exact necessary equality conditions for minimum-degree edge-cover roots.
Coefficients ascending. Candidate enumeration can contain spurious factors.
"""
from fractions import Fraction as F
from math import comb, gcd, lcm, prod
from functools import lru_cache
from collections import Counter
import sys

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return tuple(c)
def mod(a,b):
 c=list(a)+[0]*max(0,len(b)-1-len(a))
 for i in range(len(c)-1,len(b)-2,-1):
  q=c[i]
  for j,x in enumerate(b):c[i-len(b)+1+j]-=q*x
 return tuple(c[:len(b)-1])
def multiply(fs):
 p=(1,)
 for f in fs:p=mul(p,f)
 return p
@lru_cache(None)
def moments(f,n):
 a=f[::-1];p=[len(f)-1];m=len(f)-1
 for j in range(1,n+1):
  p.append(-sum(a[i]*p[j-i] for i in range(1,min(j-1,m)+1))-(j*a[j] if j<=m else 0))
 return tuple(p[1:])

def valid(fs,d,stats):
 fs=((-1,1),)+tuple(fs);P=multiply(fs)
 if not -2*d<=P[0]<0:return False
 c1=sum(i*a for i,a in enumerate(P));
 if not 0<c1<=2*d:return False
 stats['norm']+=1
 h=[1];R=P[::-1]
 for j in range(1,d-1):
  h.append(-sum(R[i]*h[j-i] for i in range(1,j+1)))
  if h[-1]<0:return False
 if sum(F(c1*x,d+j) for j,x in enumerate(h))>2:return False
 stats['moments']+=1
 XP=tuple(i*a for i,a in enumerate(P))
 rs=[mod(XP,f) for f in fs]
 if any(r[0]<=0 or any(r[1:]) for r in rs):return False
 stats['residue']+=1
 print('SURVIVOR',fs, 'P',P,'residue constants',[r[0] for r in rs], 'h',h,'c1',c1,flush=True)
 assert P==(-1,)+(0,)*(d-1)+(1,), ('NONUNITY',fs,P)
 return True

@lru_cache(None)
def factors(m,d):
 if m==1:return tuple((a,1) for a in range(1,4))
 if m==2:return tuple((u,a,1) for u in range(1,min(9,2*d)+1) for a in range(-6,7) if a*a<4*u and 1<=u+a+1<=2*d)
 if m==3:
  fs=[]
  for u in range(1,min(27,2*d)+1):
   for a in range(-9,10):
    for ev in range(1,2*d+1):
     b=ev-1-u-a
     if abs(b)>27:continue
     disc=a*a*b*b-4*b**3-4*a**3*u-27*u*u+18*a*b*u
     if disc>=0:continue
     if any(v**3+a*v*v+b*v+u==0 for v in range(-u,u+1) if v and u%v==0):continue
     fs.append((u,b,a,1))
  return tuple(fs)
 if m==4:
  fs=[]
  for u in range(1,min(81,2*d)+1):
   for a in range(-6,13):
    for b in range(-54,55):
     for ev in range(1,2*d+1):
      c=ev-1-u-a-b
      if abs(c)>108:continue
      f=(u,c,b,a,1)
      if any(sum(v*t**i for i,v in enumerate(f))<=0 for t in [-3,-2,-1,2,3]):continue
      if any(sum(f[j]*comb(j,i)*3**(j-i)*2**(4-j) for j in range(i,5))<0 for i in range(4)):continue
      fs.append(f)
  return tuple(fs)
 raise ValueError(m)

def partitions(n,cap=None):
 if not n:yield ();return
 for a in range(min(n,cap or n),1-1,-1):
  for q in partitions(n-a,a):yield(a,)+q

def admissible_pattern(ds,d):
 return sum(m%2 for m in ds)==(1-d%2)

def iter_rest(ds,d,B0=1,B1=1,prev=None):
 if not ds:yield ();return
 m=ds[0]
 for q in factors(m,d):
  if prev is not None and len(prev)==len(q) and q<=prev:continue
  q0=B0*q[0];q1=B1*sum(q)
  if q0>2*d or q1>2*d:continue
  for fs in iter_rest(ds[1:],d,q0,q1,q):yield(q,)+fs

def recover_two(a,q,d,stats):
 ss=moments(q,d-1);diff=[s-ss[0] for s in ss[1:]]
 g=0
 for delta in diff:g=gcd(g,delta)
 assert g>0
 ub=min((a*(3**j+3)*g)//abs(delta) for j,delta in enumerate(diff,2) if delta)
 B0=2*d//q[0];B1=2*d//sum(q)
 for m in range(1,ub+1):
  ds=[-m*delta//g for delta in diff];assert all((m*delta)%g==0 for delta in diff)
  lo=max(-3*a,max(-a*3**j-z for j,z in enumerate(ds,2)))
  hi=min(3*a,min(a*3**j-z for j,z in enumerate(ds,2)))
  hi=min(hi,(-m*ss[0]-1)//g)
  for p1 in range(lo,hi+1):
   pp=[p1]+[p1+z for z in ds]
   ff=[1]
   for j in range(1,a+1):
    num=-sum(ff[i]*pp[j-1-i] for i in range(j))
    if num%j:break
    z=num//j
    if abs(z)>comb(a,j)*3**j or j==a and not 1<=z<=B0:break
    ff.append(z)
   if len(ff)!=a+1 or not 1<=sum(ff)<=B1:continue
   f=tuple(ff[::-1]);stats['recovered']+=1
   if moments(f,d-1)!=tuple(pp):continue
   yield f

# Recover the largest factor from a constant residue at one known factor.
def determinant(M):
 n=len(M)
 if n==0:return 1
 if n==1:return M[0][0]
 if n==2:return M[0][0]*M[1][1]-M[0][1]*M[1][0]
 if n==3:
  a,b,c=M[0];d,e,f=M[1];g,h,i=M[2]
  return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
 A=[list(row) for row in M];sgn=1;prev=1
 for k in range(n-1):
  if A[k][k]==0:
   t=next((i for i in range(k+1,n) if A[i][k]),None)
   if t is None:return 0
   A[k],A[t]=A[t],A[k];sgn=-sgn
  p=A[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):A[i][j]=(p*A[i][j]-A[i][k]*A[k][j])//prev
  for i in range(k+1,n):A[i][k]=0
  prev=p
 return sgn*A[-1][-1]

def recover_mod(a,qs,d,stats):
 q=qs[0];m=len(q)-1;delta=a-m
 assert 0<=delta<=3
 H=multiply(((-1,1),)+tuple(qs));K=mod(tuple(i*b for i,b in enumerate(H)),q)
 cols=[mod((0,)*j+K,q) for j in range(m)]
 M=list(zip(*cols));R=[(-1)**i*determinant([row[:i]+row[i+1:] for row in M[1:]]) for i in range(m)]
 c=sum(x*y for x,y in zip(M[0],R))
 if not c:return
 if c<0:R=[-x for x in R]
 g=0
 for r in R:g=gcd(g,r)
 assert g>0
 R=tuple(r//g for r in R)
 coeff=[comb(a,j)*3**(a-j) for j in range(a+1)]
 cols=[mod((0,)*j+(1,),q) for j in range(a+1)]
 bound=[sum(coeff[j]*abs(cols[j][i]) for j in range(a+1)) for i in range(m)]
 B0=2*d//prod(q[0] for q in qs);B1=2*d//prod(sum(q) for q in qs)
 ub=min(B//abs(r) for B,r in zip(bound,R) if r)
 r0=R[0];r1=sum(R);q0=q[0];q1=sum(q)
 if delta==0:
  lo=1;hi=ub
  for val,step,vmin,vmax in [(q0,r0,1,B0),(q1,r1,1,B1)]+[(q[i],R[i],-coeff[i],coeff[i]) for i in range(m)]:
   if step>0:lo=max(lo,-((val-vmin)//step));hi=min(hi,(vmax-val)//step)
   elif step<0:lo=max(lo,-((vmax-val)//(-step)));hi=min(hi,(val-vmin)//(-step))
   elif not vmin<=val<=vmax:return
  for h in range(lo,hi+1):
   stats['recovered']+=1
   yield tuple(q[i]+h*R[i] for i in range(m))+(1,)
 elif delta==1:
  for h in range(1,ub+1):
   for f0 in range(1,B0+1):
    z=f0-h*r0
    if z%q0:continue
    t=z//q0
    if not 1<=q1*(1+t)+h*r1<=B1:continue
    f=list(mul(q,(t,1)))
    for i,r in enumerate(R):f[i]+=h*r
    if any(abs(x)>y for x,y in zip(f,coeff)):continue
    stats['recovered']+=1;yield tuple(f)
 else:
  for h in range(1,ub+1):
   for f0 in range(1,B0+1):
    z=f0-h*r0
    if z%q0:continue
    u=z//q0
    for f1 in range(1,B1+1):
     z=f1-h*r1
     if z%q1:continue
     t=z//q1-1-u
     for v in ([0] if delta==2 else range(-3*a-q[-2],3*a-q[-2]+1)):
      Q=(u,t,1) if delta==2 else (u,t-v,v,1)
      f=list(mul(q,Q))
      for i,r in enumerate(R):f[i]+=h*r
      if any(abs(x)>y for x,y in zip(f,coeff)):continue
      stats['recovered']+=1;yield tuple(f)

# Recover f by all constant-residue equations, together with f(0), f(1).
def recover_linear(a,qs,d,stats):
 H=multiply(((-1,1),)+tuple(qs));Hd=tuple(i*b for i,b in enumerate(H))
 rows=[]
 for q in qs:
  m=len(q)-1
  K=mod(Hd,q)
  cols=[mod((0,)*j+K,q) for j in range(a+1)]
  for i in range(1,m):
   rows.append([F(cols[j][i]) for j in range(a)]+[F(-cols[a][i]),F(0),F(0)])
 rows += [[F(j==0) for j in range(a)]+[F(0),F(1),F(0)],
          [F(1)]*a+[F(-1),F(0),F(1)]]
 piv=[];k=0
 for j in range(a):
  t=next((t for t in range(k,len(rows)) if rows[t][j]),None)
  if t is None:continue
  rows[k],rows[t]=rows[t],rows[k]
  r=rows[k];v=r[j];r[:]=[x/v for x in r]
  for t in range(len(rows)):
   if t==k or not rows[t][j]:continue
   v=rows[t][j];rows[t]=[x-v*y for x,y in zip(rows[t],r)]
  piv.append(j);k+=1
  if k==len(rows):break
 free=[j for j in range(a-1,-1,-1) if j not in piv]
 bounds=[comb(a,j)*3**(a-j) for j in range(a)]
 eqs=[]
 for j,row in zip(piv,rows):
  L=lcm(*(x.denominator for x in row));z=[int(x*L) for x in row]
  eqs.append((j,L,z[-3],z[-2],z[-1],[z[i] for i in free]))
 zeros=[]
 for row in rows[len(piv):]:
  L=lcm(*(x.denominator for x in row));z=[int(x*L) for x in row]
  zeros.append(z[-3:])
 B0=2*d//prod(q[0] for q in qs);other1=prod(sum(q) for q in qs);B1=2*d//other1
 for f0 in range(1,B0+1):
  for f1 in range(1,B1+1):
   if any(c+c0*f0+c1*f1 for c,c0,c1 in zeros):continue
   c1=other1*f1
   f=[0]*a+[1];vals=[]
   def rec(pos):
    if pos==len(free):
     for j,L,c,u,v,cs in eqs:
      z=c+u*f0+v*f1-sum(w*x for w,x in zip(cs,vals))
      if z%L or abs(z//L)>bounds[j]:return
      f[j]=z//L
     stats['recovered']+=1;yield tuple(f);return
    j=free[pos];b=bounds[j];lo=-b;hi=b
    if all(i in free[:pos] for i in range(j+1,a)):
     n=a-j;h=[1];R=mul(tuple(f[j:][::-1]),H[::-1])
     for t in range(1,n):h.append(-sum(R[i]*h[t-i] for i in range(1,t+1)))
     if any(x<0 for x in h):return
     budget=F(2,c1)-sum(F(x,d+t) for t,x in enumerate(h))
     if budget<0:return
     upper=int(budget*(d+n))
     off=-sum(R[i]*h[n-i] for i in range(1,n+1))+f[j]
     lo=max(lo,off-upper);hi=min(hi,off)
    for x in range(lo,hi+1):
     f[j]=x;vals.append(x);yield from rec(pos+1);vals.pop()
   yield from rec(0)

def run(d,only=None):
 print('DEGREE',d,flush=True)
 for ds in partitions(d-1):
  if not admissible_pattern(ds,d):continue
  if len(ds)==1 or len(ds)==2 and ds[1]==1:continue
  if only and ds!=only:continue
  a=ds[0];stats=Counter();print('PATTERN',ds,flush=True)
  if a<=3:
   for fs in iter_rest(ds,d):
    stats['tried']+=1;valid(fs,d,stats)
  elif len(ds)>=3 and a>=5:
   for qs in iter_rest(ds[1:],d):
    stats['rest']+=1
    for f in recover_linear(a,qs,d,stats):
     stats['tried']+=1;valid((f,)+qs,d,stats)
  elif a-ds[1]<=3:
   for qs in iter_rest(ds[1:],d):
    stats['rest']+=1
    for f in recover_mod(a,qs,d,stats):
     stats['tried']+=1;valid((f,)+qs,d,stats)
  elif len(ds)==2:
   for q in factors(ds[1],d):
    stats['rest']+=1
    for f in recover_two(a,q,d,stats):
     stats['tried']+=1;valid((f,q),d,stats)
  else:raise ValueError(('unsupported pattern',ds))
  print('DONE',ds,dict(stats),flush=True)
if __name__=='__main__':
 d=int(sys.argv[1]);only=tuple(map(int,sys.argv[2:])) or None
 run(d,only)
