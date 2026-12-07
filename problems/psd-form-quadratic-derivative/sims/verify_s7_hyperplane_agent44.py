#!/usr/bin/env python3
"""Exact replay of S7-invariant restrictions of the small A82 sextic.
Only Python standard library and NumPy (object arrays of Python integers).
No pickle, floating point, optimizer, or external algebra system is used.
"""
import itertools, math, json, base64, zlib, sys
from pathlib import Path
from fractions import Fraction as Q
from math import comb
import numpy as np

E4=sorted((e for e in itertools.product(range(5),repeat=3) if sum(e)==4),reverse=True)
# 5 variables u,v,s,t,r; the input sextic uses z,p2,p3,p4,p5,p6.
B=((6,0,0,0,0,0),(4,1,0,0,0,0),(3,0,1,0,0,0),
 (2,2,0,0,0,0),(2,0,0,1,0,0),(1,1,1,0,0,0),(1,0,0,0,1,0),
 (0,3,0,0,0,0),(0,1,0,1,0,0),(0,0,2,0,0,0),(0,0,0,0,0,1))
SMALL=(49,-330,414,489,718,-1515,-1484,26,-238,2000,537)
OLD=(196192,-1350458,1751613,2072032,2696453,-6515526,-5573536,91315,-857125,8241432,1970274)
# A12's corrected rational polynomial, multiplied by a common positive denominator.
_corr=list(map(Q,OLD));_corr[0]+=Q(97813571872,253440027);_corr[7]+=Q(173043696245,261954972)
_den=math.lcm(*(x.denominator for x in _corr));CORR=tuple(int(x*_den) for x in _corr)
Z=(0,)*5
ONE={Z:1}
X=[{tuple(int(i==j) for j in range(5)):1} for i in range(5)]
def add(*ps):
 out={}
 for p in ps:
  for e,c in p.items():out[e]=out.get(e,0)+c
 return {e:c for e,c in out.items() if c}
def scale(p,n):return {e:c*n for e,c in p.items() if c*n}
def mul(p,q):
 out={}
 for e,c in p.items():
  for f,d in q.items():
   g=tuple(a+b for a,b in zip(e,f));out[g]=out.get(g,0)+c*d
 return {e:c for e,c in out.items() if c}
def prod(ps):
 out=ONE
 for p in ps:out=mul(out,p)
 return out
def powp(p,n):return prod([p]*n)
def diff(p,j):return {e[:j]+(e[j]-1,)+e[j+1:]:c*e[j] for e,c in p.items() if e[j]}

