#!/usr/bin/env python3
"""Exact order-26 certificate replay; no numerical dependencies."""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
from math import comb
from pathlib import Path
import base64,gzip,json,sys
A=12;n=26;C={4:7,5:11,6:11,7:13};K={4:3,5:2,6:1,7:2}
PAIRS=tuple(combinations(range(4),2))
@lru_cache(None)
def H(N,k,h):
 assert 0<=k<=N and 0<=h<=N
 return F(comb(N-k,h),comb(N,h)) if N-k>=h else F(0)
def bc(n,r):return comb(n,r) if 0<=r<=n else 0
def profiles(d,k,l):
 c=C[d];q=A-d;M=(k,d-k,l,n-d-1-l)
 for g,m in enumerate(M):
  if not m:continue
  for hs in product(*(range(v+1-int(i==g)) for i,v in enumerate(M))):
   h=hs[0]+hs[1];j=hs[2]+hs[3];deg=h+j+int(g<2)
   if h<1 or deg<d or (g in (0,2))!=(deg>=c):continue
   if deg==d and hs[0]+hs[2]<k:continue
   if h==1 and (hs[0]!=1 or j<q-1 or (g<2 and j<q) or (j==q-1 and hs[3])):continue
   weak=h==1 and j==q-1;ctr=g==0;canW=ctr and j>=2*q and h>=2 and hs[2]>=q-1
   special=h==1 and g>=2 and j==q and hs[3]>0
   caps=(int(weak)-2*int(canW),int(h==1 and g>=2)-(min(j,1) if j<=q else j)*int(ctr),int(h==1 and g<2)-h*int(ctr),int(special)-j*int(ctr and j>=q+3))
   if d==6:
    w={1:40,2:16,3:4}.get(h,0)+int(h==3 and deg==6)
    caps+=(int(g>=2)*(320-(n-d-1)*w),)
   elif d==5 and k==5 and l<=1:
    w={1:10,2:4,3:1}.get(h,0)
    caps+=(int(g>=2)*(90-(n-d-1)*w),)
   else:caps+=(0,)
   def eligible(a,b):
    if not ctr or j<q+3:return False
    if j>=2*q:return True
    lo=max(a,q-hs[2],1);hi=min(b,hs[3]-1,(j-q-1)*(j-q-2),q)
    return any(all(bc(t,r)<=(n-d-1-j)*bc(t-2,r-2)+(j-q-1)*bc(j-q-1-r,r) for r in range(1,t+1)) for t in range(lo,hi+1))
   for a in range(1,q+1):
    caps+=(int(special and hs[3]>=a)-hs[3]*int(eligible(a,q)),)
   caps+=(int(h==1 and g==3)-int(ctr)*(min(hs[3],1) if j<=q else hs[3]),int(h==1 and g==2)-int(ctr)*(min(hs[2],1) if j<=q else hs[2]))
   mm=d-1-h
   cm=max((c-1-z)*min(z-1,mm) for z in range(2,d+1)) if mm>0 else 0
   lowcap=hs[3] if mm<=0 else cm*hs[3]//(cm+2*mm)
   caps+=(int(special and hs[2]==0)-int(eligible(q,q))*lowcap,)
   caps+=(int(k<d)*(int(special)-2*int(ctr and h>=d-2 and j>=2*max(q-1,A-2-h)+2)),)
   cross=tuple(hs[b]*int(g==a)-hs[a]*int(g==b) for a,b in PAIRS)
   yield g,hs,cross,caps

def cost(M,g,hs,a):
 u,r,b=a;s=tuple(x+y for x,y in zip(r,b));m=M[g]
 if s[g]==m:return F(1)
 R=B=Z=F(1)
 for i,mi in enumerate(M):
  N=mi-int(i==g);R*=H(N,r[i],hs[i]);B*=H(N,b[i],hs[i]);Z*=H(N,s[i],hs[i])
 if u and g<2:R=Z=F(0)
 return F(s[g],m)+F(m-s[g],m)*(R+B-Z)
def ucost(a):
 u,r,b=a;return int(bool(u or not(r[0]+r[1]) or not(b[0]+b[1])))
def check(cert):
 d,k,l=map(cert.__getitem__,('d','k','l'));assert cert['n']==n and cert['A']==A
 assert d in C and K[d]<=k<=d and 0<=l<n-d
 M=(k,d-k,l,n-d-1-l);D=cert['denom'];assert type(D)==int and D>0
 ws=cert['weights'];assert ws and sum(w for a,w in ws)==D
 theta=cert['theta'];lam=cert['lambda'];assert len(theta)==6 and len(lam)<=A-d+9
 assert all(type(v)==int for v in theta+lam) and all(v>=0 for v in lam)
 for a,w in ws:
  assert type(w)==int and w>0 and len(a)==3
  u,r,b=a;assert type(u)==int and u in (0,1) and len(r)==len(b)==4
  assert sum(r)+u>0 and sum(b)>0 and sum(r)+sum(b)+u<=A
  assert all(type(x)==type(y)==int and 0<=x and 0<=y and x+y<=m for x,y,m in zip(r,b,M))
 maxima=[None]*4;count=0
 for g,hs,cross,caps in profiles(d,k,l):
  assert len(caps)>=len(lam)
  v=sum(cost(M,g,hs,a)*w for a,w in ws)+sum(x*y for x,y in zip(cross,theta))-sum(x*y for x,y in zip(caps,lam))
  if maxima[g] is None or v>maxima[g]:maxima[g]=v
  count+=1
 assert all(maxima[g] is not None for g,m in enumerate(M) if m)
 bound=(sum(ucost(a)*w for a,w in ws)+sum(m*v for m,v in zip(M,maxima) if m))/D
 assert bound<A+1,(d,k,l,bound)
 return bound,count

def main(root):
 seen=set();worst=(F(0),None);count=0
 for d in (5,6,7):
  data=json.loads(gzip.decompress(base64.b64decode((root/f'compact-d{d}.b64').read_text())))
  for k,l,D,ws,theta,lam in data:
   cert=dict(n=n,A=A,d=d,k=k,l=l,denom=D,weights=[([a[0],a[1:5],a[5:9]],a[9]) for a in ws],theta=theta,**{'lambda':lam})
   row=tuple(cert[p] for p in ('d','k','l'));assert row[0]==d and row not in seen;seen.add(row)
   bound,np=check(cert);count+=np
   if bound>worst[0]:worst=(bound,row)
 expected={(d,k,l) for d in (5,6,7) for k in range(K[d],d+1) for l in range(n-d)}
 residual={(5,5,0)}|{(6,6,l) for l in range(4)}
 assert seen==expected-residual,(expected-seen,seen-expected)
 print('PASS',len(seen),'rows;',count,'profiles; max',worst[0],float(worst[0]),'at',worst[1]);print('Residual:',sorted(residual))
if __name__=='__main__':main(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent)
