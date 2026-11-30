#!/usr/bin/env python3
"""Exact PSD row-certificate replay. Standard-library replay; no optimizer."""
from fractions import Fraction as Q
from math import comb,isqrt
from functools import lru_cache
from pathlib import Path
from importlib.util import spec_from_file_location,module_from_spec
from collections import Counter
import json,sys
HERE=Path(__file__).resolve().parent
spec=spec_from_file_location('johnson',HERE/'johnson-kernel-kneser-agent17.py')
j=module_from_spec(spec);spec.loader.exec_module(j)
DEN=10**10
DATA=HERE/'psd-kneser-agent17.json'

def sqrt_up(x,bits=100):
 den=1<<bits;a=isqrt(j.ceilq(x*den*den))
 return Q(a+(a*a*x.denominator<x.numerator*den*den),den)

@lru_cache(maxsize=64)
def phis(n,k):
 total=k*(n-k);out=[[Q(1)]*(k+1)]
 for l in range(1,k+1):
  theta=total-l*(n-l+1);vals=[Q(1)]
  for z in range(k):
   c=z*z;b=(k-z)*(n-k-z);a=total-b-c
   vals.append(((theta-a)*vals[z]-(c*vals[z-1] if z else 0))/b)
  out.append(vals)
 return out

def top(vals,counts,u):
 left=u;total=Q(0)
 for w,c in sorted(zip(vals,counts),reverse=True):
  if w<=0:break
  take=min(left,c);total+=w*take;left-=take
  if not left:break
 return total

def unpack(nums,size):
 out=[Q(0)]*size;seen=set()
 for i,v in nums:
  assert type(i) is int and type(v) is int and 0<=i<size and v>=0 and i not in seen
  seen.add(i);out[i]=Q(v,DEN)
 return out

def radial(n,k,base,u,nums):
 P=phis(n,k);x=unpack(nums,k)
 vals=[z+sum(x[i]*P[i+1][a] for i in range(k)) for a,z in enumerate(base)]
 return top(vals,[comb(k,a)*comb(n-k,a) for a in range(k+1)],u)

class KPSD(j.K):
 def __init__(self,k,n,row):
  super().__init__(k,n);self.row=row
 @lru_cache(maxsize=256)
 def sparse(self,u):
  old=super().sparse(u)
  if u<=0 or str(u) not in self.row:return old
  new=radial(self.n,self.k,[Q(int(a==self.k)) for a in range(self.k+1)],u,self.row[str(u)])/self.d
  return min(old,new)

@lru_cache(maxsize=32)
def cross_data(n,k,theta):
 g=j.K(k,n);M=g.M;al=g.alpha;PL=phis(n-1,k);PR=phis(n-1,k-1)
 sq=Q(g.b*g.d);sv=[sqrt_up(sq)]
 for i in range(1,k):
  sq*=Q((k-i+1)*(k-i),(n-k-i)*(n-k-i+1));sv.append(sqrt_up(sq))
 C=[]
 for i in range(k):
  vals=[]
  for z in range(k):
   v=sum(comb(k-z,a)*comb(n-2*k+z,k-a)*PL[i][k-a] for a in range(k-z+1) if 0<=k-a<=n-2*k+z)
   vals.append(v/sv[i]/theta)
  C.append(vals)
 yscale=Q(M,al)/(theta*theta)
 counts=[[comb(k,a)*comb(n-1-k,a) for a in range(k+1)],
         [comb(k-1,a)*comb(n-k,a) for a in range(k)],
         [comb(k,a)*comb(n-1-k,k-1-a) for a in range(k)]]
 return PL,PR,C,yscale,counts

def cross(g,t,record):
 theta=Q(*record[0]);assert theta>0
 n,k=g.n,g.k;PL,PR,C,yscale,counts=cross_data(n,k,theta)
 v=unpack(record[1],4*k+1)
 u=[v[i]+v[i+k] for i in range(k)];z=[v[i]-v[i+k] for i in range(k)]
 l=[x+y for x,y in zip(u+[Q(0)],v[2*k:3*k+1])]
 r=[x*yscale+y for x,y in zip(u,v[3*k+1:])]
 L=[sum(l[i]*PL[i][a] for i in range(k+1)) for a in range(k+1)]
 R=[sum(r[i]*PR[i][a] for i in range(k)) for a in range(k)]
 CC=[Q(int(a==0))+sum(z[i]*C[i][a] for i in range(k)) for a in range(k)]
 return (top(L,counts[0],t)+top(R,counts[1],t)+2*top(CC,counts[2],t))/(2*g.b)

def moment(g,L,loss,record):
 tau=Q(*record[0]);cap=record[1];assert type(cap) is int and cap>=1 and 0<tau<1-loss
 a=1-loss/(1-tau);v=Q(j.ceilq(tau*g.b),g.b);ell=Q(L-1,g.b)
 if v>ell:return 0
 base=[v]+[min(v,Q(comb(g.n-g.k-1-i,g.k-1),g.b) if i<=g.h else Q(0)) for i in range(1,g.k+1)]
 u=cap+1
 bound=radial(g.n-1,g.k,base,u,record[2])/u
 assert bound<v*v/ell
 return j.ceilq(Q(g.alpha*cap,g.b)/(v*a))

def initial(g):
 L=g.target();edge=g.p*g.sparse(L-1);base=g.p**2-g.r*g.p*(1-g.p);delta=(edge-base)/g.gap
 if delta<0:return L,edge,delta,0
 D,reason=j.rounding(g,delta)
 if D is None:return L,edge,delta,None
 return L,edge,delta,(j.ceilq(D*g.N)+1)//2

def next_t(g,L,edge,delta,t,loss,record=None):
 if 1+g.b*(1-loss)>L-1:return 0
 vals=[t]
 if loss<1:
  q=Q(g.k*(g.n-g.k),g.n*(g.n-1))
  D=j.refine(delta,j.up(edge/(g.r*(1-loss))),q)
  vals.append((j.ceilq(D*g.N)+1)//2)
  b=j.boot(g,L,loss)
  if b is not None:vals.append(b)
  if record is not None:vals.append(moment(g,L,loss,record))
 return min(vals)

def replay(k,n,plan):
 g=KPSD(k,n,plan['row']);L,edge,delta,t=initial(g)
 if t==0:return True
 if t is None:return False
 for _ in range(100):
  loss=g.sparse(2*t)/g.r
  for rec in plan['cross']:loss=min(loss,cross(g,t,rec))
  nxt=next_t(g,L,edge,delta,t,loss)
  for rec in plan['moment']:
   if Q(*rec[0])<1-loss:nxt=min(nxt,moment(g,L,loss,rec))
  if nxt==0:return True
  if nxt>=t:return False
  t=nxt
 return False

def main():
 data=json.loads(DATA.read_text());counts=Counter();fail=[];used=set()
 for k in range(15,23):
  n0=j.threshold(k);assert j.lower(k,n0)
  for n in range(n0,5*k):
   ok,stage=j.cert(j.K(k,n))
   if ok:counts['johnson-'+stage]+=1;continue
   key=f'{k},{n}'
   if key in data and replay(k,n,data[key]):
    counts['psd']+=1;used.add(key);print('PSD PASS',k,n,flush=True)
   else:fail.append((k,n));print('FAIL',k,n,flush=True)
 print('counts',dict(counts),'fail',fail)
 assert not fail and used==set(data)

if __name__=='__main__':main()
