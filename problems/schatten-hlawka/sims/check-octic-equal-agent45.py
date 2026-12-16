#!/usr/bin/env python3
"""Exact degree-eight trace-SOS proof of the sharp equal-norm Schatten-8 constant.
SymPy QQ polynomial arithmetic, NumPy object arrays; no floating-point acceptance.
"""
from fractions import Fraction as Q
from itertools import product, permutations
from pathlib import Path
from math import comb,lcm
import json,sys,time
import sympy as sp
from sympy.polys.matrices import DomainMatrix
import numpy as np
T=sp.symbols('t');QQ=sp.QQ;R=QQ.poly_ring(T);TT=R.gens[0];ZERO=R.zero
N=81;WORDS=list(product(range(3),repeat=4));IND={w:i for i,w in enumerate(WORDS)};PERMS=list(permutations(range(3)))
start=time.monotonic()
# Aggregate cyclic/reversal classes under all letter relabelings. Symmetric Gram
# and target make the coefficient uniform on each of these larger orbits.
classes={};which={};counts=[];distinct=[]
for w in product(range(3),repeat=8):
 if w in which:continue
 k=len(classes);classes[w]=k
 orbit={tuple(p[x] for x in v[i:]+v[:i]) for p in PERMS for v in (w,w[::-1]) for i in range(8)}
 for u in orbit:which[u]=k
 counts.append(len(orbit));distinct.append(len(set(w)))
C=len(classes);assert C==100 and len(which)==3**8
orbits=[];seen=set();MI=np.empty((N,N),dtype=np.int64)
for i in range(N):
 for j in range(i,N):
  if (i,j) in seen:continue
  o=set()
  for p in PERMS:
   for rev in (0,1):
    a=tuple(p[k] for k in WORDS[i]);b=tuple(p[k] for k in WORDS[j]);a,b=(a[::-1],b[::-1]) if rev else (a,b);u,v=IND[a],IND[b];o.update(((u,v),(v,u)))
  assert not o&seen;seen.update(o);k=len(orbits);orbits.append(sorted(o))
  for u,v in o:MI[u,v]=k
M=len(orbits);assert M==314 and len(seen)==N*N
L=np.zeros((C,M),dtype=np.int64);K=np.zeros((5,N,M),dtype=np.int64)
for k,o in enumerate(orbits):
 for i,j in o:L[which[WORDS[i][::-1]+WORDS[j]],k]+=1;K[WORDS[j].count(0),i,k]+=(-1)**WORDS[j].count(0)
assert np.all(np.sum(L!=0,axis=0)==1)
PIV=[int(np.argmax(L[i])) for i in range(C)];FREE=sorted(set(range(M))-set(PIV));assert len(set(PIV))==C
U=sp.zeros(M,len(FREE));trace_row=[]
for j,k in enumerate(FREE):
 i=int(np.flatnonzero(L[:,k])[0]);U[k,j]=1;U[PIV[i],j]=-sp.Rational(int(L[i,k]),int(L[i,PIV[i]]));trace_row.append(i)
KS=sp.Matrix(N,M,lambda i,j:sum(int(K[k,i,j])*T**k for k in range(5)))
rr=[];s=set()
for i in range(N):
 key=tuple(K[:,i,:].ravel())
 if key not in s:s.add(key);rr.append(i)
assert len(rr)==25
KS=KS[rr,:];KU=KS*U
KP=[27,12,201,111,142,194,16,160,97,185,58,65,166,88,101,141,109,14,44,143,68,154,172]
RP=[0,13,7,19,10,24,2,16,22,23,14,3,5,17,8,9,11,15,18,12,4,20,6]
REST=sorted(set(range(len(FREE)))-set(KP))
A=(128-(1-T)**7)/(1+T**7);V=(A*T**7+2*(1-T)**7)/(2-T)**7
D0=(1+T**7)*(2-T)**7;AN0=(128-(1-T)**7)*(2-T)**7;VN=sp.cancel(V*D0)
G0=sp.zeros(M,1)
for i,(c,k) in enumerate(zip(counts,distinct)):G0[PIV[i]]=sp.Rational(c,int(L[i,PIV[i]]))*(VN+(AN0 if k==1 else 0)-(3-k)*D0)
K0=-(KS*G0).applyfunc(sp.expand)
DATA=json.loads(Path(__file__).with_name('octic-trace-templates.json').read_text());S=DATA['scale'];assert S==10**7

