"""Pair-shadow pivot lift and isolate spectral split."""
from global_lp import *
from profiles import PS, size, tops, w, compat
from mixed import mixed, lower_hull, clique
import sys
@lru_cache(None)
def info(p):return tuple(size(p,t) for t in range(4)),tuple(t.bit_count() for t in tops(p))

def profiles(L,D,tag,mult,Jdiff,NP=None,X=None):
 # D indexed (degree, support). Counts normalized by F.
 Z={};by=defaultdict(list);s2={}
 for (d,z),di in D.items():
  if d:
   qi=L.var((tag,'s2',d,z),hi=min(3*d,C(z,2)));s2[d,z]=qi
   L.add([(qi,1),(di,-min(3*d,C(z,2)))]);L.add([(qi,-1),(di,shadow(d,z,3,2))])
  for p in PS:
   s,tt=info(p);q=s[1]
   if d==0:
    if p:continue
   elif not p or q>z or z-q>5 or q<max(0,z-5) or any(t+z-q<3 for t in tt) or len(tt)>d or sum(s[t]*C(z-q,3-t) for t in range(4))<d:continue
   hi=C(z,q)*C(9-z,4-q)
   if not hi:continue
   i=L.var((tag,'shadow',d,z,p),hi=hi);Z[d,z,p]=i;by[p].append(i)
  for q in range(5):
   rr=[(i,1) for (a,b,p),i in Z.items() if a==d and b==z and size(p,1)==q];cap=C(z,q)*C(9-z,4-q)
   if rr or cap:L.add(rr+[(di,-cap)],0,True)
   if d and q>=2:
    rr=[(i,size(p,2))for(a,b,p),i in Z.items()if a==d and b==z and size(p,1)==q];c=C(z-2,q-2)*C(9-z,4-q)
    if rr or c:L.add(rr+[(s2[d,z],-c)],0,True)
   if d and q>=3:
    rr=[(i,size(p,3))for(a,b,p),i in Z.items()if a==d and b==z and size(p,1)==q];c=C(z-3,q-3)*C(9-z,4-q)
    if rr or c:L.add(rr+[(di,-c*d)],0,True)
 P={};slack=[]
 for p in PS:
  for q in PS:
   if q<p or not compat(p,q):continue
   i=L.var((tag,'pair',p,q),hi=126*mult);P[p,q]=i;fac=1 if p==q else 2
   slack.append((i,fac*(3-w(p)-w(q))))
 for p in PS:L.add([(i,1)for(a,b),i in P.items()if p in (a,b)]+[(i,-mult)for i in by[p]])
 L.add([(i,1 if p==q else 2)for(p,q),i in P.items()]+Jdiff,0,True)
 if NP is not None:L.add([(NP,1)]+[(i,c/756)for i,c in slack],Q(N,F))
 if X is not None:L.add([(i,1)for i in s2.values()]+[(i,-b)for(a,b,u,hh),i in X.items()if a*b],0,True)
 return dict(Z=Z,P=P,slack=slack,s2=s2)

def global_lift(L,S):
 R=profiles(L,S['D'],'global',6,[(S['J'][1],-1),(S['K'][1],1)],S['NP'],S['X'])
 L.add([(i,size(p,3)*(size(p,3)-1))for(d,z,p),i in R['Z'].items()]+[(S['V'][5],-1)],0,True)
 split(L,S['J'],S['K'],S['I'],R,15,6,1,'global')
 return R

def split(L,J,K,I,R,n,k,delta,tag):
 # I isolate density, J includes no diagonal unless J[k] exists.
 wj=[C(k,j)*C(n-k,k-j)for j in range(k+1)];A=[];B=[]
 for j in range(k):
  ai=L.var((tag,'iso-pair',j),hi=wj[j]);bi=L.var((tag,'iso-cross',j),hi=wj[j]);A.append(ai);B.append(bi)
  L.add([(ai,1),(bi,1),(I,-wj[j])]);L.add([(ai,1),(bi,2),(J[j],-1),(K[j],1)])
 P=R['P'];L.add([(P[0,0],1),(A[delta],-1)],0,True);L.add([(i,1)for(p,q),i in P.items()if p==0 and q>0]+[(B[delta],-1)],0,True)
 for H in Hrows(n,k)[1:]:
  L.add([(A[j],-H[j])for j in range(k)]+[(I,-1)])
  for u in range(-12,13):
   t=Q(u,4)
   terms=[(J[j],-H[j])for j in range(k)]+[(A[j],-(t*t+2*t)*H[j])for j in range(k)]+[(B[j],-2*t*H[j])for j in range(k)]+[(I,-t*t-2*t)]
   if k in J:terms.append((J[k],-1));rhs=0
   else:rhs=1
   L.add(terms,rhs)
 if tag=='global':
  for q in range(0,F+1,20):L.add([(i,-1)for i in A]+[(I,2*q-1)],Q(q*q,F))
 return A,B

def extra_shadow(L,H,lo,hi):
 T=H['T'];DT=H['DT'];DS=H['DS'];I=DS[0,0];F=2003
 for (x,y),(xx,yy) in zip((pts:=lower_hull([(t,Q(shadow(t,14,8,5)))for t in range(lo,hi+1)])),pts[1:]):
  slope=(yy-y)/(xx-x);L.add([(I,1),(T,slope)],Q(2002,F)-(y-slope*x)/F)
 if lo==hi:L.add([(I,1)],Q(2002-shadow(lo,14,8,5),F))
 L.add([(I,1)],Q(clique(14,9,6,3003-lo),F))
 for q in range(36):
  mx=max(r for r in range(hi+1)if shadow(r,14,8,5)<=hi-1+q*r)
  L.add([(i,1)for (x,y,z),i in DT.items()if x<=q],Q(mx,F))
