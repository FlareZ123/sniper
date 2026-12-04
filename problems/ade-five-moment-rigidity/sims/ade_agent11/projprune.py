import json,glob,numpy as np,math
from projdist import *
T=[]
for f,M,q,inc in P:
 a=np.load(f'proj-{f}-{M}-{q}-{inc}.npy',mmap_mode='r');T.append((f,M,q,a))
R=[c[2] for c in cols];F=[c[1] for c in cols]
def lower(k,H):
 sa=sum(ar[i][0]*v for i,v in H)%LA;ta=sum(ar[i][1]*v for i,v in H)%42;sd=sum(dr[i][0]*v for i,v in H)%LD;td=sum(dr[i][1]*v for i,v in H)%32
 aa=0;dd=0
 for f,M,q,a in T:
  if f=='A':aa=max(aa,int(a[(k+STEP-1)//STEP,(sa%M)*q+ta%q]))
  else:dd=max(dd,int(a[(k+STEP-1)//STEP,(sd%M)*q+td%q]))
 return aa,dd

def strengthen(k,H,st):
 p,q,ac,dc,h,t=st
 aa,dd=lower(k,H);h=h[:];h[0]=max(h[0],aa);h[1]=max(h[1],dd);R0=p+q
 ac=min(ac,R0-h[0]);dc=min(dc,R0-h[1]);
 if min(ac,dc)<0:return None
 rs=sorted(R[i] for i in range(k) if F[i]!='A' and R[i]<=max(p,q) and (F[i]!='D' or R[i]<=dc));ds=sorted(R[i] for i in range(k) if F[i]=='D' and R[i]<=min(max(p,q),dc));ne=sum(F[i]=='E' and R[i]<=max(p,q) for i in range(k));yd=max(h[2]-ne,0)
 if len(rs)<h[2] or len(ds)<yd:return None
 if h[3] and not any(F[i]=='A' and 29<=R[i]<=min(ac,max(p,q)) for i in range(k)):return None
 y0=sum(ds[:yd]);x0=29*h[3];h[0]=max(h[0],sum(rs[:h[2]]));
 ac=min(ac,R0-h[0]);dc=min(dc,R0-h[1]);
 if x0>ac or y0>dc or max(h[0]+x0,h[1]+y0,x0+y0)>R0 or (ne==0 and h[0]+h[1]>R0):return None
 return p,q,ac,dc,h,t
