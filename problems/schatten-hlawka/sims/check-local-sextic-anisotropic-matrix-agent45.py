#!/usr/bin/env python3
"""Exact polynomial local anisotropic Schatten-6 support certificate.
All identity, Bernstein and positive-definiteness operations are exact.
Requires NumPy (object arrays only) and SymPy (QQ polynomial arithmetic).
"""
from fractions import Fraction as Q
from itertools import product,permutations
from math import comb,lcm
from pathlib import Path
import json,time
import sympy as sp
from sympy.polys.matrices import DomainMatrix
import numpy as np
T=sp.Symbol('t'); P=lambda x:sp.Poly(x,T,domain=sp.QQ);ZERO=P(0)
W=list(product(range(3),repeat=3));N=27;IDX={w:i for i,w in enumerate(W)};IJ=[(i,j) for i in range(N) for j in range(i,N)];M=len(IJ)
def canon(w):return min(v[k:]+v[:k] for v in (w,w[::-1]) for k in range(6))
CL=sorted({canon(w) for w in product(range(3),repeat=6)});CI={w:i for i,w in enumerate(CL)};assert len(CL)==92
MAP=[CI[canon(W[i][::-1]+W[j])] for i,j in IJ];CNT=[1 if i==j else 2 for i,j in IJ];PIV=[MAP.index(c) for c in range(92)]
POLS=[(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,1,0),(1,0,1),(0,1,1)]
POL=[[0]*7 for _ in CL]
for w in product(range(3),repeat=6):
 c=CI[canon(w)]
 for j,co in enumerate(POLS):
  if all(co[i] for i in w):POL[c][j]+=1 if j<4 else -1
def poly_matrix(vals):return np.array([P(x) for x in np.asarray(vals,dtype=object).ravel()],dtype=object).reshape(np.shape(vals))
def zeros(shape):return np.full(shape,ZERO,dtype=object)
def mat(v):
 out=zeros((N,N));assert len(v)==M
 for (i,j),q in zip(IJ,v):out[i,j]=out[j,i]=q
 return out
def trace(G):
 ans=[ZERO]*92
 for k,(i,j) in enumerate(IJ):ans[MAP[k]]+=CNT[k]*G[i,j]
 return ans
def rhs(ab):return [sum((v*w for v,w in zip(row,ab)),ZERO) for row in POL]
def pzero(A):return all(v.is_zero for v in np.asarray(A,dtype=object).flat)
def base():
 orbits=[];seen=set()
 for i in range(N):
  for j in range(i,N):
   if (i,j) in seen:continue
   o=set()
   for p in permutations(range(3)):
    for rev in (False,True):
     a=tuple(p[k] for k in W[i]);b=tuple(p[k] for k in W[j]);a,b=(a[::-1],b[::-1]) if rev else (a,b);u,v=IDX[a],IDX[b];o.update(((u,v),(v,u)))
   assert not o&seen;seen.update(o);orbits.append(o)
 assert len(orbits)==44 and len(seen)==729
 mi=np.empty((N,N),dtype=int);L=[[0]*44 for _ in CL]
 for k,o in enumerate(orbits):
  for i,j in o:mi[i,j]=k;L[CI[canon(W[i][::-1]+W[j])]][k]+=1
 BP=[4,15,19,30,31,3,33,8,28,24,14,12,37,1,42,26,13,25,23,35,43,18,29,27,16,36,41,11,0,22]
 BR=[25,4,27,7,17,18,20,58,92,19,103,11,12,14,16,28,37,13,43,2,95,105,102,96,15,36,35,97,108,0]
 BF=sorted(set(range(44))-set(BP));fv=sp.Matrix([sp.Rational(x,10000) for x in [766,5678,13363,-28183,14416,120726,20292,12203,-20999,65034,34230,15890,9385,60781]])
 A=(32-(1-T)**5)/(1+T**5);V=(A*T**5+2*(1-T)**5)/(2-T)**5
 r=[sum(x*y for x,y in zip(row,[A,A,A,V,1,1,1])) for row in POL]
 for i in range(N):L.append([sum((-T)**W[j].count(0) for u,j in o if u==i) for o in orbits]);r.append(0)
 L=sp.Matrix(L);r=sp.Matrix(r);B=L[BR,BP];R=r[BR,:]-L[BR,BF]*fv
 dm=DomainMatrix.from_Matrix(B).convert_to(sp.QQ.poly_ring(T));inv,den=dm.inv_den();inv=inv.to_Matrix();den=dm.domain.to_sympy(den)
 sol=(inv*R).applyfunc(lambda q:sp.cancel(q/den));g=[0]*44
 for i,j in enumerate(BP):g[j]=sol[i]
 for i,j in enumerate(BF):g[j]=fv[i]
 D0=8*T*(T-2)**6*(T+1)*(T*T-T+1)*(T**4-T**3+T*T-T+1)
 hg=[P(sp.cancel(x*D0)) for x in g];H0=np.array([[hg[mi[i,j]] for j in range(N)] for i in range(N)],dtype=object)
 assert trace(H0)==rhs([P(sp.cancel(x*D0)) for x in [A,A,A,V,1,1,1]])
 E=poly_matrix([[(-T)**w.count(j) for j in range(3)] for w in W]);assert pzero(H0@E)
 return P(D0),H0,E,A,V
