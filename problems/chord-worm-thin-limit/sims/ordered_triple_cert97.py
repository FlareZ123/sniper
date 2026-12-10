#!/usr/bin/env python3
"""Exact ordered three-lower-witness certificate for an asymmetric roof.
Only integer/Fraction arithmetic. Weighted pair exclusions or a shared-centre
half-polynomial certificate at every retained simplex cell.
"""
from fractions import Fraction as F
from math import gcd,lcm
import argparse
import weighted_shift_cert97 as W
add,scale,mul=W.add,W.scale,W.mul
H=W.H; S=W.S; z=W.z
# reverse outer endpoints: T=(a,x,1), S=(0,y,d), a<=x<=y<=d.
a,xa,yx,dy,tail=z;x=add(a,xa);y=add(x,yx);d=add(y,dy);A=add(S,scale(a,-1));B=d;AB=mul(A,B)
V1=mul(xa,add(S,scale(x,-1)),A,B,B,S)
V2=mul(y,dy,A,A,B,S)
J2=scale(mul(xa,dy,A,B,S,S),2)

def build_rev(h0,h1,l1,l2):
 c,m=l1;e,n=l2
 D=lcm(h0.denominator,h1.denominator,c.denominator,m.denominator,e.denominator,n.denominator)
 T=mul(B,add(mul(add(S,scale(x,-1)),add(scale(S,int(c*D)),scale(a,int(m*D)))),mul(xa,scale(S,int(h0*D)))))
 U=mul(A,add(mul(dy,scale(S,int(h1*D))),mul(y,add(scale(S,int(e*D)),scale(d,int(n*D))))))
 return (add(mul(T,T),scale(V1,-D*D)),add(mul(U,U),scale(V2,-D*D)),add(scale(mul(T,U),2),scale(J2,D*D))),D

def rev_domain(ai,di,h):
 def dom(V,den):
  return not W.cap_impossible([den-w[0] for w in V],den,h) and not W.cap_impossible([den-w[4] for w in V],den,h) and W.meets([w[0] for w in V],den,ai) and W.meets([den-w[4] for w in V],den,di)
 return dom

def setup(h,cut,eps):
 hs=[H+(F(1,2)-H)*i/W.N for i in range(W.N+1)];left=[(x,1/(4*x)-x) for x in hs]
 base=left+W.reflect(left[:-1]);xs=[F(0)]+[(b[0]-a[0])/(a[1]-b[1]) for a,b in zip(left,left[1:])]+[F(1,2)]
 assert all(a<b for a,b in zip(xs,xs[1:])) and F(0)<cut<xs[1] and cut<F(1,3)
 area=2*sum(a*(d-c)+m*(d*d-c*c)/2 for (a,m),c,d in zip(left,xs,xs[1:]))
 slope=left[0][1]+(H-h)/cut
 assert F(0)<h<H and slope>0 and 4*h*(h+slope)>=(1-eps)**2 and 0<eps<min(h*h,F(1,16))
 L=base+[(h,slope)];R=W.reflect(L);LI=W.active_intervals(L);RI=W.active_intervals(R)
 assert LI[-1]==(F(0),cut) and RI[-1]==(1-cut,F(1)) and RI==[(1-b,1-a) for a,b in LI]
 saved=(H-h)*cut/2
 assert saved>F(2373,500000)
 if (h,cut,eps)==(F(21,100),F(23,100),F(3,100)):
  assert saved==F(33833,4000000) and area-saved<F(41,100) and saved-F(2373,500000)==F(14849,4000000)
 print('h,cut,eps',h,cut,eps,'area',float(area-saved),'saving',saved,flush=True)
 return L,R,LI,RI,area-saved

def integer(P):
 D=lcm(*(F(x).denominator for x in P.values()));return {k:int(v*D) for k,v in P.items()}