def features(chart,k,coeffs=SMALL,line=False):
 u,v,s,t,r=X;oth=[j for j in range(3) if j!=chart];w=[None]*3
 if line:w[chart]=s;w[oth[0]]=mul(u,s);w[oth[1]]=mul(v,s)
 else:w[chart]=scale(add(mul(u,s),mul(v,t)),-1);w[oth[0]]=s;w[oth[1]]=t
 z,b,a=w;d=(0,6,8,9)[k];D=77*d
 y=(add(scale(b,-2*D//11),scale(r,(7-k)*D//d)),add(scale(b,-2*D//11),scale(r,-k*D//d)),add(scale(b,7*D//11),scale(a,5*D//7)),add(scale(b,7*D//11),scale(a,-5*D//7)))
 Y=[list(map(lambda j:powp(p,j),range(7))) for p in y]
 S=[add(scale(Y[0][j],k),scale(Y[1][j],7-k)) for j in range(7)]
 p=[scale(z,D)]+[add(S[j],Y[2][j],Y[3][j]) for j in range(2,7)]
 powers=[[powp(x,j) for j in range(7)] for x in p]
 def term(e):return prod([powers[j][a] for j,a in enumerate(e)])
 f={};lap={}
 # compute 7*Delta in the scaled angular coordinates.  For p_i, i>=2,
 # 7 Delta p_i=6*i*(i-1)*S[i-2]; 7 grad p_i.grad p_j=
 # i*j*(7*S[i+j-2]-S[i-1]*S[j-1]).
 for e,c in zip(B,coeffs):
  f=add(f,scale(term(e),c))
  for i in range(1,6):
   if not e[i]:continue
   g=list(e);g[i]-=1;j=i+1
   lap=add(lap,scale(mul(term(g),S[j-2]),c*e[i]*6*j*(j-1)))
   for h in range(1,6):
    if not g[h]:continue
    hh=h+1;gg=g.copy();gg[h]-=1
    assert j+hh-2<=6
    ip=add(scale(S[j+hh-2],7),scale(mul(S[j-1],S[hh-1]),-1))
    lap=add(lap,scale(mul(term(gg),ip),c*e[i]*g[h]*j*hh))
 F=[scale(diff(diff(f,2),2),42),scale(diff(diff(f,3),3),42),scale(diff(diff(f,2),3),42),scale(lap,D*D)]
 if line:F=[F[0],F[3]]
 A=np.zeros((len(F),len(E4),7,7),dtype=object)
 for i,f in enumerate(F):
  for e,c in f.items():
   assert sum(e[2:])==4 and e[0]<=6 and e[1]<=6
   A[i,E4.index(e[2:]),e[0],e[1]]=c
 return A,42*D**6

def transform(a,b,d):
 a,b=Q(a),Q(b);den=math.lcm(a.denominator,b.denominator);A=int(a*den);B=int(b*den);L=math.lcm(*(comb(d,j) for j in range(d+1)))
 return np.array([[sum(comb(k,j)*comb(i,j)*(L//comb(d,j))*A**(k-j)*(B-A)**j*den**(d-k) for j in range(min(k,i)+1)) for k in range(d+1)] for i in range(d+1)],dtype=object)
T=transform(-1,1,4)
L=np.array([[comb(i,j)*2**(4-i) if j<=i else 0 for j in range(5)] for i in range(5)],dtype=object)
R=np.array([[comb(4-i,j-i)*2**i if j>=i else 0 for j in range(5)] for i in range(5)],dtype=object)

def positive(b):
 todo=[(b,0)];n=0;deep=0
 while todo:
  A,d=todo.pop();n+=1;deep=max(deep,d)
  if min(A.flat)>0:continue
  assert min(A[0,0],A[0,4],A[4,0],A[4,4])>0,'nonpositive corner'
  assert d<18,'unproved box at depth cap'
  sx=max(abs(A[i+1,j]-A[i,j]) for i in range(4) for j in range(5));sy=max(abs(A[i,j+1]-A[i,j]) for i in range(5) for j in range(4))
  if sx>=sy:todo.extend([(L@A,d+1),(R@A,d+1)])
  else:todo.extend([(A@L.T,d+1),(A@R.T,d+1)])
 return n,deep

def quartic(c,line=False):
 n=0;dep=0
 if line:
  assert all(not x for e,x in zip(E4,c) if e[1])
  for o in (0,2):
   A=np.zeros(5,dtype=object)
   for e,x in zip(E4,c):A[e[o]]+=x
   todo=[(T@A,0)]
   while todo:
    B,d=todo.pop();n+=1;dep=max(dep,d)
    if min(B)>0:continue
    assert B[0]>0 and B[4]>0 and d<18,'unproved binary box'
    todo.extend([(L@B,d+1),(R@B,d+1)])
  return n,dep
 for ch in range(3):
  o=[i for i in range(3) if i!=ch];A=np.zeros((5,5),dtype=object)
  for e,x in zip(E4,c):A[e[o[0]],e[o[1]]]+=x
  a,b=positive(T@A@T.T);n+=a;dep=max(dep,b)
 return n,dep

def replay(records,coeffs=SMALL,line=False):
 assert len(records)==3
 total=0
 for ch,leaves in enumerate(records):
  row=[features(ch,k,coeffs,line)[0] for k in (1,2,3)];bybox={}
  for box,ops in leaves:
   assert len(box)==4 and len(ops)==(2 if line else 4) and all(type(x)==int for x in ops)
   b=tuple(map(Q,box));assert b not in bybox;bybox[b]=ops
  n=0;deep=0;nb=0;md=0
  def walk(b,depth):
   nonlocal n,deep,nb,md
   a,c,e,f=b
   if b not in bybox:
    assert depth<24,'normal chart not covered'
    if c-a>=f-e:
     m=(a+c)/2;walk((a,m,e,f),depth+1);walk((m,c,e,f),depth+1)
    else:
     m=(e+f)/2;walk((a,c,e,m),depth+1);walk((a,c,m,f),depth+1)
    return
   ops=bybox.pop(b);nb+=1;md=max(md,depth);U=transform(a,c,6);V=transform(e,f,6)
   for A in row:
    coeff=sum(op*A[i] for i,op in enumerate(ops))
    C=np.array([U@cc@V.T for cc in coeff]).transpose(1,2,0)
    for i in range(7):
     for j in range(7):
      v,d=quartic(C[i,j],line);n+=v;deep=max(deep,d)
  walk(tuple(map(Q,(-1,1,-1,1))),0);assert not bybox,'unused records'
  print('chart',ch,'normal leaves',nb,'normal depth',md,'quartic controls',147*nb,'projective tree nodes',n,'projective depth',deep,flush=True);total+=nb
 print('PASS: full cover,',total,'normal leaves')

if __name__=='__main__':
 data=Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('s7_hyperplane_agent44.b64'))
 rec=json.loads(zlib.decompress(base64.b64decode(data.read_text())),parse_float=Q)
 if isinstance(rec,list):replay(rec)
 else:
  for name,co,li in [('old_hyper',OLD,False),('old_hyper',CORR,False),('small_line',SMALL,True),('old_line',OLD,True),('old_line',CORR,True)]:
   print('replay',name,'corrected',co==CORR,flush=True);replay(rec[name],co,li)
  # H7 itself: no scalar coordinates; a positive angular Laplacian suffices.
  for co in (SMALL,OLD,CORR):
   for k in (1,2,3):
    A,_=features(0,k,co);assert A[3,E4.index((0,0,4)),0,0]>0
  print('PASS: H7 angular-only restrictions')
