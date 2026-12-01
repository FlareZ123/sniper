#!/usr/bin/env python3
"""Exact universal low-degree tree-inversion Hankel certificate.
Usage: python check-universal-low-degree-agent13.py [degree [first_order [end_order_exclusive]]]
Default degree 8. All arithmetic is rational/integer; no finite numerical
index cutoff. The accompanying proof explains the reduction of infinite
index sets and all large orders. Run without order bounds to cover all
required finite orders (or use disjoint shards covering [3,R)).
"""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import factorial, comb, isqrt, prod as intprod
from functools import lru_cache
from collections import Counter
from time import time
import sys
D=int(sys.argv[1]) if len(sys.argv)>1 else 8
assert D>=2
Z=(Q(0),)*(D+1)
ONE=(Q(1),)+(Q(0),)*D

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def scale(a,c): return tuple(c*x for x in a)
def mul(a,b):
    return tuple(sum((a[j]*b[i-j] for j in range(i+1)),Q(0)) for i in range(D+1))
def shift(a,j): return Z if j>D else (Q(0),)*j+a[:D+1-j]
def inv(a):
    assert a[0]==1
    out=[Q(1)]
    for i in range(1,D+1):
        out.append(-sum(a[j]*out[i-j] for j in range(1,i+1)))
    return tuple(out)
def prod(seq):
    out=ONE
    for a in seq: out=mul(out,a)
    return out

def excursions(N):
    cur={0:ONE}; out=[ONE]
    for _ in range(N):
        nxt={}
        for h,a in cur.items():
            if h>D: continue
            for k in range(h+2):
                nxt[k]=add(nxt.get(k,Z),scale(shift(a,h),Q(1,factorial(h-k+1))))
        cur=nxt; out.append(cur.get(0,Z))
    return out

aseq=excursions(D+3)
lam=mul(aseq[D+2],inv(aseq[D+1])); C=mul(aseq[D+1],prod([inv(lam)]*(D+1)))
assert C == mul(lam,(Q(1),Q(-1))+(Q(0),)*(D-1))
assert all(x>=0 for x in lam)
F=[]
for n in range(D):
 f=add(mul(aseq[n],inv(mul(C,prod([lam]*n)))),scale(ONE,-1))
 assert not any(f[:n+1]) and f[n+1] == Q(1,2**(n+1))
 F.append(scale(f,factorial(n)))
loglam=[Q(0)]+[mul(tuple((k+1)*lam[k+1] if k<D else 0 for k in range(D+1)),inv(lam))[k-1]/k for k in range(1,D+1)]
assert all(x>0 for x in loglam[1:])
assert loglam[1]==Q(1,2)

@lru_cache(None)
def fdet(A,B):
 k=len(A); e=sum(A)+sum(B)+k
 if e>D:return ()
 res=[Q(0)]*(D+1)
 for perm in permutations(range(k)):
  sign=(-1)**sum(perm[i]>perm[j] for i in range(k) for j in range(i+1,k))
  terms=prod([F[a+B[j]] for a,j in zip(A,perm)])
  res=[x+sign*y for x,y in zip(res,terms)]
 return tuple(res[e:])

