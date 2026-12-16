"""Exact seven-spoke exclusions at d>=24; run from this directory."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from boundary import h,f1,inv,boundary

def matching_candidates(t,e):
 for j in range(1,(t//2 if e==1 else t+1)+1):
  for r in range(3,8*t):
   den=j*(2*r-3)-3*t
   if den<=0:continue
   d=F(3*t*((r-3) if e==1 else (3*r-6)),den)
   if d.denominator!=1 or d<2*t or d<=r:continue
   m=d*((3 if e==1 else 6)-F(j,t))
   if m.denominator!=1:continue
   for k in range(1,t//2+1):
    if e==1 and (k<=j or r>t+k-j):continue
    yield j,r,int(d),int(m),k

def matching_gate(e,z):
 j,r,d,m,k=z;R=F(2,3)-F(1,d);T=F(2,3)-F(1,r);h0=1/T;ep=F(1,m);p=1-R-ep;x=R*p
 gz=x+T*(1-R-T)-ep*T*(2+R*(h0-3*e))
 return gz>=R/7+T/r

def finite_bound():
 def p(d,k):
  a=F(1,d);C=(7-k)/(F(2,3)-a)+(k-1)/(F(3,4)-a);return a+F(1,4)-1/C
 assert F(228,35)*p(80,1)<=1
 assert F(36,5)*p(557,2)<=1
 for e in (1,2):
  allc=list(matching_candidates(7,e));rem=[z for z in allc if matching_gate(e,z)]
  print('matching',e,len(allc),rem,flush=True)
  if e==1:assert not rem
  else:assert set((z[1],z[2],z[3]) for z in rem)=={(4,14,72),(3,21,102)}

def cubic_g0(d,r):
 R=F(2,3)-F(1,d);T=F(2,3)-F(1,r);return R*(1-R)+T*(1-R-T)

def sat_cases(d):
 R=F(2,3)-F(1,d);req=6/(7*(1-R)-1)
 rs=[r for r in range(3,d) if 2+f1(3,r)>req]
 out=[]
 for e,r in product((1,2),rs):
  for l in (1,2) if r==3 else (1,):
   mu=1+2*e+R*(3*e-l*h(3,r))
   if mu<3 or (7*mu).denominator!=1 or (d*mu).denominator!=1:continue
   if mu==3:
    assert e==l==1 and r==3
    assert 2*f1(3,4)<req
    continue
   p=1-R-F(1,d)/mu;reqm=6*(1+1/(d*mu*R))/(7*p-1)
   if reqm>4:continue
   if reqm>2+F(15,8) and reqm>2+f1(3,4):continue
   out.append((e,r,l,mu,reqm))
 return out

def matchings(n):
 def rec(left,es):
  if not left:yield tuple(es);return
  z=left[0];yield from rec(left[1:],es)
  for w in left[1:]:yield from rec([i for i in left[1:] if i!=w],es+[(z,w)])
 yield from rec(list(range(n)),[])
def shapes():
 for parts in ((7,),(5,2),(4,3),(3,2,2)):
  es=[];offset=0
  for l in parts:
   es.extend((offset+i,offset+(i+1)%l) for i in range(l));offset+=l
  yield parts,tuple(es)
def check(d,es,ms):
 t=len(es);R=F(2,3)-F(1,d);c=1/R;x=R*(1-R);g=cubic_g0(d,3)
 M=[[F(0)]*(2*t) for _ in range(2*t)]
 def edge(i,j,h):
  M[i][i]+=h;M[j][j]+=h;M[i][j]-=h;M[j][i]-=h
 for i,(z,w) in enumerate(es):
  M[i][i]+=c;edge(i,t+z,3);edge(i,t+w,3)
 rem=[3]*t
 for z,w in ms:edge(t+z,t+w,3);rem[z]=rem[w]=0
 S=sum(rem)
 if S:
  for z in range(t):
   M[t+z][t+z]+=rem[z]
   for w in range(t):M[t+z][t+w]-=F(rem[z]*rem[w],S)
 G=inv(M)
 if any(G[i][i]>=x for i in range(t)):return False
 if any(G[t+z][t+z]>=g for z in range(t)):return False
 if any(G[t+z][t+z]+G[t+w][t+w]-2*G[t+z][t+w]>=F(1,3) for z,w in es):return False
 if any(G[t+z][t+z]+G[t+w][t+w]-2*G[t+z][t+w]>=F(2,9) for z,w in ms):return False
 for z in range(t):
  i,j=[i for i,e in enumerate(es) if z in e]
  if G[i][i]+G[j][j]-2*G[i][j]>=F(1,3):return False
 return True

def main():
 finite_bound()
 for d in range(24,557):
  res=boundary(d)
  if d>=42:assert not res
  else:assert len(res)==1 and res[0][0]==(3,)*7 and not any(map(sum,res[0][1]))
 for d in range(24,42):
  assert not sat_cases(d)
  R=F(2,3)-F(1,d);req=6/(7*(1-R)-1)
  assert req>F(15,8)+f1(3,4) and req>F(15,8)+F(12,7)
  if req>F(15,4):print(d,'excluded: no-saturated cap',req);continue
  ct=Counter()
  for p,es in shapes():
   for ms in matchings(7):
    ct['tested']+=1
    if check(d,es,ms):ct['survive']+=1
  assert ct['tested']==928 and not ct['survive']
  print('high7',d,ct,flush=True)
 print('No nonmajority seven-spoke branch at d>=24.')
if __name__=='__main__':main()
