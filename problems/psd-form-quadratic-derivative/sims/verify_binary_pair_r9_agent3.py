#!/usr/bin/env python3
"""Exact symmetric-reversal pair-moment matrix/Bernstein certificate replay.
Uses only the Python standard library. The numerical search is not part of proof.
"""
from fractions import Fraction as F
from math import comb,lcm
from pathlib import Path
import gzip,json,sys,time

def chebs(d):
 T=[[F(1)],[F(0),F(1)]]
 for n in range(2,d+1):
  u=[F(0)]+[2*v for v in T[-1]]
  for j,c in enumerate(T[-2]):u[j]-=c
  T.append(u)
 return T

def rho(r,j):return F(comb(2*r,r-abs(j)),comb(2*r,r)) if abs(j)<=r else F(0)

def coeff(r,k,den,gn,wn,mode="free"):
 assert den>0 and len(gn)==k-r-1
 d=k+2;s=k-r;g={0:F(1),**{i+2:F(v,den) for i,v in enumerate(gn)}};T=chebs(d)
 # build all lag base polynomials exactly
 base=[]
 for j in range(k+1):
  c=[F(0)]*(d+1)
  for l in range(-r,r+1):
   if abs(l)==1 or abs(j-l)==1:continue
   n=abs(2*l-j);a=rho(r,l)*g.get(abs(j-l),F(0))/rho(k,j)
   if a:
    assert n<=d
    for p,v in enumerate(T[n]):c[p]+=a*v
  base.append(c)
 # free zero expectation harmonics per reflection orbit
 if mode=="toeplitz":
  it0=iter(wn);ws=[]
  for j in range(k+1):
   v=[next(it0) for n in sorted(set([abs(j-2),j+2]))]
   ws.extend(v*((k+2-j)//2))
  assert next(it0,None) is None
  wn=ws
 else:assert mode=="free"
 it=iter(wn);out={}
 for j in range(k+1):
  for i in range((k+2-j)//2):
   inds={i,k-j-i};c=base[j].copy()
   for n in sorted(set([abs(j-2),j+2])):
    a=F(next(it),den);assert (n-j)%2==0
    for p,v in enumerate(T[n]):c[p]+=a*v
   assert all(not a or (p-j)%2==0 for p,a in enumerate(c))
   for i0 in inds:
    assert (i0,i0+j) not in out
    out[i0,i0+j]=c
 assert next(it,None) is None
 assert len(out)==(k+1)*(k+2)//2
 return [out[i,j] for i in range(k+1) for j in range(i,k+1)]

def to_bern(coeff):
 d=len(coeff[0])-1
 # convert fractions then clear all denominators at once; common scale works on every dyadic leaf
 B=[tuple(sum((p[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)),F(0)) for p in coeff) for i in range(d+1)]
 D=lcm(*(x.denominator for b in B for x in b))
 return [tuple(int(x*D) for x in b) for b in B]

def subdivide(B):
 # midpoint de Casteljau; keep a common 2^d scale for each returned child
 d=len(B)-1;v=list(B);L=[tuple(x<<d for x in v[0])];R=[tuple(x<<d for x in v[-1])]
 for step in range(1,d+1):
  v=[tuple(x+y for x,y in zip(a,b)) for a,b in zip(v,v[1:])]
  L.append(tuple(x<<(d-step) for x in v[0]));R.append(tuple(x<<(d-step) for x in v[-1]))
 # remove common powers of 2 where possible (optional size optimization)
 return L,list(reversed(R))

def pd(c,n):
 # symmetric fraction-free leading-pivot elimination.
 A=[[0]*n for _ in range(n)];it=iter(c)
 for i in range(n):
  for j in range(i,n):A[i][j]=A[j][i]=next(it)
 p=1
 for t in range(n):
  q=A[t][t]
  if q<=0:return False
  for i in range(t+1,n):
   for j in range(i,n):
    z=q*A[i][j]-A[i][t]*A[t][j];v,r=divmod(z,p);assert not r
    A[i][j]=v;A[j][i]=v
  p=q
 return True

def certify(r,k,record,depth_limit=25,progress=False):
 B=to_bern(coeff(r,k,*record));stack=[(0,0,B)];leaves=checks=mx=bad=0;d=k+2;start=time.monotonic()
 while stack:
  depth,left,B=stack.pop();mx=max(mx,depth)
  for c in B:
   checks+=1
   if not pd(c,k+1):break
  else:
   leaves+=1
   if progress and leaves%25==0:print('leaves',leaves,'checks',checks,'depth',mx,'sec',round(time.monotonic()-start,1),flush=True)
   continue
  bad+=1
  if depth==depth_limit:raise ValueError(('failed interval',r,k,depth,left,F(left,2**depth),F(left+1,2**depth)))
  L,R=subdivide(B);stack.extend([(depth+1,2*left+1,R),(depth+1,2*left,L)])
 return leaves,checks,mx,bad

if __name__=='__main__':
 if len(sys.argv)>1:
  p=Path(sys.argv[1]);r,k=map(int,p.stem.split('-')[:2]);data={f'{r},{k}':json.loads(p.read_text())+(["toeplitz"] if "toeplitz" in p.stem else [])}
 else:
  with gzip.open(Path(__file__).with_name('binary-pair-r9-agent3.json.gz'),'rt') as f:data=json.load(f)
  assert set(data)=={f'9,{k}' for k in range(17,31)}
 for key,record in data.items():
  r,k=map(int,key.split(','));print(r,k,certify(r,k,record,progress=True),flush=True)
