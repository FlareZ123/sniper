"""Exact rational certificate for a universal medial-magma coefficient bound.
The only input data are finite profile tests and nonnegative rational dual weights.
No numerical optimization or floating-point comparison is used in acceptance.
"""
from fractions import Fraction as F
from math import isqrt
from itertools import accumulate
from pathlib import Path
import json,sys
from bisect import bisect_left
D=F(1403,200); C=F(847,200)
TS=[25,29,33,36,41,43,44,47,48,56,58,60,61,62,64,68,69,71,72,73,77,80,82,84,86]
T=[F(t,192) for t in TS]; N=len(T)
OLD=[([56,80],[128,64],1152),([58,77],[128,64],1152),([61,71],[128,64],1152),([62,68],[128,64],1152),([33,43,73,84],[64,64,48,16],1280),([29,41,69,82],[48,80,32,32],1283),([25,36,47,73],[32,32,64,64],1280),([36,48,72],[64,64,64],1280),([64],[192],1152),([48],[192],1344),([44,64],[48,144],1229),([60,72],[120,72],1152),([64,68],[96,96],1152),([56,68],[48,144],1200),([64,68],[48,144],1152)]
# A59's exact ten tests: sparse (threshold,a,c), denominator, (vector,r,lambda).
A59=[[[[33,0,1],[43,485014,0],[48,25799,0],[56,78481,0],[60,12899,0],[68,142401,0],[69,136733,0],[71,7740,0],[72,46438,0],[77,64497,0]],1000002,[[[[48,4]],10,6996],[[[43,3],[62,1]],12,20639],[[[43,3],[69,1]],12,192630],[[[43,2],[77,2]],8,5160],[[[48,1],[56,3]],10,930],[[[48,2],[56,2]],10,6182],[[[56,1],[61,3]],6,2948],[[[56,1],[62,3]],6,3931],[[[56,1],[68,3]],6,70335],[[[56,2],[68,2]],7,45777],[[[60,2],[77,2]],5,20639],[[[72,2],[77,2]],3,123833]]],[[[43,439715,0],[56,42954,0],[58,177993,0],[64,264174,0],[71,75163,0]],999999,[[[[56,4]],11,15620],[[[43,3],[64,1]],12,195429],[[[58,3],[71,1]],9,63932],[[[58,3],[90,1]],8,46738],[[[64,3],[71,1]],5,125443]]],[[[33,0,1],[43,78348,0],[56,411617,0],[60,134311,0],[64,154381,0],[69,86453,0],[72,84523,0],[77,50367,0]],1000000,[[[[43,2],[77,2]],8,78348],[[[56,3],[72,1]],9,64840],[[[56,3],[77,1]],9,179081],[[[60,2],[69,2]],6,50946],[[[60,2],[72,2]],6,16210],[[[60,2],[77,2]],5,134311],[[[64,2],[68,2]],5,101119],[[[64,3],[69,1]],5,97260]]],[[[43,118421,0],[48,313467,0],[56,10449,0],[60,88235,0],[64,290248,0],[69,46440,0],[72,8127,0],[80,124613,0]],1000000,[[[[43,2],[77,2]],8,118421],[[[48,3],[80,1]],9,185759],[[[56,2],[72,2]],6,18576],[[[60,2],[69,2]],7,37152],[[[60,3],[69,1]],8,27864],[[[60,2],[72,2]],6,13932],[[[64,3],[80,1]],5,309598]]],[[[43,333317,0],[48,108700,0],[56,106175,0],[60,54871,0],[61,36055,0],[62,46381,0],[64,111106,0],[69,92675,0],[72,31105,0],[77,79616,0]],1000001,[[[[48,4]],11,26352],[[[43,3],[64,1]],12,148141],[[[48,3],[56,1]],11,17568],[[[56,2],[72,2]],6,51202],[[[56,2],[77,2]],6,55115],[[[56,3],[77,1]],7,10941],[[[60,1],[72,3]],4,48812],[[[60,2],[77,2]],5,68269],[[[61,2],[77,2]],5,57688],[[[62,2],[68,2]],6,30979],[[[62,1],[69,3]],5,74070]]],[[[33,0,2],[48,226434,0],[56,95043,0],[58,127877,0],[61,151518,0],[64,174569,0],[68,58190,0],[71,81803,0],[73,63952,0],[77,20615,0]],1000001,[[[[48,3],[77,1]],9,51724],[[[48,3],[82,1]],9,79514],[[[48,1],[94,3]],3,26505],[[[56,2],[71,2]],7,124138],[[[58,2],[71,2]],7,14168],[[[58,2],[77,2]],6,12931],[[[58,3],[77,1]],8,61469],[[[61,2],[71,2]],6,163606],[[[61,2],[72,2]],5,46102],[[[64,3],[68,1]],6,155172]]],[[[33,0,1],[48,357143,0],[60,357143,0],[73,238095,0],[86,47619,0]],1000000,[[[[48,2],[84,2]],6,47619],[[[48,3],[84,1]],9,190476],[[[60,2],[73,2]],6,476190]]],[[[33,0,1],[48,630935,0],[58,72329,0],[61,14651,0],[62,113316,0],[68,66395,0],[71,1391,0],[73,100983,0]],1000000,[[[[48,3],[84,1]],9,373887],[[[58,3],[68,1]],8,19288],[[[58,1],[73,3]],4,173591],[[[61,1],[73,3]],4,58605],[[[62,2],[68,2]],6,75668],[[[62,1],[71,3]],4,3709],[[[62,2],[73,2]],5,89021]]],[[[33,0,1],[48,357143,0],[60,357143,0],[72,238095,0],[86,47619,0]],1000000,[[[[48,2],[84,2]],6,47619],[[[48,3],[84,1]],9,190476],[[[60,2],[72,2]],6,476190]]],[[[33,0,3],[43,367903,0],[48,61317,0],[58,61317,0],[64,369039,0],[72,40878,0],[82,33213,0],[86,66332,0]],999999,[[[[64,4]],7,84027],[[[43,3],[64,1]],12,163512],[[[48,2],[82,2]],6,51098],[[[48,3],[84,1]],9,13626],[[[58,2],[72,2]],6,81756],[[[64,3],[86,1]],5,105980]]]]