def spd(v):
 # v is a symmetric integer coefficient matrix given by orbit values.
 # Directed rounding after a common positive scale, then subtract N*I.
 # The difference has entries in [0,1), operator norm <= N.
 mx=max(abs(x) for x in v);scale=max(1,mx//10**8);q=[int(x//scale) for x in v];H=[[q[MI[i,j]] for j in range(N)] for i in range(N)]
 if scale>1:
  for i in range(N):H[i][i]-=N
 prev=1
 for k in range(N):
  p=H[k][k]
  if p<=0:return False
  for i in range(k+1,N):
   for j in range(i,N):
    z,r=divmod(p*H[i][j]-H[i][k]*H[k][j],prev);assert r==0;H[i][j]=H[j][i]=z
  prev=p
 return True

def fixed(t,positive=False):
 if positive:
  a=t;v=(256-a)/3**7;kp=DATA['positive']['kp'];rp=DATA['positive']['rp'];rest=sorted(set(range(len(FREE)))-set(kp));free=DATA['positive']['free'];ks=sp.zeros(N,M)
  for k,o in enumerate(orbits):
   for i,j in o:ks[i,k]+=1
  w=[[Q(1)] for _ in WORDS]
 else:
  a=(128-(1-t)**7)/(1+t**7);v=(a*t**7+2*(1-t)**7)/(2-t)**7;kp=KP;rp=RP;rest=REST;free=DATA['templates'][str(float(t))];ks=KS.subs(T,sp.Rational(t));w=[[(-t)**word.count(i) for i in range(3)] for word in WORDS]
 g0=sp.zeros(M,1)
 for i,(c,k) in enumerate(zip(counts,distinct)):g0[PIV[i]]=sp.Rational(c,int(L[i,PIV[i]]))*(v+(a if k==1 else 0)-(3-k))
 ku=ks*U;k0=-ks*g0;x=sp.zeros(len(FREE),1);assert len(rest)==len(free)
 for j,z in zip(rest,free):x[j]=sp.Rational(z,S)
 z=ku[rp,kp].inv()*(k0[rp,:]-ku[rp,rest]*x[rest,:])
 for j,vv in zip(kp,z):x[j]=vv
 g=g0+U*x;assert ks*g==sp.zeros(ks.rows,1)
 assert all(sum(int(L[i,k])*g[k] for k in range(M))==counts[i]*(v+(a if distinct[i]==1 else 0)-(3-distinct[i])) for i in range(C))
 gv=[Q(z) for z in g]
 # Explicit full kernel check; no reliance on a numerical rank or row selection.
 assert all(sum(gv[MI[i,j]]*w[j][r] for j in range(N))==0 for i in range(N) for r in range(len(w[0])))
 h=[gv[k]+sum(x*y for x,y in zip(w[o[0][0]],w[o[0][1]])) for k,o in enumerate(orbits)];d=lcm(*(x.denominator for x in h));assert spd([int(x*d) for x in h])
 print('PASS fixed',t,'positive',positive,flush=True)

def dot(a,b):return sum((x*y for x,y in zip(a,b) if x and y),ZERO)
def polynomial_system():
 dm=DomainMatrix.from_Matrix(KU[RP,KP]).convert_to(R);inv,det=dm.inv_den();inv=inv.to_list()
 kur=DomainMatrix.from_Matrix(KU[RP,REST]).convert_to(R).to_list();k0r=[x[0] for x in DomainMatrix.from_Matrix(K0[RP,:]).convert_to(R).to_list()]
 kuall=DomainMatrix.from_Matrix(KU).convert_to(R).to_list();k0all=[x[0] for x in DomainMatrix.from_Matrix(K0).convert_to(R).to_list()]
 return inv,det,kur,k0r,kuall,k0all

def build(lo,hi,sysdata):
 inv,det,kur,k0r,kuall,k0all=sysdata;g0=[R.from_sympy(x) for x in G0];d0=R.from_sympy(D0);den=d0*det
 a=DATA['templates'][str(float(lo))];b=DATA['templates'][str(float(hi))];assert len(a)==len(b)==len(REST)
 tau=(TT-R.convert(lo))/R.convert(hi-lo);f=[(R.convert(x)+tau*(y-x))/S for x,y in zip(a,b)]
 rhs=[r-d0*dot(row,f) for row,r in zip(kur,k0r)];s=[dot(row,rhs) for row in inv];x=[ZERO]*len(FREE)
 for i,j in enumerate(REST):x[j]=den*f[i]
 for i,j in enumerate(KP):x[j]=s[i]
 assert all(dot(row,x)==det*r for row,r in zip(kuall,k0all)),'all kernel rows'
 g=[det*v for v in g0]
 for j,k in enumerate(FREE):
  g[k]=x[j];i=trace_row[j];g[PIV[i]]-=R.convert(Q(int(L[i,k]),int(L[i,PIV[i]])))*x[j]
 assert all(sum((int(L[i,k])*g[k] for k in range(M) if L[i,k]),ZERO)==det*sum((int(L[i,k])*g0[k] for k in range(M) if L[i,k]),ZERO) for i in range(C))
 gc=den
 for v in g:
  if v:gc=gc.gcd(v)
  if gc.degree()==0:break
 den=den.exquo(gc);g=[v.exquo(gc) for v in g]
 if den.evaluate(TT,R.convert((lo+hi)/2))<0:den=-den;g=[-v for v in g]
 # Symmetry of Gram orbit values and the exact e_0 equation imply all three
 # kernel equations. Add WW^T and prove strictly positive definite.
 h=[]
 for k,o in enumerate(orbits):
  i,j=o[0];v=sum(((-TT)**(WORDS[i].count(u)+WORDS[j].count(u)) for u in range(3)),ZERO)
  h.append(g[k]+den*v)
 return h+[den]

def bernstein(polys,lo,hi):
 d=int(max(v.degree() for v in polys));co=[[Q(str(v.get((k,),QQ.zero))) for k in range(d+1)] for v in polys];D=lcm(*(x.denominator for v in co for x in v));P0=np.array([[int(v*D) for v in row] for row in co],dtype=object).T
 tr=[[sum((Q(comb(k,j)*comb(i,j),comb(d,j))*lo**(k-j)*(hi-lo)**j for j in range(min(k,i)+1)),Q(0)) for k in range(d+1)] for i in range(d+1)]
 DD=lcm(*(x.denominator for row in tr for x in row));A=np.array([[int(x*DD) for x in row] for row in tr],dtype=object)
 return A@P0

def prove(lo,hi,sysdata):
 h=build(lo,hi,sysdata);net=bernstein(h,lo,hi);assert all(x>0 for x in net[:,-1]);assert all(spd(row) for row in net[:,:-1]);print('PASS local',lo,hi,'degree',len(net)-1,'controls',len(net),flush=True)

def scalar():
 K0=Q(31856086,10**7)
 def av(t):
  a=(128-(1-t)**7)/(1+t**7);return a,(a*t**7+2*(1-t)**7)/(2-t)**7
 rows=[(Q(0),Q(11,10),*av(Q(1))),(Q(11,10),Q(127,100),*av(Q(4,5))),(Q(127,100),Q(1297,1000),*av(Q(76,100))),(Q(1315,1000),Q(136,100),*av(Q(74,100))),(Q(136,100),Q(155,100),*av(Q(7,10))),(Q(155,100),Q(21,10),*av(Q(3,5))),(Q(21,10),Q(3),Q(160),Q(96,2187))]
 for lo,hi,a,v in rows:assert all((2-1/K0+s/(3*K0))**8>=a+v*s**8/3 for s in (lo,hi))
 sf=lambda t:3*(2-t)**8/(2+t**8)
 assert sf(Q(76,100))<Q(1297,1000)**8<Q(1315,1000)**8<sf(Q(74,100))
 def root(q,D=10**14):
  l=0;r=D*3;assert q<Q(r,D)**8
  while r-l>1:
   m=(l+r)//2
   if Q(m,D)**8<=q:l=m
   else:r=m
  return Q(l,D),Q(r,D)
 t=Q(75233,100000);pl,pu=root((256+2*(1-t)**8)/(2+t**8));sl,su=root(sf(t));assert 6-3*pu>0 and 3-su>K0*(6-3*pl)
 print('PASS scalar: strict cyclic witness, seven exterior chords, interior interval',flush=True)
if __name__=='__main__':
 for t in (Q(1),Q(4,5),Q(7,10),Q(3,5)):fixed(t)
 fixed(Q(160),True)
 sysdata=polynomial_system()
 for lo,hi in ((Q(74,100),Q(75,100)),(Q(75,100),Q(76,100))):prove(lo,hi,sysdata)
 scalar();print('PASS complete equal-norm Schatten-8 proof; seconds',round(time.monotonic()-start,1),flush=True)