# Three exact trace-null directions, correcting the three off-diagonal kernel entries.
NS=[29,329,133];PAIRS=[(0,1),(0,2),(1,2)]
D=[]
for j in NS:
 i=PIV[MAP[j]];v=[ZERO]*M;v[j]=P(CNT[i]);v[i]=P(-CNT[j]);D.append(mat(v))
assert all(all(x.is_zero for x in trace(d)) for d in D)
def off(G,E):
 H=E.T@G@E;return np.array([H[i,j] for i,j in PAIRS],dtype=object)
def fix(G,E,rnum,den,tar,DO,adj):
 """Return numerator for exact Gram with denominator den*DO."""
 H=G*den;old=trace(H)
 for c,k in enumerate(PIV):
  i,j=IJ[k];H[i,j]=H[j,i]=H[i,j]+(rnum[c]-old[c])*sp.Rational(1,CNT[k])
 delta=np.array([tar[i,j]*den for i,j in PAIRS],dtype=object)-off(H,E)
 qq=-(adj@delta);H=H*DO+sum((D[j]*qq[j] for j in range(3)),zeros((N,N)))
 assert trace(H)==[x*DO for x in rnum]
 assert pzero(E.T@H@E-tar*den*DO)
 return H
def interp(samples):
 x,y,z=samples;return [x,-3*x+4*y-z,2*x-4*y+2*z]
def build():
 D0,H0,E,A,V=base();print('base exact',flush=True)
 O=sp.Matrix([[off(D[j],E)[i].as_expr() for j in range(3)] for i in range(3)])
 det=sp.factor(O.det());assert sp.expand(det-8*(T+1)**6*(T**3-2*T*T+T+1)*(3*T**3-4*T*T+T-1))==0
 DO=P(-det);adj=poly_matrix(O.adjugate().tolist())
 data=json.loads(Path(__file__).with_name('local-sextic-anisotropic-template-agent45.json').read_text());S=data['scale'];assert S==10**8
 gg=[mat([P(sp.Rational(x,S)) for x in row]) for row in data['G1']];gg=[gg[0],gg[1]-gg[0]]
 mm=interp([poly_matrix([[sp.Rational(x,S) for x in r] for r in a]) for a in data['M']]);g2=interp([mat([P(sp.Rational(x,S)) for x in row]) for row in data['G2']]);assert len(gg)==2 and len(mm)==len(g2)==3
 assert all(pzero(m-m.T) for m in mm)
 Z=[np.array([P(sp.Rational(1,3)),P(sp.Rational(1,3)),P(sp.Rational(-2,3))],dtype=object),np.array([P(sp.Rational(1,3)),P(sp.Rational(-2,3)),P(sp.Rational(1,3))],dtype=object)]
 h=P((1-T)**6);B=64-h;C=64+2*h;lamnum=P(T**6-1)
 G1=[];G2=[]
 for g,z in zip(gg,Z):
  r=rhs([-v*B for v in z]+[ZERO]+[-lamnum*v for v in z[::-1]])
  G1.append(fix(g,E,r,B,zeros((3,3)),DO,adj))
 for g,m in zip(g2,mm):
  trm=sum((m[i,i] for i in range(3)),ZERO);dn=[-m[i,i]*C+h*trm for i in range(3)]
  r=rhs([ZERO]*4+dn[::-1]);G2.append(fix(g,E,r,B*C,m,DO,adj))
 den=D0*B*C*DO;G0=H0*B*C*DO;G1=[g*D0*C for g in G1]+[zeros((N,N))];G2=[g*D0 for g in G2]
 keep=[i for i in range(N) if i not in (IDX[(0,1,1)],IDX[(1,2,2)],IDX[(2,0,0)])]
 restriction=sp.Matrix([[E[i,j].as_expr() for j in range(3)] for i in (IDX[(0,1,1)],IDX[(1,2,2)],IDX[(2,0,0)])]);assert sp.factor(restriction.det())==(T+1)**2*(T*T-T+1)**2
 # Congruence by [W/delta,K] for delta>0. Common positive denominator den.
 H=np.empty((3,3,N,N),dtype=object)
 for i in range(3):
  for j in range(3):H[i,j]=zeros((N,N))
 for i in range(3):
  H[i,0,:3,:3]=mm[i]*den
  if i==0:H[i,0,3:,3:]=G0[np.ix_(keep,keep)]
  X=E.T@G1[i][:,keep];H[i,0,:3,3:]=X;H[i,0,3:,:3]=X.T
  H[i,1,3:,3:]=G1[i][np.ix_(keep,keep)]
  X=E.T@G2[i][:,keep];H[i,1,:3,3:]=X;H[i,1,3:,:3]=X.T
  H[i,2,3:,3:]=G2[i][np.ix_(keep,keep)]
 for i in range(3):
  for j in range(3):assert pzero(H[i,j]-H[i,j].T)
 # A fixed invertible congruence improves rational rounding margins.
 for a in range(N):
  for b in range(N):H[:,:,a,b]*=(20 if a<3 else 1)*(20 if b<3 else 1)
 print('Gram identity exact; polynomial degree',max(p.degree() for p in H.flat if not p.is_zero),flush=True)
 return H
