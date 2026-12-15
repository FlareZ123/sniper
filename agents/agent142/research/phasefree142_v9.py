#!/usr/bin/env python3
"""Phase-free exact rational certificate for inactive finite orbit ratio."""
from fractions import Fraction as F
import math,time,argparse
from feedback142_v9 import geom

def val(f,h):return f[0]+f[1]*h

def forms(G,l,r,K):
 rl,ru,ul,uu,el,eu,H,B,T,S=G
 f=[(F(1),1-eu)]
 for j in range(1,K+1):
  n=min(1-eu,H[j]-2*eu)
  if n<0:continue
  # min of three affine functions; the interval is in an integer h-cell.
  a,b=min([(F(1),F(1)),(F(j+1),F(0)),(F(j+1,2),F(1,2))],key=lambda x:val(x,(l+r)/2))
  f.append((a,b+n))
 for j in range(1,K+1):
  j0=math.ceil(min(2*r+1,r+1+j))
  n=max((H[j]-1)/(j0+1)-2*eu,(H[j]-1-(j0-1)*ru*uu)/2-2*eu)
  if n<0:continue
  a,b=min([(F(1),F(2)),(F(j),F(1))],key=lambda x:val(x,(l+r)/2))
  f.append((a,b+n))
 return list(set(f))

def regions(fs,l,r):
 # Exact upper envelope of affine lines, sorted by slope.
 by={}
 for a,b in fs:by[b]=max(a,by.get(b,a))
 hull=[]
 for b,a in sorted(by.items()):
  while hull:
   aa,bb,start=hull[-1];x=(aa-a)/(b-bb)
   if start is None or x>start:break
   hull.pop()
  hull.append((a,b,x if hull else None))
 for i,(a,b,start) in enumerate(hull):
  lo=max(l,start) if start is not None else l
  hi=min(r,hull[i+1][2]) if i+1<len(hull) else r
  if lo<=hi:yield (a,b),lo,hi

def joint_segments(T,S,f,l,r,j):
 """Upper piecewise linear integrand over Y in [j-1,j]."""
 if not T or not S:return [(F(j-1),F(j),F(0),F(0))]
 a,b=f
 pts=sorted({F(j-1),F(j)}|({a} if j-1<a<j else set()))
 out=[]
 for x,y in zip(pts,pts[1:]):
  H=l if (x+y)/2<=a else r
  p=S/2*(b-1+a/H);q=-S/(2*H)
  cs=sorted({x,y}|{z for z in [(T-p)/q,-p/q] if x<z<y})
  for v,w in zip(cs,cs[1:]):
   z=p+q*(v+w)/2
   out.append((v,w,T if z>=T else F(0) if z<=0 else p,F(0) if z>=T or z<=0 else q))
 return out

def seg_int(p,q,l,r):return p*(r-l)+q*(r*r-l*l)/2

def test_region(G,f,l,r,k):
 rl,ru,ul,uu,el,eu,H,B,T,S=G
 R=F(2,3)-eu*eu/6
 # Base mean plus joint marginal and D lower form, all affine in h within cell k<=h<=k+1.
 a=F(1,2)+sum(B[1:k+1])-k*B[k+1]-R*f[0]
 b=(1-el)/2+B[k+1]-R*f[1]
 # quick no-feedback upper
 aj=a+sum(T[1:k+1])-k*T[k+1];bj=b+T[k+1]
 if max(aj+bj*l,aj+bj*r)<=0:return True
 # Full intervals j=1,...,k. Joint feedback envelope f/h-1+2e-Y/h.
 fe=(f[0],f[1]+2*eu)
 for j in range(1,k+1):
  if not T[j] or not S[j]:continue
  a+=sum(seg_int(p,q,x,y) for x,y,p,q in joint_segments(T[j],S[j],fe,l,r,j))
 # Partial last interval j=k+1. Evaluate upper piecewise quadratics exactly.
 for x,y,p,q in joint_segments(T[k+1],S[k+1],fe,l,r,k+1):
  lo=max(l,x);hi=min(r,y)
  if lo<=hi:
   c=a-p*x-q*x*x/2;d=b+p;E=q/2
   vs=[c+d*z+E*z*z for z in (lo,hi)]
   if E<0 and lo<-d/(2*E)<hi:vs.append(c-d*d/(4*E))
   if max(vs)>0:return False
  a+=seg_int(p,q,x,y)
 return True

def check(G,l,r,k,K,depth=0,maxdepth=2):
 fs=forms(G,l,r,K)
 for f,lo,hi in regions(fs,l,r):
  if test_region(G,f,lo,hi,k):continue
  if depth>=maxdepth or lo==hi:return False
  mid=(lo+hi)/2
  if not (check(G,lo,mid,k,K,depth+1,maxdepth) and check(G,mid,hi,k,K,depth+1,maxdepth)):return False
 return True

def run(qmin,H,low,depth,maxnodes):
 assert qmin>=25 and low>=1
 cells=[(max(low,F(i,2)),min(H,F(i+1,2)),i//2) for i in range(math.floor(2*low),math.ceil(2*H))]
 print('phase-free cells',len(cells),'qmin',qmin,'cost',low,H,flush=True)
 K=math.ceil(H)+1
 root=((F(1),2+F(1,qmin)),(F(0),F(1,2)),(F(0),F(1,qmin)))
 stack=[(root,tuple(range(len(cells))),0)];n=leaves=0;deep=0;start=time.time()
 while stack:
  box,ids,dep=stack.pop();n+=1;deep=max(deep,dep)
  if n%1000==0:print('nodes',n,'leaves',leaves,'stack',len(stack),'depth',deep,'sec',round(time.time()-start,1),flush=True)
  if n>maxnodes:raise RuntimeError('node cap')
  G=geom(box,K)
  failed=[] if G is None else [i for i in ids if not check(G,*cells[i],K,maxdepth=depth)]
  if not failed:leaves+=1;continue
  i=max(range(3),key=lambda j:(box[j][1]-box[j][0])*[1,2,3][j]);lo,hi=box[i];mid=(lo+hi)/2
  if dep>50:
   print('UNRESOLVED',box,'cells',[cells[i] for i in failed],flush=True);return False
  for interval in [(lo,mid),(mid,hi)]:
   b=list(box);b[i]=interval;stack.append((tuple(b),tuple(failed),dep+1))
 print('PASS phase-free nodes',n,'leaves',leaves,'maxdepth',deep,'sec',round(time.time()-start,2),flush=True);return True

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--qmin',type=int,default=25);p.add_argument('--H',default='8');p.add_argument('--low',default='4');p.add_argument('--maxnodes',type=int,default=200000);p.add_argument('--depth',type=int,default=2);a=p.parse_args();assert run(a.qmin,F(a.H),F(a.low),a.depth,a.maxnodes)
