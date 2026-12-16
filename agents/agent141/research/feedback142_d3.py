#!/usr/bin/env python3
"""Exact rational certificate for uniform inactive finite-orbit ratio.
Extends Agent136's low_middle_certificate.py (polygon utilities and
shift-independent diameter forms) by joint-tail diameter feedback.
"""
from fractions import Fraction as F
import argparse, time, math
from functools import lru_cache
from bisect import bisect_left, insort
from heapq import heappush, heappop
from collections import Counter

slabs=[(F(0),F(0),[(0,1,0,0)]),(F(0),F(1,2),[(1,0,1,1),(2,0,0,1),(0,1,0,0)]),
       (F(1,2),F(1,2),[(1,0,1,1),(0,1,0,1)]),
       (F(1,2),F(1),[(2,-1,1,2),(1,0,1,1),(0,1,0,1)])]

def dedup(a):
 b=[]
 for x in a:
  if not b or x!=b[-1]: b.append(x)
 if len(b)>1 and b[0]==b[-1]: b.pop()
 return b

def val(f,p): return f[0]+f[1]*p[0]+f[2]*p[1]
def pv(f,p): return val(f,p)+f[3]*p[0]*p[1]
def clip(a,l):
 if not a:return []
 out=[];prev=a[-1];vp=val(l,prev)
 for cur in a:
  vc=val(l,cur)
  if (vp<0)!=(vc<0):
   x=vp/(vp-vc);out.append(tuple(v+x*(w-v) for v,w in zip(prev,cur)))
  if vc>=0:out.append(cur)
  prev,vp=cur,vc
 return dedup(out)

def maximum(p,a):
 b=max(pv(p,x) for x in a)
 if b>0:return b
 for u,v in zip(a,a[1:]+a[:1]):
  dt=v[0]-u[0];dp=v[1]-u[1];A=p[3]*dt*dp;B=p[1]*dt+p[2]*dp+p[3]*(u[0]*dp+u[1]*dt)
  if A<0 and 0<B<-2*A:
   x=-B/(2*A);b=max(b,pv(p,u)+B*x+A*x*x)
 return b

def sub(P,L,R):return (P[0]-R*L[0],P[1]-R*L[1],P[2]-R*L[2],P[3])
def prune(forms,a):
 forms=sorted(set(forms));vs=[tuple(val(f,x) for x in a) for f in forms]
 return [f for i,f in enumerate(forms) if not any(i!=j and all(x<=y for x,y in zip(vs[i],vs[j])) and (vs[i]!=vs[j] or j<i) for j in range(len(forms)))]
def regions(forms,a):
 for f in prune(forms,a):
  b=a
  for g in forms:
   b=clip(b,tuple(x-y for x,y in zip(f,g)))
   if not b:break
  if b:yield f,b

def setup(H,low=F(1)):
 assert low>0 and H>=low
 cells=[]
 # Both thresholds in height change order only at half-integer t cuts.
 for j in range(math.ceil(2*H)):
  tl,tr=F(j,2),F(j+1,2)
  mid=(tl+tr)/2
  for pl,pr,segs in slabs:
   a=dedup([(tl,pl),(tr,pl),(tr,pr),(tl,pr)])
   a=clip(clip(a,(-low,1,1)),(H,-1,-1))
   if not a:continue
   base=[];joint=[];base_terms=[];joint_terms=[]
   prev=(0,0)
   K=math.ceil(H)+1
   for ra,rc,C1,C2 in segs:
    sl=(rc-prev[0],ra-prev[1]);prev=(rc,ra)
    for k in range(1,K+1):
     # min(k,t+C1) affine in each half-cell.
     u,v=(1,C1) if tr+C1<=k else (0,k)
     assert tr+C1<=k or tl+C1>=k
     base.append((k,rc+v,u,ra))
     # For first layer height y in (k-1,k], stop at I1=t+C1.
     end=(v,u); length=(end[0]-k+1,end[1])
     if length[0]+length[1]*mid>0:base_terms.append((k,sl,length))
    for k in range(1,K+1):
     # Joint second layer at height I1+Y, Y=min(k,beta2).
     u,v=(1,C2-C1) if tr+C2-C1<=k else (0,k)
     assert tr+C2-C1<=k or tl+C2-C1>=k
     ymax=max((1+u)*p[0]+C1+v for p in a)
     j0=math.ceil(ymax)
     if j0>=1:joint.append((k,j0,rc+C1+v,1+u,ra))
     # Partition by BOTH ceil(y) and ceil(y-I1), on fixed t half-cell.
     for j0 in range(1,2*K+2):
      lower=max([(C1,1),(j0-1,0),(C1+k-1,1)],key=lambda p:p[0]+p[1]*mid)
      upper=min([(C2,2),(j0,0),(C1+k,1)],key=lambda p:p[0]+p[1]*mid)
      length=tuple(x-y for x,y in zip(upper,lower))
      if length[0]+length[1]*mid>0:
       joint_terms.append((k,sl,length,(rc+upper[0],upper[1],ra)))
   cells.append((j,pl,pr,a,base,joint,base_terms,joint_terms))
 return cells

