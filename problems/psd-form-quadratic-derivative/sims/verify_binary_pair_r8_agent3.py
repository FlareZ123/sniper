#!/usr/bin/env python3
"""Exact all-angle Toeplitz/Bernstein replay, standard library only."""
from fractions import Fraction as F
from math import comb,lcm
from pathlib import Path
import json,sys

def chebs(d):
 T=[[F(1)],[F(0),F(1)]]
 for n in range(2,d+1):
  u=[F(0)]+[2*v for v in T[-1]]
  for j,c in enumerate(T[-2]):u[j]-=c
  T.append(u)
 return T

def rho(r,j):return F(comb(2*r,r-abs(j)),comb(2*r,r)) if abs(j)<=r else F(0)

def coeff(r,k,den,gn,wn):
 assert den>0 and len(gn)==k-r-1 and len(wn)==2*k+1
 d=k+2;s=k-r;g={0:F(1),**{i+2:F(v,den) for i,v in enumerate(gn)}};T=chebs(d);out=[];it=iter(wn)
 for j in range(k+1):
  c=[F(0)]*(d+1)
  for l in range(-r,r+1):
   if abs(l)==1 or abs(j-l)==1:continue
   n=abs(2*l-j);a=rho(r,l)*g.get(abs(j-l),F(0))/rho(k,j)
   if a:
    assert n<=d
    for p,v in enumerate(T[n]):c[p]+=a*v
  for n in sorted(set([abs(j-2),j+2])):
   a=F(next(it),den);assert (n-j)%2==0
   for p,v in enumerate(T[n]):c[p]+=a*v
  assert all(not a or (p-j)%2==0 for p,a in enumerate(c));out.append(c)
 assert next(it,None) is None
 return out

def to_bern(coeff):
 d=len(coeff[0])-1
 return [tuple(sum((p[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)),F(0)) for p in coeff) for i in range(d+1)]

def subdivide(B):
 v=list(B);L=[v[0]];R=[v[-1]]
 while len(v)>1:
  v=[tuple((x+y)/2 for x,y in zip(a,b)) for a,b in zip(v,v[1:])];L.append(v[0]);R.append(v[-1])
 return L,list(reversed(R))

def pd_toeplitz(c):
 n=len(c);D=lcm(*(x.denominator for x in c));a=[int(x*D) for x in c]
 A=[[a[abs(i-j)] for j in range(n)] for i in range(n)];p=1
 for t in range(n):
  q=A[t][t]
  if q<=0:return False
  for i in range(t+1,n):
   for j in range(i,n):
    z=q*A[i][j]-A[i][t]*A[t][j];v,r=divmod(z,p);assert not r
    A[i][j]=v;A[j][i]=v
  p=q
 return True

def certify(r,k,record,depth_limit=20):
 B=to_bern(coeff(r,k,*record));stack=[(0,B)];leaves=checks=mx=bad=0
 while stack:
  depth,B=stack.pop();mx=max(mx,depth)
  for c in B:
   checks+=1
   if not pd_toeplitz(c):break
  else:
   leaves+=1;continue
  bad+=1
  assert depth<depth_limit,(r,k,depth)
  L,R=subdivide(B);stack.extend([(depth+1,R),(depth+1,L)])
 return leaves,checks,mx,bad

if __name__=='__main__':
 p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('binary-pair-r8-agent3.json')
 if '-' in p.stem and p.stem.split('-')[0].isdigit():
  r,k=map(int,p.stem.split('-'));data={f'{r},{k}':json.loads(p.read_text())}
 else:data=json.loads(p.read_text())
 if len(sys.argv)==1:assert set(data)=={f'8,{k}' for k in range(15,26)}
 for key,record in data.items():
  r,k=map(int,key.split(','));print(r,k,certify(r,k,record),flush=True)
