#!/usr/bin/env python3
"""Exact interval certificate, unbounded q, 1<=h<=H. No floating point decisions."""
from fractions import Fraction as F
import argparse,time

# points (t,phi); forms (const,t,phi); poly adds mixed coefficient
slabs=[(F(0),F(0),[(0,1,0,0)]),(F(0),F(1,2),[(1,0,1,1),(2,0,0,1),(0,1,0,0)]),
       (F(1,2),F(1,2),[(1,0,1,1),(0,1,0,1)]),
       (F(1,2),F(1),[(2,-1,1,2),(1,0,1,1),(0,1,0,1)])]

def dedup(a):
 b=[]
 for x in a:
  if not b or x!=b[-1]: b.append(x)
 if len(b)>1 and b[0]==b[-1]: b.pop_back()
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
def check(P,forms,R,a):
 # Try individual forms first.
 forms=list(set(forms));vs=[tuple(val(f,x) for x in a) for f in forms]
 keep=[]
 for i,f in enumerate(forms):
  if not any(i!=j and all(x<=y for x,y in zip(vs[i],vs[j])) and (vs[i]!=vs[j] or j<i) for j in range(len(forms))):keep.append(f)
 for f in keep:
  if maximum(sub(P,f,R),a)<=0:return True
 for f in keep:
  b=a
  for g in keep:
   b=clip(b,tuple(x-y for x,y in zip(f,g)))
   if not b:break
  if b and maximum(sub(P,f,R),b)>0:return False
 return True

def setup(H):
 assert 1<=H<=2
 cells=[]
 for j in range(4):
  tl,tr=F(j,2),F(j+1,2)
  for pl,pr,segs in slabs:
   a=dedup([(tl,pl),(tr,pl),(tr,pr),(tl,pr)])
   a=clip(clip(a,(-1,1,1)),(H,-1,-1))
   if not a:continue
   base=[];joint=[]
   for ra,rc,C1,C2 in segs:
    for k in (1,2,3):
     # min(k,t+C1) affine in each half-cell
     u,v=(1,C1) if tr+C1<=k else (0,k)
     assert tr+C1<=k or tl+C1>=k
     base.append((k,rc+v,u,ra))
    for k in (1,2):
     # Y=min(k,t+C2-C1), beta2>=0 on valid slab.
     u,v=(1,C2-C1) if tr+C2-C1<=k else (0,k)
     assert tr+C2-C1<=k or tl+C2-C1>=k
     # upper integer threshold, safe on whole polygon
     ymax=max((1+u)*p[0]+C1+v for p in a)
     j0=(ymax.numerator+ymax.denominator-1)//ymax.denominator
     if j0<1:continue
     joint.append((k,j0,rc+C1+v,1+u,ra))
   cells.append((j,pl,pr,a,base,joint))
 return cells

def bounds(box,cell):
 (rl,ru),(ul,uu),(el,eu)=box
 # tighten rho domain, normalized step k/m, and e<=1/qmin
 rl=max(rl,1+2*el);ru=min(ru,2+eu)
 if rl>ru or uu*ru<el:return None
 ul=max(ul,el/ru)
 if ul>uu:return None
 X=rl*ul*(1-ul)
 Y=rl*min(ul*(1-2*ul),uu*(1-2*uu))
 hcoef=(1+ru-2*el)/2
 j,pl,pr,a,base,joint=cell
 P=(F(1,2),hcoef,hcoef,-X) if j<2 else (F(1,2)+X,hcoef-X,hcoef-X+Y,-Y)
 # lower H_j/q, j=1,2,3. largest of 2 branches; conservative min max.
 H=[F(0),rl,rl*(1-uu),rl*max(ul,1-2*uu,F(1,3))]
 forms=[]
 for k,c,t,p in base:
  n=min(1-eu,H[k]-2*eu)
  assert n>=0
  forms.append((F(c),t+n,p+n))
 for k,j0,c,t,p in joint:
  # both lower bounds valid if >=0; integer n satisfies n<=q-1.
  n=max((H[k]-1)/(j0+1)-2*eu,(H[k]-1-(j0-1)*ru*uu)/2-2*eu)
  if n>=0:forms.append((F(c),t+n,p+n))
 R=F(2,3)-eu*eu/6
 return P,forms,R,a

def run(qmin,H,maxnodes=200000):
 assert qmin>=25
 cells=setup(H); print('cells',len(cells),'qmin',qmin,'H',H,flush=True)
 root=((F(1),2+F(1,qmin)),(F(0),F(1,2)),(F(0),F(1,qmin)))
 stack=[(root,tuple(range(len(cells))),0)];n=leaves=0;deep=0;start=time.time()
 while stack:
  box,ids,dep=stack.pop();n+=1;deep=max(deep,dep)
  if n%1000==0:print('nodes',n,'leaves',leaves,'stack',len(stack),'depth',deep,'sec',round(time.time()-start,1),flush=True)
  if n>maxnodes:raise RuntimeError('node cap')
  failed=[]
  for idx in ids:
   b=bounds(box,cells[idx])
   if b is not None and not check(*b):failed.append(idx)
  if not failed:leaves+=1;continue
  # width weights reflect coefficient sensitivities; split largest normalized width
  i=max(range(3),key=lambda j:(box[j][1]-box[j][0])*[1,2,3][j]);lo,hi=box[i];mid=(lo+hi)/2
  if dep>50:
   print('UNRESOLVED',box,'cells',failed,flush=True);return False
  for interval in [(lo,mid),(mid,hi)]:
   b=list(box);b[i]=interval;stack.append((tuple(b),tuple(failed),dep+1))
 print('PASS nodes',n,'leaves',leaves,'maxdepth',deep,'sec',round(time.time()-start,2),flush=True);return True

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--qmin',type=int,default=25);p.add_argument('--H',default='13/10');p.add_argument('--maxnodes',type=int,default=200000);a=p.parse_args();assert run(a.qmin,F(a.H),a.maxnodes)