class DisjunctionEngine(W.Engine):
 def split4(self,polys,i,j):
  n=len(self.keys);out=[[0]*n for _ in polys]
  for v,terms in enumerate(self.sub[i,j]):
   cs=[P[v] for P in polys]
   if not any(cs):continue
   for k,t in terms:
    for B,c in zip(out,cs):B[k]+=c*t
  g=gcd(*(c for A in out for c in A))
  if g>1:out=[[x//g for x in A] for A in out]
  return tuple(out)
 def cert4(self,polys,domain,tag,maxnodes=3000000):
  V=tuple(tuple(int(i==j) for j in range(5)) for i in range(5));P=self.dense(polys)
  stack=[(P,V,0)];nodes=pair=half=skip=maxd=0
  while stack:
   P,V,dep=stack.pop();nodes+=1
   if not domain(V,2**dep):skip+=1;continue
   if min(P[3])>=0:half+=1;maxd=max(maxd,dep);continue
   w=self.prove(P[:3])
   if w is not None:pair+=1;maxd=max(maxd,dep);continue
   assert nodes<maxnodes and dep<80,(tag,nodes,dep,V)
   i,j=max(W.EDGES,key=lambda ij:sum((a-b)**2 for a,b in zip(V[ij[0]],V[ij[1]])))
   V2=tuple(tuple(2*a for a in v) for v in V);mid=tuple(a+b for a,b in zip(V[i],V[j]));A,B=list(V2),list(V2);A[j]=B[i]=mid
   for ii,jj,Vn in ((j,i,tuple(B)),(i,j,tuple(A))):
    if not domain(Vn,2**(dep+1)):nodes+=1;skip+=1
    else:stack.append((self.split4(P,ii,jj),Vn,dep+1))
  assert nodes==2*(pair+half+skip)-1
  return pair,half,skip,maxd

def get_polys(kind,U,V,l1,l2):
 U0=min(a for a,b in U);U1=min(a+b for a,b in U);V0=min(a for a,b in V);V1=min(a+b for a,b in V);a,b=l1;c,d=l2
 if kind=='cross':
  P=W.build_cross(U0,V1,l1,l2);D=lcm(U0.denominator,V1.denominator,(a-U0).denominator,b.denominator,(c-V1).denominator,d.denominator);A=W.p;B=add(S,scale(W.r,-1));den=mul(W.AB,W.AB)
 elif kind=='full':
  P=W.build_full(U0,U1,l1,l2);D=lcm(U0.denominator,(U1-U0).denominator,a.denominator,b.denominator,c.denominator,d.denominator);A=W.x;B=W.y;den=mul(W.E,W.E)
 else:
  P,D=build_rev(U1,V0,l1,l2);A=x;B=y;den=mul(AB,AB)
 return P,D,A,B,den

def half_polys(kind,U,V,l1,l2,reflection,h,t,q1,q3,bias):
 P,D,A,B,den=get_polys(kind,U,V,l1,l2);delta=H-h
 outer=add(S,scale(B,-1)) if reflection else A
 centre=add(S,scale(A,-1)) if reflection else B
 K=add(scale(mul(S,S),h*h),scale(mul(outer,S),2*h*delta),scale(mul(outer,outer),delta*delta-1))
 Q=add(centre,scale(S,-F(1,2)))
 # degree 3 in apex variables: Q(y) = q1*(y-1/2)+q3*(y-1/2)^3
 qpoly=add(scale(mul(Q,S,S),q1),scale(mul(Q,Q,Q),q3),scale(mul(S,S,S),-bias))
 G=add(scale(P[0],F(1,2) if reflection else t*t),scale(P[1],t*t if reflection else F(1,2)),scale(P[2],t),scale(mul(K,den),t*t*D*D))
 G=integer(add(mul(G,S),scale(mul(qpoly,den),D*D)))
 return tuple(mul(Pi,S) for Pi in P)+(G,)

def run(h=F(21,100),cut=F(23,100),eps=F(3,100),t=F(9,10),q1=F(3,10),q3=F(4),bias=F(1,200),which='all'):
 L,R,LI,RI,area=setup(h,cut,eps);e7,e5=DisjunctionEngine(7),DisjunctionEngine(5);e6,e4=W.Engine(6),W.Engine(4)
 # Good pair: earlier R, later L. Other ordered pairs are either
 # excluded outright or pass the shared-centre half inequality.
 for kind in ['cross','full','rev']:
  cases=[('good',R,RI,L,LI,False,F(0)),('LL',L,LI,L,LI,False,bias),('LR',L,LI,R,RI,False,-bias)]
  if kind=='full':cases += [('RRref',R,RI,R,RI,True,bias),('LRref',L,LI,R,RI,True,-bias)]
  for name,U,UI,V,VI,reflection,offset in cases:
   tag=kind+'-'+name
   if which not in ('all',kind,name,tag):continue
   if name=='good' and kind=='rev' and H+h>=F(1,2):print('PASS good reverse analytically',flush=True);continue
   totals=[0]*4;polys=0
   if kind=='cross':I=W.reflect(U);II=[(1-b,1-a) for a,b in UI];J=V;JI=VI;domain=lambda i,j:W.cross_domain(i,j,F(0),h);allowed=lambda i,j:i[0]+j[0]<=1
   elif kind=='full':I=J=V;II=JI=VI;domain=lambda i,j:W.full_domain(i,j,None,F(0),h);allowed=lambda i,j:i[0]<=j[1]
   else:I=U;II=UI;J=V;JI=VI;domain=lambda i,j:rev_domain(i,j,h);allowed=lambda i,j:i[0]<=j[1]
   for i,(l1,ai) in enumerate(zip(I,II)):
    if ai[0]>ai[1]:continue
    if name=='good' and kind=='cross' and i!=len(I)-1:continue # symmetry in u,v, pinned A98 base certificate
    for j,(l2,bi) in enumerate(zip(J,JI)):
     if bi[0]>bi[1] or not allowed(ai,bi):continue
     bd=domain(ai,bi)
     if name=='good':
      P,*_=get_polys(kind,U,V,l1,l2);eng=e4 if kind=='full' else e6;cert,skip,dep,weighted=eng.cert(P,bd,(tag,i,j));stats=(cert,0,skip,dep)
     else:
      P=half_polys(kind,U,V,l1,l2,reflection,h,t,q1,q3,offset);eng=e5 if kind=='full' else e7;stats=eng.cert4(P,bd,(tag,i,j))
     polys+=1;totals=[a+b if k!=3 else max(a,b) for k,(a,b) in enumerate(zip(totals,stats))]
     if sum(stats[:3])>4000 or stats[3]>45:print(tag,i,j,stats,flush=True)
   print('PASS',tag,polys,totals,flush=True)
 return area

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--h',type=F,default=F(21,100));p.add_argument('--cut',type=F,default=F(23,100));p.add_argument('--eps',type=F,default=F(3,100));p.add_argument('--t',type=F,default=F(9,10));p.add_argument('--q1',type=F,default=F(3,10));p.add_argument('--q3',type=F,default=F(4));p.add_argument('--bias',type=F,default=F(1,200));p.add_argument('--case',default='all');v=p.parse_args();run(v.h,v.cut,v.eps,v.t,v.q1,v.q3,v.bias,v.case)