def profiles(ts,cap):
 if not ts:yield ()
 else:
  for x in range(cap//ts[0]+1):
   for rest in profiles(ts[1:],cap-x*ts[0]):yield (x,)+rest

def rank_test(ts,a,c,den,ls,c0=0):
 # All gates are first positive ordinary threshold. c0 is ungated slack.
 assert ts==sorted(set(ts)) and all(0<t<96 for t in ts)
 assert len(ts)==len(a)==len(c) and min(a)>=0 and min(c)>=0 and c0>=0 and den==sum(a)>0
 V=[];b={t:F(x,den) for t,x in zip(ts,c)}
 for vs,r,l in ls:
  assert vs and sorted(set(t for t,v in vs))==[t for t,v in vs] and all(t in ts and v>0 for t,v in vs) and r>=0 and l>=0
  vals=dict(vs);v=list(accumulate(vals.get(t,0) for t in ts));V.append((v,r,l));b[vs[0][0]]+=F(l*r*r,64*den)
 count=0
 for X in profiles(ts,191):
  p=max([i+1 for i,x in enumerate(X) if x]+[0]);left=16*sum(a[:p]);right=16*(c0+sum(c[:p]))
  for v,r,l in V:
   s=sum(x*w for x,w in zip(X,v));q=sum(x*w*w for x,w in zip(X,v));right+=l*(r*s-s*s+q)
  assert left<=right,(ts,X,left,right)
  count+=1
 ar={t:F(x,den) for t,x in zip(ts,a)}
 assert all(t in TS for t in ts if ar[t] or b[t])
 return ([ar.get(t,F(0)) for t in TS],[b.get(t,F(0)) for t in TS],F(c0,den)),count

def make_rows(new):
 rows=[];counts=[];count=0
 for ts,ws,rhs in OLD:
  assert ts==sorted(set(ts)) and all(0<t<96 for t in ts) and len(ts)==len(ws) and min(ws)>0 and sum(ws)==192 and rhs>768
  v=list(accumulate(ws))
  for X in profiles(ts,191):
   s=sum(x*w for x,w in zip(X,v));q=sum(x*w*w for x,w in zip(X,v));m=max([w for x,w in zip(X,v) if x]+[0]);assert s*s-q<=(rhs-768)*(s-m);count+=1
  ar=dict(zip(ts,ws));rows.append(([F(ar.get(t,0),192) for t in TS],[F(rhs-768,768) if t==ts[0] else F(0) for t in TS],F(0)))
 counts.append(count)
 count=0
 for ac,den,ls in A59:
  ts=sorted(set(t for t,a,c in ac)|set(t for vs,r,l in ls for t,v in vs));a={t:a for t,a,c in ac};c={t:c for t,a,c in ac}
  row,k=rank_test(ts,[a.get(t,0) for t in ts],[c.get(t,0) for t in ts],den,ls);rows.append(row);count+=k
 counts.append(count);count=0
 for t in new:
  ts=t['ts'];assert not any(t['kappa']) and len(t['c'])==len(ts)+1
  ls=[]
  for vs,g,r,w,l in t['lambda']:
   assert w==0 and 1<=g<=len(ts) and ts[g-1]==vs[0][0]
   ls.append((vs,r,l))
  row,k=rank_test(ts,t['a'],t['c'][1:],t['den'],ls,t['c'][0]);rows.append(row);count+=k
 counts.append(count)
 print('PASS exact finite coverage profiles:',counts,flush=True)
 return rows

def sqrt_up(x,scale=10**10):
 assert x>=0
 z=isqrt((x.numerator*scale*scale)//x.denominator)
 if z*z*x.denominator<x.numerator*scale*scale:z+=1
 return F(z,scale)

def prepare(rows,data):
 scale=data['scale'];assert scale>0 and data['ts']==TS
 out=[]
 for y,entries in data['anchors']:
  assert y>0;omega=[F(0)]*N;tau=[F(0)]*N;rhs=F(0)
  for ix,li,qsp in entries:
   assert 0<=ix<len(rows) and li>=0
   lam=F(li,scale);a,b,b0=rows[ix];q=[F(0)]*N
   for j,v in qsp:
    assert 0<=j<N and 0<=v<=scale;q[j]=F(v,scale)
   rhs+=lam*(1+b0+sum(b)+sum(max(F(0),aa-bb)*qq*qq for aa,bb,qq in zip(a,b,q)))
   for i,(aa,bb,qq) in enumerate(zip(a,b,q)):
    omega[i]+=2*lam*aa
    tau[i]+=lam*(2*bb+2*(aa-bb)*qq if aa>=bb else aa+bb)
  # Rounded coefficients preserve the weighted coverage inequality: left down, right up.
  S=10**9;omega=[F((x*S).__floor__(),S) for x in omega];tau=[F((x*S).__floor__(),S) for x in tau];rhs=F((rhs*S).__ceil__(),S)
  out.append((F(y,10000),omega,tau,rhs))
 return out

def water(E,cap,W,K):
 # PAVA pools adjacent decreasing ratios; each merge majorizes linear objective on nondecreasing P.
 blocks=[]
 for w,k in zip(W,K):
  assert w>=0 and k>0
  blocks.append((w,k))
  while len(blocks)>1 and blocks[-2][0]*blocks[-1][1]>blocks[-1][0]*blocks[-2][1]:
   a,b=blocks.pop();c,d=blocks.pop();blocks.append((a+c,b+d))
 # Relax monotonicity on pooled blocks; maximize linear functional on capped ellipsoid.
 coords=[(F(1),F(1),cap)]+[(w,k,F(1)) for w,k in blocks if w>0]
 coords.sort(key=lambda z:z[1]*z[2]/z[0])
 S=sum(w*w/k for w,k,c in coords);val=F(0)
 for w,k,c in coords:
  if E<=S*(k*c/w)**2:return val+sqrt_up(E*S)
  E-=k*c*c;S-=w*w/k;val+=w*c
  assert E>=0 and S>=0
 return val

def upper_charge(y,anchor,den=1536):
 assert den%192==0
 _,omega,tau,rhs=anchor
 maxv=None
 # precompute suffix sums, cumulative ordinary weights
 tail=list(accumulate(tau[::-1]))[::-1]+[F(0)]
 pref=[F(0)]+list(accumulate(omega))
 y2=y*y;inv=1/y2
 for j in range(1,den//2+1):
  l=F(j-1,den);r=F(j,den)
  # min of h+1/(y^2 h) on (l,r].
  if l*y>=1:E=1-l-inv/l
  elif r*y<=1:E=1-r-inv/r
  else:E=1-2/y
  if E<0:continue
  k=bisect_left(T,r);kk=k
  # zero last coefficient when lower cap boundary is a threshold: allow P=1 freely.
  if kk and T[kk-1]==l:kk-=1
  K=[(1/T[i]-1/(T[i+1] if i+1<k else l))*inv for i in range(kk)]
  cap=sqrt_up(1-2*l)
  sc=water(E,cap,omega[:kk],K)-pref[kk]-tail[k]
  if maxv is None or sc>maxv:maxv=sc
 assert maxv is not None
 return rhs+maxv

def positive_lower(a):
 # L_d(y) is positive and increasing for y>=2, D<8. Rational upper sqrt(D).
 return a/sqrt_up(D)*(1-a+a**3/D)

def negative_lower(a,b):
 # A59 symmetric reverse branch, exact rectangle lower bound.
 A=(D-max(C,a*a))**2/D;assert A>0
 X=sqrt_up(D);minnum=None
 for k in range(2000):
  t,u=F(k,2000),F(k+1,2000)
  s=min(F(1),(1-u)**2/A);z=1-X*(1-s)
  L=C*t+4*(1-u*u)**2*max(F(0),z-u)
  if minnum is None or L<minnum:minnum=L
 return minnum/(sqrt_up(D)*b)

def verify(rows,data,den=3072):
 anchors=prepare(rows,data);assert anchors
 assert D<8 and D>0 and 1-2+8/D>0 and -1+12/D>0
 # for y>=2.3 the weaker row-energy lower bound already exceeds 1.
 Y=F(23,10);B=Y*Y/D*(1-Y+Y**3/D)**2+2/Y
 z=1-Y+Y**3/D;deriv=2*Y/D*z*z+2*Y*Y/D*z*(-1+3*Y*Y/D)-2/(Y*Y)
 assert B>1 and deriv>0
 # Adaptive exact cover: try broad interval, bisect only on failure. Candidate anchors are hints.
 cache={};used=[]
 def ub(y):
  if y not in cache:
   near=sorted(anchors,key=lambda a:abs(a[0]-y))[:2]
   cache[y]=min(upper_charge(y,a,den) for a in near)
  return cache[y]
 def cover(a,b,branch,depth=0):
  assert depth<=18,(a,b,branch,'too fine')
  if branch=='negative':
   if b*b<=C or D-a*a<=0 or (D-a*a)**2<D:return
   low=negative_lower(a,b)
  else:low=positive_lower(a)
  up=ub(b)
  if low>up:
   used.append((branch,a,b,low-up));return
  if b-a<F(1,100000):raise AssertionError((branch,a,b,float(low),float(up)))
  mid=(a+b)/2;cover(a,mid,branch,depth+1);cover(mid,b,branch,depth+1)
 # cover both feasible branches; negative y lies in (sqrt(C),sqrt(D-sqrt(D))].
 assert F(2057,1000)**2<C
 H=F(211,100);assert D-H*H>0 and (D-H*H)**2<D
 # Coarse initial breaks align with anchors and avoid extreme broad boxes.
 for a,b in zip([F(2),F(208,100)]+[F(k,100) for k in range(210,230)], [F(208,100),F(210,100)]+[F(k,100) for k in range(211,231)]):cover(a,b,'positive')
 cover(F(2057,1000),H,'negative')
 for branch in ['positive','negative']:
  v=[r for r in used if r[0]==branch];print('PASS',branch,len(v),'intervals, min rational gap >',min(r[3] for r in v),flush=True)
 print('PASS all boxes',len(used),'distinct upper endpoints',len(cache),flush=True)
 return used

if __name__=='__main__':
 here=Path(__file__).parent
 rows=make_rows(json.load(open(here/'joint16_tests.json')))
 data=json.load(open(here/'joint16_anchors.json'))
 verify(rows,data,int(sys.argv[1]) if len(sys.argv)>1 else 3072)