def bernstein(H,lo,hi,delta_max):
 ps=[H[i,j,a,b] for i in range(3) for j in range(3) for a,b in IJ];d=int(max(p.degree() for p in ps if not p.is_zero));co=[];D=1
 for p in ps:
  vals=[Q(p.nth(k)) for k in range(d+1)];co.append(vals)
  for v in vals:D=lcm(D,v.denominator)
 P0=np.array([[int(v*D) for v in vals] for vals in co],dtype=object).T
 trans=[[sum((Q(comb(k,j)*comb(i,j),comb(d,j))*lo**(k-j)*(hi-lo)**j for j in range(min(k,i)+1)),Q(0)) for k in range(d+1)] for i in range(d+1)]
 DD=lcm(*(x.denominator for row in trans for x in row));BT=np.array([[int(v*DD) for v in row] for row in trans],dtype=object)
 out=(BT@P0).reshape((d+1,3,3,M))
 a,b,c=(out[:,i].copy() for i in range(3));out[:,0]=2*a;out[:,1]=2*a+b;out[:,2]=2*(a+b+c)
 n,de=delta_max.numerator,delta_max.denominator
 a,b,c=(out[:,:,i].copy() for i in range(3));out[:,:,0]=2*de*de*a;out[:,:,1]=2*de*de*a+n*de*b;out[:,:,2]=2*(de*de*a+n*de*b+n*n*c)
 return out
def split(net,axis):
 a=np.moveaxis(net,axis,0);d=len(a)-1;tmp=a.copy();l=[tmp[0]*2**d];r=[tmp[-1]*2**d]
 for k in range(1,d+1):
  tmp=tmp[:-1]+tmp[1:];l.append(tmp[0]*2**(d-k));r.append(tmp[-1]*2**(d-k))
 return np.moveaxis(np.array(l,dtype=object),0,axis),np.moveaxis(np.array(r[::-1],dtype=object),0,axis)
def spd(v):
 # Directed integer rounding: v/scale differs from the rounded symmetric
 # matrix by entries in [0,1); the operator norm of the error is <= N.
 # Hence positive definiteness after subtracting N*I proves the original.
 mx=max(abs(x) for x in v);scale=max(1,mx//10**12)
 H=[[0]*N for _ in range(N)]
 for (i,j),q in zip(IJ,v):H[i][j]=H[j][i]=int(q//scale)
 if scale>1:
  for i in range(N):H[i][i]-=N
 prev=1
 for k in range(N):
  p=H[k][k]
  if p<=0:return False
  for i in range(k+1,N):
   for j in range(i,N):
    z,r=divmod(p*H[i][j]-H[i][k]*H[j][k],prev);assert r==0;H[i][j]=H[j][i]=z
  prev=p
 return True
def prove_psd(net):
 stack=[(net,0)];leaves=nodes=checked=0;depth=0;start=time.monotonic()
 while stack:
  v,d=stack.pop();nodes+=1
  allpd=True
  for row in v.reshape(-1,M):
   checked+=1
   if not spd(row):allpd=False;break
  if allpd:
   leaves+=1;depth=max(depth,d)
   print('matrix leaf',leaves,'theta depth',d,'checked',checked,'seconds',round(time.monotonic()-start,1),flush=True);continue
  assert d<8,'uncertified Bernstein cell'
  x,y=split(v,1);stack.extend(((x,d+1),(y,d+1)))
 assert nodes==2*leaves-1;print('PASS exact matrix PSD:',leaves,'cells;',len(net.reshape(-1,M))*leaves,'positive leaf control matrices; theta depth',depth,flush=True)
if __name__=='__main__':
 H=build();net=bernstein(H,Q(725,1000),Q(739,1000),Q(27,20));prove_psd(net)