@lru_cache(maxsize=256)
def cuts(j):
 return sorted({F(a,b) for b in range(1,j) for a in range(b//2+1)}|{F(1,2)})

@lru_cache(maxsize=100000)
def gap_enclose(j,ul,uu):
 # On a Farey cell the labeled fractional parts have fixed circular order.
 # Bound each affine gap by its two endpoint values, then sort the bounds.
 if j==2:return (1-ul,uu),max(1-uu,F(1,2))
 if j==3:return (uu,uu,1-2*ul),max(ul,1-2*uu,F(1,3))
 pts=[ul]+[x for x in cuts(j) if ul<x<uu]+[uu]
 hi=[F(0)]*j;lo=F(1)
 for l,r in zip(pts,pts[1:]):
  mid=(l+r)/2
  ix=sorted(range(j),key=lambda i:(i*mid)%1)
  fs=[(i,-math.floor(i*mid)) for i in ix]
  fs.append((fs[0][0],fs[0][1]+1))
  gs=[(b[0]-a[0],b[1]-a[1]) for a,b in zip(fs,fs[1:])]
  up=sorted((max(a*l+b,a*r+b) for a,b in gs),reverse=True)
  low=max(F(1,j),max(min(a*l+b,a*r+b) for a,b in gs))
  hi=[max(a,b) for a,b in zip(hi,up)];lo=min(lo,low)
 return tuple(hi),lo

def lattice_box(rl,ru,ul,uu,el,eu,dmin=1):
 # Optional exact finite enumeration of a narrow positive-e box.  At e=0
 # there is no upper bound on q, so leave the continuous relaxation intact.
 if eu<0:return None
 if eu==0:return (rl,ru,ul,uu,el,eu) if el==0 else None
 qlo=math.ceil(1/eu)
 if el==0:return rl,ru,ul,uu,el,eu
 qhi=math.floor(1/el)
 if qlo>qhi:return None
 if qhi-qlo>128 or qhi>20000:return rl,ru,ul,uu,el,eu
 vals=[];budget=20000
 for q in range(qlo,qhi+1):
  ml=max(q+2,math.ceil(rl*q));mh=min(2*q+1,math.floor(ru*q))
  if mh-ml+1>budget:return rl,ru,ul,uu,el,eu
  budget-=max(0,mh-ml+1)
  for m in range(ml,mh+1):
   kl=max(1,math.ceil(ul*m));kh=min(m//2,math.floor(uu*m))
   if kh-kl+1>budget:return rl,ru,ul,uu,el,eu
   budget-=max(0,kh-kl+1)
   for k in range(kl,kh+1):
    if math.gcd(k,m)==1 and m-2*k>=dmin:vals.append((F(m,q),F(k,m),F(1,q)))
 if not vals:return None
 return min(x[0] for x in vals),max(x[0] for x in vals),min(x[1] for x in vals),max(x[1] for x in vals),min(x[2] for x in vals),max(x[2] for x in vals)

@lru_cache(maxsize=256)
def prefix_gaps(u,K):
 pts=[F(0)];out=[(),(F(1),)]
 for j in range(2,K+1):
  x=((j-1)*u)%1;i=bisect_left(pts,x)
  if i==len(pts) or pts[i]!=x:pts.insert(i,x)
  out.append(tuple(b-a for a,b in zip(pts,pts[1:]+[F(1)])))
 return tuple(out)

def prefix_moments(u,K,c,d,convex):
 # Common-denominator integer arithmetic for all four gap functionals.
 b=u.denominator; W=math.lcm(b,c.denominator,2*d.denominator)
 C=int(c*W); D=int(d*W); den=2*C*W; scale=W//b; num=u.numerator
 pts=[0,b];counts=Counter({b:1});heap=[-b]
 @lru_cache(maxsize=None)
 def moments(g):
  x=g*scale; l=max(0,x-D//2 if convex else x-D)
  if convex:v=l*l if l<=C else C*(2*l-C)
  else:v=l*(l+D) if l<=C else C*(2*l-C+D)
  t=max(0,x-C-D)
  return v,t*(t+D),2*C*t,max(0,x-D)*x
 sums=moments(b);out=[(F(0),(F(0),)*4),(F(1),tuple(F(x,den) for x in sums))]
 for j in range(2,K+1):
  x=((j-1)*num)%b;i=bisect_left(pts,x)
  if pts[i]!=x:
   old=pts[i]-pts[i-1];left=x-pts[i-1];right=pts[i]-x
   counts[old]-=1;counts[left]+=1;counts[right]+=1
   heappush(heap,-left);heappush(heap,-right);pts.insert(i,x)
   sums=tuple(a-b+c+d for a,b,c,d in zip(sums,moments(old),moments(left),moments(right)))
   while not counts[-heap[0]]:heappop(heap)
  out.append((F(-heap[0],b),tuple(F(x,den) for x in sums)))
 return out

@lru_cache(maxsize=256)
def geom(box,K,with_q=False):
 (rl,ru),(ul,uu),(el,eu)=box
 rl=max(rl,1+2*el);ru=min(ru,2+eu)
 if rl>ru or uu*ru<el:return None
 ul=max(ul,el/ru)
 if ul>uu:return None
 L=lattice_box(rl,ru,ul,uu,el,eu,3)
 if L is None:return None
 rl,ru,ul,uu,el,eu=L
 c=1/ru;d=el/ru
 def first(g):
  l=max(F(0),g-d)
  return l*(l+d)/(2*c) if l<=c else l-(c-d)/2
 def first_convex(g):
  l=max(F(0),g-d/2)
  return l*l/(2*c) if l<=c else l-c/2
 def tail(g):
  l=max(F(0),g-c-d)
  return l*(l+d)/(2*c)
 def size(g):return max(F(0),g-c-d)
 def allq(g):return max(F(0),g-d)*g/(2*c)
 funcs=(first if ul==uu else first_convex,tail,size,allq)
 b0=next((b for b in range(1,K) if math.floor(ul*b)+1<uu*b),None)
 G1=prefix_moments(ul,K,c,d,ul!=uu);G2=G1 if ul==uu else prefix_moments(uu,K,c,d,True)
 res=None if b0 is None else tuple(b0*f(F(1,b0)) for f in funcs)
 drift=[]
 for b in range(1,min(K,8)+1):
  a=round(b*(ul+uu)/2);delta=max(abs(b*ul-a),abs(b*uu-a))
  drift.append((b,delta))
 H=[F(0)];B=[F(0)];T=[F(0)];S=[F(0)];Q=[F(0)]
 for j in range(1,K+1):
  h1,v1=G1[j];h2,v2=G2[j]
  if ul==uu:vals=v1;low=h1
  else:
   vals=[max(x,y) for x,y in zip(v1,v2)]
   if b0 is not None and b0<j:vals=[max(x,y) for x,y in zip(vals,res)]
   low=max(F(1,j),(h1+h2)/2-(j-1)*(uu-ul))
   for b,delta in drift:
    if b<=j:low=max(low,(1-(j-b)*delta)/b)
   if j<=6:
    gs,l2=gap_enclose(j,ul,uu) if j>=2 else ((F(1),),F(1))
    vals=[min(x,sum(f(g) for g in gs)) for x,f in zip(vals,(first,tail,size,allq))]
    low=max(low,l2)
  # Intact internal gap in the one-chain and reflected two-chain windows.
  if j>=2 and uu<=F(1,4) and (j-1)*uu<=F(3,2):low=max(low,ul)
  dl,du=1-2*uu,1-2*ul; a=(j-1)//2
  if j>=3 and du<=F(1,8) and a*dl>=F(1,4) and a*du<=F(3,4):low=max(low,dl)
  H.append(rl*low);B.append(vals[0]);T.append(vals[1]);S.append(min(max(F(0),1-c-d),vals[2]));Q.append(vals[3])
  if j>1:
   for xs in (B,T,S,Q):xs[j]=min(xs[j],xs[j-1])
 for j in range(K-1,0,-1):H[j]=max(H[j],H[j+1])
 G=(rl,ru,ul,uu,el,eu,H,B,T,S)
 return G+(Q,) if with_q else G

def lower_forms(G,cell):
 rl,ru,ul,uu,el,eu,H,B,T,S=G
 j,pl,pr,a,base,joint,*_=cell
 forms=[]
 for k,c,t,p in base:
  n=min(1-eu,H[k]-2*eu)
  if n>=0:forms.append((F(c),t+n,p+n))
 for k,j0,c,t,p in joint:
  n=max((H[k]-1)/(j0+1)-2*eu,(H[k]-1-(j0-1)*ru*uu)/2-2*eu)
  if n>=0:forms.append((F(c),t+n,p+n))
 return prune(forms,a)

def upper(G,cell,f=None,a=None):
 rl,ru,ul,uu,el,eu,H,B,T,S=G
 j,pl,pr,poly,base,joint,bt,jt=cell
 P=[F(1,2),(1-el)/2,(1-el)/2,F(0)]
 def add(w,sl,l):
  P[0]+=w*sl[0]*l[0];P[1]+=w*sl[0]*l[1]
  P[2]+=w*sl[1]*l[0];P[3]+=w*sl[1]*l[1]
 for k,sl,l in bt:add(B[k],sl,l)
 for k,sl,l,end in jt:
  w=T[k]
  if f is not None:
   delta=tuple(x-y for x,y in zip(f,end))
   v=max(val(delta,p)/(p[0]+p[1]) for p in a)+2*eu
   w=min(w,S[k]*max(F(0),v)/2)
  add(w,sl,l)
 return tuple(P)

def simple_upper(G,cell):
 # Agent136's original all-orbit mean bound, for comparison / quick pruning.
 rl,ru,ul,uu,el,eu,*_=G
 X=rl*ul*(1-ul);Y=rl*min(ul*(1-2*ul),uu*(1-2*uu));hcoef=(1+ru-2*el)/2
 j=cell[0]
 return (F(1,2),hcoef,hcoef,-X) if j<2 else (F(1,2)+X,hcoef-X,hcoef-X+Y,-Y)

def check_simple(P,forms,R,a):
 for f in forms:
  if maximum(sub(P,f,R),a)<=0:return True
 return all(maximum(sub(P,f,R),b)<=0 for f,b in regions(forms,a))

def feedback_region(G,cell,f,b,R,depth=0,maxdepth=3):
 P=upper(G,cell,f,b)
 if maximum(sub(P,f,R),b)<=0:return True
 if depth>=maxdepth:return False
 lens=[max(p[i] for p in b)-min(p[i] for p in b) for i in range(2)]
 i=max(range(2),key=lambda i:lens[i])
 if lens[i]==0:return False
 mid=(max(p[i] for p in b)+min(p[i] for p in b))/2
 l=(mid,-1,0) if i==0 else (mid,0,-1)
 a1=clip(b,l);a2=clip(b,tuple(-v for v in l))
 return all(not p or feedback_region(G,cell,f,p,R,depth+1,maxdepth) for p in (a1,a2))

def check(G,cell,depth):
 forms=lower_forms(G,cell);R=F(2,3)-G[5]**2/6;a=cell[3]
 if cell[0]<4 and check_simple(simple_upper(G,cell),forms,R,a):return True
 if check_simple(upper(G,cell),forms,R,a):return True
 return all(feedback_region(G,cell,f,b,R,maxdepth=depth) for f,b in regions(forms,a))

def run(qmin,H,low=F(1),maxnodes=200000,phase_depth=3):
 assert qmin>=25
 cells=setup(H,low); print('cells',len(cells),'qmin',qmin,'H',H,'phase_depth',phase_depth,flush=True)
 root=((F(1),2+F(1,qmin)),(F(0),F(1,2)),(F(0),F(1,qmin)))
 stack=[(root,tuple(range(len(cells))),0)];n=leaves=0;deep=0;start=time.time()
 while stack:
  box,ids,dep=stack.pop();n+=1;deep=max(deep,dep)
  if n%1000==0:print('nodes',n,'leaves',leaves,'stack',len(stack),'depth',deep,'sec',round(time.time()-start,1),flush=True)
  if n>maxnodes:raise RuntimeError('node cap')
  G=geom(box,math.ceil(H)+1)
  failed=[] if G is None else [idx for idx in ids if not check(G,cells[idx],phase_depth)]
  if not failed:leaves+=1;continue
  # widths of geometry variables normalized by their impact
  i=max(range(3),key=lambda j:(box[j][1]-box[j][0])*[1,2,3][j]);lo,hi=box[i];mid=(lo+hi)/2
  if dep>50:
   print('UNRESOLVED',box,'cells',failed,flush=True);return False
  for interval in [(lo,mid),(mid,hi)]:
   b=list(box);b[i]=interval;stack.append((tuple(b),tuple(failed),dep+1))
 print('PASS nodes',n,'leaves',leaves,'maxdepth',deep,'sec',round(time.time()-start,2),flush=True);return True

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--qmin',type=int,default=25);p.add_argument('--H',default='2');p.add_argument('--low',default='1');p.add_argument('--maxnodes',type=int,default=200000);p.add_argument('--phase-depth',type=int,default=3);a=p.parse_args();assert run(a.qmin,F(a.H),F(a.low),a.maxnodes,a.phase_depth)
