#!/usr/bin/env python3
"""Mixed-slice cut transport: an exact necessary LP for KG(15,6) bad families."""
from pathlib import Path
from fractions import Fraction as Q
from collections import defaultdict
import runpy,sys
root=Path(__file__).parent
base=runpy.run_path(str(root/'inverse-shadow-agent4.py'))
packing=runpy.run_path(str(root/'rank-six-shifted-packing-agent32.py'))
graph=runpy.run_path(str(root/'rank-six-transport-agent32.py'))
C,make,fastphase=(base[s]for s in ('C','make','fastphase'))
shadow,tail_caps,top_incidence=(packing[s]for s in ('shadow','tail_caps','top_incidence'))
hist=graph['degree_histograms']

def add_mixed_cuts(lp,lo):
 n,k,v,h=15,6,14,3;a0=k-1;alpha=C(v,a0);d=C(n-k,k);b0=C(v-k,a0)
 sz=3*k+1;na=k+1;A=sz;B=sz+na;Y=sz+na+k;Z=Y-1;q=2*sz+1
 assert b0==56 and d==84 and alpha==2002
 end=len(lp.c);U=end-2*36-5;V=U+1
 DT={a:U+5+a for a in range(36)};DS={a:U+5+36+a for a in range(36)}
 assert lp.bounds[DT[0]][1]==1 and lp.bounds[DS[0]][1]==Q(alpha+1,lo)-1
 # Use both proven global envelopes. DS[0] is the retained-star isolate count/t.
 F=alpha+1;N=C(n,k)
 for lam,delta in [(Q(9,50),Q(31,50)),(Q(1,5),Q(1,2))]:
  rho=Q(N,F)-2+delta
  row=[(A,lam/2),(Y,lam),(DS[0],delta),(Z,-rho)]
  lp.add(row,rho)
  # Disjoint pivot blocking events of retained-star isolates.
  c=Q(N*h,n*C(n-1,k-1)*C(n-k,k-1));x=Q(196,alpha);y=70
  for I in range(720,2001,40):
   lp.add(row+[(DS[0],c*(2*x*I-y)),(q,-c*x*I*I)],rho)
 # Ordered wedges split by intersection size.
 Uj={j:lp.var(hi=lp.bounds[U][1])for j in range(a0)if C(v-2*a0+j,k)}
 Vj={j:lp.var(hi=lp.bounds[V][1])for j in range(k)if C(v-2*k+j,a0)}
 lp.add([(i,1)for i in Uj.values()]+[(U,-1)],0,True)
 lp.add([(i,1)for i in Vj.values()]+[(V,-1)],0,True)
 for j,i in Uj.items():lp.add([(i,1),(B+j,-C(v-2*a0+j,k))])
 for j,i in Vj.items():lp.add([(i,1),(A+j,-C(v-2*k+j,a0))])
 # Mixed four-cycles, both orientations internal to one component.
 W={}
 for i,ui in Uj.items():
  for j,vj in Vj.items():
   if 2*a0-i+2*k-j>v:continue
   W[i,j]=lp.var(hi=min(lp.bounds[ui][1]*C(v-2*a0+i,k),lp.bounds[vj][1]*C(v-2*k+j,a0)))
 for i,ui in Uj.items():
  cap=C(v-2*a0+i,k);ws=[(z,1)for(ii,j),z in W.items()if ii==i]
  lp.add(ws+[(ui,-(cap-1))])
  for w in range(1,cap):lp.add([(z,-c)for z,c in ws]+[(ui,2*w),(B+i,-w*(w+1))])
 for j,vj in Vj.items():
  cap=C(v-2*k+j,a0);ws=[(z,1)for(i,jj),z in W.items()if jj==j]
  lp.add(ws+[(vj,-(cap-1))])
  for w in range(1,cap):lp.add([(z,-c)for z,c in ws]+[(vj,2*w),(A+j,-w*(w+1))])
 for (i,j),z in W.items():
  lp.add([(z,1),(Uj[i],-C(k,j)*C(v-2*a0+i-k,k-j))])
  lp.add([(z,1),(Vj[j],-C(a0,i)*C(v-2*k+j-a0,a0-i))])
 # Both good mixed cut layers, with the graphical degree distribution
 # of the complementary pair family on the larger side.
 X={};T=defaultdict(list)
 for l in [k,k+1]:
  aa=C(l,a0);bb=C(v-l,k);big_right=(l==k);gmax=v-l if big_right else l
  for a in range(1,aa+1):
   for b in range(1,bb+1):
    if a+b>43:continue
    e=b if big_right else a
    for u in range(2,min(gmax,2*e)+1):
     if C(u,2)<e:continue
     for H in hist(e,u):
      p=sum(d*(d-1)*c for d,c in enumerate(H,1))
      i=lp.var(hi=Q(C(v,l),lo));X[l,a,b,u,H]=i
      for d0,c in enumerate(H,1):
       if c:T[(a,d0)if big_right else(d0,b)].append((i,c if big_right else -c))
 for row in T.values():lp.add(row,0,True)
 def t(l,f):return [(i,f(a,b,u,H))for (ll,a,b,u,H),i in X.items()if ll==l]
 def p(H):return sum(d*(d-1)*c for d,c in enumerate(H,1))
 for l in [k,k+1]:
  aa=C(l,a0);bb=C(v-l,k)
  lp.add(t(l,lambda a,b,u,H:1)+[(q,-C(v,l))])
  lp.add(t(l,lambda a,b,u,H:a)+[(Z,-C(v-a0,l-a0))])
  lp.add(t(l,lambda a,b,u,H:b),C(v-k,v-l-k))
  lp.add(t(l,lambda a,b,u,H:a*(a-1))+[(B+j,-C(v-2*a0+j,l-2*a0+j))for j in range(a0)])
  lp.add(t(l,lambda a,b,u,H:b*(b-1))+[(A+j,-C(v-2*k+j,v-l-2*k+j))for j in range(k)])
  lp.add(t(l,lambda a,b,u,H:a*b)+[(Y,-C(h,l-a0))],0,True)
  lp.add(t(l,lambda a,b,u,H:a*(a-1)*b)+[(i,-C(v-2*a0+j-k,l-2*a0+j))for j,i in Uj.items()],0,True)
  lp.add(t(l,lambda a,b,u,H:a*b*(b-1))+[(i,-C(v-a0-2*k+j,l-a0))for j,i in Vj.items()],0,True)
  lp.add(t(l,lambda a,b,u,H:a*(a-1)*b*(b-1))+[(z,-C(v-2*a0+i-2*k+j,l-2*a0+i))for(i,j),z in W.items()],0,True)
  # At each marked vertex the opposite-side occupancy is a degree in
  # its complementary triple family. Both degree histograms are exact.
  for side,D,v0,lev in [(0,DT,v-k,v-k-l),(1,DS,v-a0,l-a0)]:
   def ab(a,b):return (b,a)if side==0 else(a,b)
   Bmax=C(v0-lev,3-lev);K=C(3,lev)
   lp.add(t(l,lambda a,b,u,H:-ab(a,b)[0])+[(i,shadow(x,v0,3,lev))for x,i in D.items()])
   for w in range(1,Bmax):
    ub=[];ct=[];ma=[];lc=[]
    for x,i in D.items():
     z=min(x,Bmax);s=shadow(x,v0,3,lev);cap,nc=tail_caps(v0,3,lev,x,w)
     ub.append((i,-cap));ct.append((i,-nc))
     ma.append((i,-min(x*K,max(top_incidence(v0,3,lev,x,j)for j in range(nc+1)))if z>w else 0))
     lc.append((i,s if z<=w else 0))
    lp.add(t(l,lambda a,b,u,H:ab(a,b)[0]*max(0,ab(a,b)[1]-w))+ub)
    lp.add(t(l,lambda a,b,u,H:ab(a,b)[0]*int(ab(a,b)[1]>w))+ct)
    lp.add(t(l,lambda a,b,u,H:a*b*int(ab(a,b)[1]>w))+ma)
    lp.add(t(l,lambda a,b,u,H:-ab(a,b)[0]*int(ab(a,b)[1]<=w))+lc)
 lp.add(t(k,lambda a,b,u,H:a*p(H))+[(Vj[k-1],-2)],0,True)
 lp.add(t(k+1,lambda a,b,u,H:b*p(H))+[(Uj[a0-1],-2)],0,True)
 lp.add(t(k,lambda a,b,u,H:a*(a-1)*p(H))+[(W[a0-1,k-1],-1)],0,True)
 lp.add(t(k+1,lambda a,b,u,H:b*(b-1)*p(H))+[(W[a0-1,k-1],-1)],0,True)
 # Condition on the center of the star appearing first. Earliest good
 # prefixes and the two baseline events are disjoint.
 cost=t(k,lambda a,b,u,H:Q(alpha*d,C(v,k))*(1-Q(a,k))*(1-Q(b,C(v-k,k))))
 cost+=t(k+1,lambda a,b,u,H:Q(alpha*d,C(v,k+1))*(1-Q(u,k+1))*(1-Q(b,k+1)))
 lp.add(cost+[(Y,-1),(q,d)],d-b0)
 return lp

def check(lo,hi):
 lp=make(15,6,lo,hi);add_mixed_cuts(lp,lo)
 print('MODEL',lo,hi,len(lp.c),len(lp.eq),len(lp.le),flush=True)
 du,val,num=fastphase(lp)
 if val is not None and val>0:
  assert lp.lower(du)==val;print('PASS',lo,hi,float(val),flush=True)
  return True
 print('UNRESOLVED',lo,hi,num,flush=True)
 return False

if __name__=='__main__':
 lo,hi=map(int,sys.argv[1:]);assert check(lo,hi),'relaxation remained feasible; not a counterexample'