@lru_cache(None)
def tables(d):
 out=[]
 for k in range(1,isqrt(d)+1):
  sets=[a for a in combinations(range(d),k) if sum(a)+k*(k-1)//2+k<=d]
  allc=[]
  for A in sets:
   for B in sets:
    e=sum(A)+sum(B)+k
    if e<=d: allc.append((A,B,e,fdet(A,B)))
  for A,B,e,c in allc:
   assert c[0]>0,(A,B,c)
   rem=d-e
   bounds=[[Q(0)]*(rem-delta+1) for delta in range(rem+1)]
   for j in range(1,rem+1):bounds[0][j]=max(Q(0),-c[j])/c[0]
   for AA,BB,ee,cc in allc:
    delta=ee-e
    if not 1<=delta<=rem or any(a>b for a,b in zip(A,AA)) or any(a>b for a,b in zip(B,BB)):continue
    for j in range(rem-delta+1):bounds[delta][j]=max(bounds[delta][j],abs(cc[j])/c[0])
   out.append((k,A,B,rem,bounds))
 return out

def big_enough(r,t,d,s=None):
 if any((t+2*r)*loglam[j] < Q(r,j) for j in range(1,d+1)):return False
 for k,A,B,m,bounds in tables(d):
  if s is not None and A[0]+B[0]!=s: continue
  if k>r or not m:continue
  x=Q(2*m,t);y=(r-k)*x
  z=Q(0)
  for delta,row in enumerate(bounds):
   z+=y**delta/factorial(delta)*sum(c*x**j for j,c in enumerate(row))
  if z>1:return False
 return True

def tthreshold(r,d,s=None):
 low=max(1,r*(r-2+(s or 0)));high=low
 while not big_enough(r,high,d,s): high*=2
 while low<high:
  m=(low+high)//2
  if big_enough(r,m,d,s):high=m
  else:low=m+1
 return low

@lru_cache(maxsize=50000)
def U(r,S,d):
 c=[Q(1)]
 for n in range(1,d+1):
  c.append(sum((j*((S+r)*loglam[j]-Q(r,j))*c[n-j] for j in range(1,n+1)),Q(0))/n)
 return tuple(c)

@lru_cache(maxsize=100000)
def getterms(A,B,d):
 ans=[]
 for k in range(1,min(len(A),len(B),isqrt(d))+1):
  if sum(A[:k])+sum(B[:k])+k>d:continue
  terms=[]
  for I in combinations(range(len(A)),k):
   aa=tuple(A[i] for i in I)
   if sum(aa)+sum(B[:k])+k>d:continue
   for J in combinations(range(len(B)),k):
    bb=tuple(B[j] for j in J);e=sum(aa)+sum(bb)+k
    if e>d:continue
    c=fdet(aa,bb)[:d-e+1];sign=(-1)**(sum(I)+sum(J))
    c=(Q(0),)*e+tuple(sign*x for x in c)
    terms.append((I,J,c,e))
  assert terms and terms[0][0]==terms[0][1]==tuple(range(k))
  ans.append(terms)
 return ans

@lru_cache(maxsize=200000)
def conv(c,u,d):
 return tuple(sum((c[k]*u[j-k] for k in range(min(j+1,len(c))) if c[k]),Q(0)) for j in range(d+1))

def adjblock(A,B,ni,nj):
 n=len(A); w=n+ni
 M=[[comb(a+b,a) for b in B]+[int(i==j) for j in range(ni)] for i,a in enumerate(A)]
 prev=1
 for k in range(n):
  row=M[k]; pivot=row[k]; assert pivot>0
  for i in range(n):
   if i==k:continue
   rr=M[i]; z=rr[k]
   for j in range(w):
    if j!=k:
     num=pivot*rr[j]-z*row[j];rr[j],rem=divmod(num,prev);assert rem==0
   rr[k]=0
  prev=pivot
 return prev,[row[n:] for row in M[:nj]]

def small_det(M):
 k=len(M)
 if k==1:return M[0][0]
 if k==2:return M[0][0]*M[1][1]-M[0][1]*M[1][0]
 return sum((-1)**sum(p[i]>p[j] for i in range(k) for j in range(i+1,k))*intprod(M[i][p[i]] for i in range(k)) for p in permutations(range(k)))

@lru_cache(maxsize=1000)
def dense_Q(N):
 c=[[comb(k,i) if i<=k else 0 for i in range(N)] for k in range(N)]
 return tuple(tuple(sum(c[k][i]*c[k][j] for k in range(max(i,j),N)) for j in range(N)) for i in range(N))

def holes_schur(A,B,ni,nj):
 N=max(A[-1],B[-1])+1;H=N-len(A)
 Qm=dense_Q(N)
 aset=set(A); bset=set(B)
 ca=tuple(i for i in range(N) if i not in aset);cb=tuple(i for i in range(N) if i not in bset)
 rows=cb+B[:nj];cols=ca+A[:ni]
 M=[[Qm[i][j] for j in cols] for i in rows];prev=1
 for k in range(H):
  pivot=M[k][k];assert pivot>0
  row=M[k]
  for i in range(k+1,len(rows)):
   rr=M[i];z=rr[k]
   for j in range(k+1,len(cols)):
    num=rr[j]*pivot-z*row[j];rr[j],rem=divmod(num,prev);assert rem==0
  prev=pivot
 return prev,[row[H:] for row in M[H:]]

def ratios(A,B,terms):
 if not terms:return []
 ni=1+max(max(I) for block in terms for I,J,_,_ in block)
 nj=1+max(max(J) for block in terms for I,J,_,_ in block)
 if max(A[-1],B[-1])+1-len(A) <= 12:
  D0,adj=holes_schur(A,B,ni,nj)
 else:
  D0,adj=adjblock(A,B,ni,nj)
 result=[]
 for block in terms:
  kk=len(block[0][0]); DD=D0**kk
  rr=[]
  for I,J,_,_ in block:
   v=abs(small_det([[adj[j][i] for i in I] for j in J]))
   den=DD*intprod(factorial(A[i]) for i in I)*intprod(factorial(B[j]) for j in J)
   rr.append(Q(v,den))
  result.append(rr)
 return result

def lower_bound(r,S,d,terms,R):
 u=U(r,S,d);out=list(u)
 for block,rat in zip(terms,R):
  a=[x*rat[0] for x in conv(block[0][2],u,d)]
  for (_,_,c,_),w in zip(block[1:],rat[1:]):
   for j,v in enumerate(conv(c,u,d)):
    if v<0:a[j]+=w*v
  for j,v in enumerate(a):out[j]+=min(0,v)
 return out

def actual(r,S,d,terms,R):
 u=U(r,S,d);out=list(u)
 for block,rat in zip(terms,R):
  for (_,_,c,_),w in zip(block,rat):
   for j,v in enumerate(conv(c,u,d)):out[j]+=w*v
 return out

@lru_cache(maxsize=10000)
def increments(n,total,mn=0):
 if n==0:return [()] if total==0 else []
 if n==1:return [(total,)] if total>=mn else []
 return [(x,)+v for x in range(mn,total//n+1) for v in increments(n-1,total-x,x)]

def residual_tails(A,B,r,d,Delta):
 na=r-len(A);nb=r-len(B)
 for i in range(Delta+1):
  for aa in increments(na,i):
   for bb in increments(nb,Delta-i):
    yield A+tuple(d+j+x for j,x in enumerate(aa)),B+tuple(d+j+x for j,x in enumerate(bb))

def run(d,rstart=3,rend=10000):
 start=time();stats=Counter();maxdelta=0
 R=next(r for r in range(3,500) if big_enough(r,r*(r-2),d))
 assert R>=2*isqrt(d)
 print('D',d,'R',R,flush=True)
 prefixes=[A for k in range(1,d+1) for A in combinations(range(d),k)]
 for r in range(max(3,rstart),min(R,rend)):
  st=time();T={s:tthreshold(r,d,s) for s in range(d-1)}
  pp=[A for A in prefixes if len(A)<=r];base={A:A+tuple(range(d,d+r-len(A))) for A in pp};sums={A:sum(base[A]) for A in pp}
  rs=Counter()
  for ai,A in enumerate(pp):
   for B in pp[ai:]:
    s=A[0]+B[0];S=sums[A]+sums[B];t=S-r
    if s>=d-1:rs['min-edge']+=1;continue
    if t>=T[s]:rs['large-S']+=1;continue
    terms=getterms(A,B,d);R0=ratios(base[A],base[B],terms)
    if min(lower_bound(r,S,d,terms,R0))>=0:rs['compressed']+=1;continue
    if len(A)==len(B)==r:
     v=actual(r,S,d,terms,R0);assert min(v)>=0,(r,A,B,v);rs['finite']+=1;continue
    low=S;high=r+T[s]
    assert high>S
    while high-low>1:
     mid=(low+high)//2
     if min(lower_bound(r,mid,d,terms,R0))>=0:high=mid
     else:low=mid
    maxdelta=max(maxdelta,high-S);rs['residual-prefix']+=1
    for delta in range(high-S):
     for aa,bb in residual_tails(A,B,r,d,delta):
      RR=ratios(aa,bb,terms);v=actual(r,S+delta,d,terms,RR)
      assert min(v)>=0,(r,aa,bb,v);rs['residual-tail']+=1
  stats+=rs;print(' r',r,dict(rs),'maxdelta',maxdelta,'sec',round(time()-st,2),flush=True)
 print('total',dict(stats),'sec',round(time()-start,2),flush=True)
if __name__=='__main__':
 run(D,*(int(x) for x in sys.argv[2:]))
