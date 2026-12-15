#!/usr/bin/env python3
"""Exact completion of n=26 b=6 singleton rows. No external dependencies."""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
from pathlib import Path
import base64,gzip,json,sys
from verify import profiles as base_profiles,H,bc
A=12;n=26

def four_profiles(d,k,l,sc):
 c={4:7,5:11,6:11}[d];q=A-d;V=n-d-1
 for g,hs,cross,caps in base_profiles(d,k,l):
  h=hs[0]+hs[1];j=hs[2]+hs[3]
  sp=h==1 and g>=2 and j==q and hs[3]>0
  if sc==-1:
   assert d==4
   yield g,hs,cross,caps[:4];continue
  if sc==0:
   # All specials lie in singleton triangles.
   yield g,hs,cross,caps[:-1]+(int(sp)-2*int(g==0 and h>=d-2 and j>=2*max(q-1,A-2-h)+2),)
   continue
  assert sc==1 and k==d
  # A nontriangle special exists: every center has >=1 W singleton partner.
  if g!=0:
   pp=int(g>=2 and h==1);ss=int(sp)
   yield g,hs,cross,caps+(pp,-pp,ss,-ss,int(g==2 and h==1),-int(g==2 and h==1),int(g>=2)*(d+1-V*pp),int(g>=2)*(1-V*ss))
   continue
  for ph in range(hs[2]+1):
   for pl in range(hs[3]+1):
    p=ph+pl
    if not 1<=p<=(1 if j<=q else j):continue
    for s in range(pl+1):
     if s:
      if p<2 or j<q+3:continue
      if j<2*q:
       m=j-q-1;lo=max(q-hs[2],1);hi=min(q,hs[3]-1,m*(m-1))
       if not any(all(bc(t,r)<=(V-j)*bc(t-2,r-2)+m*bc(m-r,r) for r in range(1,t+1)) for t in range(lo,hi+1)):continue
      if l==0 and p>=3:
       mm=d-1-h
       cm=max((c-1-z)*min(z-1,mm) for z in range(2,d+1)) if mm>0 else 0
       if 2*mm*s>cm*(hs[3]-pl):continue
       cm2=max((c-1-z)*(z-1) for z in range(2,d+1))
       if (d-1+mm)*s>cm2*(hs[3]-pl):continue
     yield g,hs,cross,caps+(-p,p,-s,s,-ph,ph,0,0)

def five_profiles(M,repair):
 d=6;q=6;c=11;V=19;a,b,cc,l,ll=M;P=tuple(combinations(range(5),2))
 for g,mg in enumerate(M):
  if not mg:continue
  for hs in product(*(range(v+1-int(i==g)) for i,v in enumerate(M))):
   h=sum(hs[:3]);j=hs[3]+hs[4];deg=h+j+int(g<3)
   if h<1 or deg<d or (g!=4)!=(deg>=c):continue
   if deg==d and h+hs[3]<d:continue
   if h==1 and j<q:continue
   sing=g>=3 and h==1
   target=next((i for i in range(3) if hs[i]),-1) if h==1 else -1
   if sing and target==0:continue
   sp=sing and j==q and hs[4]>0
   if sp and target!=2:continue
   w={1:40,2:16,3:4}.get(h,0)+int(h==3 and deg==6)
   bal=int(g>=3)*(320-V*w)
   cross=tuple(hs[y]*int(g==x)-hs[x]*int(g==y) for x,y in P)
   if g>=3:
    caps=(bal,0,0)
    for z in range(3):
     v=int(sing and target==z);s=int(sp and target==z);pH=int(sing and g==3 and target==z)
     caps+=(v,-v,s,-s,pH,-pH)
    yield g,hs,cross,caps;continue
   lo,hi=(0,0) if g==0 else (1,1) if g==1 else (2,j)
   if g==2 and j<q+1:continue
   if g==2 and not repair:
    if j<2*q or h<2:continue
    hi=2
   for p in range(lo,min(hi,j)+1):
    for ph in range(max(0,p-hs[4]),min(p,hs[3])+1):
     pl=p-ph
     for s in range(pl+1):
      if s:
       if g!=2 or j<q+3:continue
       if (a>0 or not repair) and (p!=2 or h<d-2 or j<2*max(q-1,A-2-h)+2):continue
       if j<2*q:
        m=j-q-1;tl=max(q-hs[3],1);th=min(q,hs[4]-1,m*(m-1))
        if not any(all(bc(t,r)<=(V-j)*bc(t-2,r-2)+m*bc(m-r,r) for r in range(1,t+1)) for t in range(tl,th+1)):continue
       if l==0 and p>=3:
        mm=d-1-h
        cm=max((c-1-z)*min(z-1,mm) for z in range(2,d+1)) if mm>0 else 0
        if 2*mm*s>cm*(hs[4]-pl):continue
        cm2=max((c-1-z)*(z-1) for z in range(2,d+1))
        if (d-1+mm)*s>cm2*(hs[4]-pl):continue
      caps=(0,0,0)
      for z in range(3):
       v=p if g==z else 0;spc=s if g==z else 0;phc=ph if g==z else 0
       caps+=(-v,v,-spc,spc,-phc,phc)
      yield g,hs,cross,caps

def saving(M,repair,u,r,b):
 def avoid(c):
  return min(H(M[3],c[3],t)*H(M[4],c[4],3-t) for t in range(4) if t<=M[3] and 3-t<=M[4])
 if repair:mono=lambda s:F(s[2],M[2])
 elif M[1]>=2:mono=lambda s:F(s[1]*(s[1]-1),M[1]*(M[1]-1))
 elif M[1] and M[2]:mono=lambda s:F(s[1]*s[2],M[1]*M[2])
 elif M[2]>=2:mono=lambda s:F(s[2]*(s[2]-1),M[2]*(M[2]-1))
 else:return F(0)
 out=F(0)
 if b[3]+b[4]==0:out+=mono(r)*avoid(r)
 if r[3]+r[4]==0:out+=mono(b)*avoid(b)
 return out

def cost(M,nt,g,hs,u,r,b):
 s=tuple(x+y for x,y in zip(r,b));m=M[g]
 if s[g]==m:return F(1)
 R=B=Z=F(1)
 for i,mi in enumerate(M):
  N=mi-int(i==g);R*=H(N,r[i],hs[i]);B*=H(N,b[i],hs[i]);Z*=H(N,s[i],hs[i])
 if u and g<nt:R=Z=F(0)
 return F(s[g],m)+F(m-s[g],m)*(R+B-Z)

def check(M,nt,repair,D,ws,theta,lam,profiles):
 G=len(M);assert type(D)==int and D>0
 assert ws and sum(w[-1] for w in ws)==D and len(theta)==G*(G-1)//2
 assert all(type(v)==int for v in theta+lam) and min(lam,default=0)>=0
 alloc=[]
 for aw in ws:
  assert len(aw)==2*G+2 and all(type(v)==int for v in aw)
  u=aw[0];r=tuple(aw[1:G+1]);b=tuple(aw[G+1:2*G+1]);w=aw[-1]
  assert u in (0,1) and w>0 and sum(r)+u>0 and sum(b)>0 and sum(r)+sum(b)+u<=A
  assert all(x>=0 and y>=0 and x+y<=m for x,y,m in zip(r,b,M))
  alloc.append((u,r,b,w))
 # Maximize the integer correction over latent occupancy variables first.
 # This is identical to enumerating the full profiles in the final bound.
 score={};count=0
 for g,hs,cross,caps in profiles:
  assert len(cross)==len(theta) and len(caps)>=len(lam)
  v=sum(x*y for x,y in zip(cross,theta))-sum(x*y for x,y in zip(caps,lam))
  key=(g,hs);count+=1
  if key not in score or v>score[key]:score[key]=v
 maxima=[None]*G
 for (g,hs),v in score.items():
  vv=v+sum(cost(M,nt,g,hs,u,r,b)*w for u,r,b,w in alloc)
  if maxima[g] is None or vv>maxima[g]:maxima[g]=vv
 assert all(maxima[g] is not None for g,m in enumerate(M) if m)
 ucost=sum(w*(int(bool(u or not sum(r[:nt]) or not sum(b[:nt])))-(saving(M,repair,u,r,b) if nt==3 else 0)) for u,r,b,w in alloc)
 bound=(ucost+sum(m*v for m,v in zip(M,maxima) if m))/D
 assert bound<A+1,(M,repair,bound)
 return bound,count

def load(p):return json.loads(gzip.decompress(base64.b64decode(p.read_text())))
def main(root,part):
 if part=='four':
  expected={(4,k,l,-1) for k in (3,4) for l in range(22)}|{(d,d,l,sc) for d,l in ((5,0),(6,2),(6,3)) for sc in (0,1)}
  data=load(root/'completion-four.b64');seen=set();count=0;worst=(F(-10**9),None)
  for d,k,l,sc,D,ws,theta,lam in data:
   key=(d,k,l,sc);assert key in expected and key not in seen;seen.add(key)
   M=(k,d-k,l,n-d-1-l);v,np=check(M,2,0,D,ws,theta,lam,four_profiles(d,k,l,sc));count+=np
   if v>worst[0]:worst=(v,key)
  assert seen==expected
 else:
  l=int(part);assert l in (0,1)
  expected={((a,b,6-a-b,l,19-l),r) for a in range(7) for b in range(7-a) for r in (0,1) if not r or 6-a-b>0}
  data=load(root/f'completion-five-l{l}.b64');seen=set();count=0;worst=(F(-10**9),None)
  for M,r,D,ws,theta,lam in data:
   M=tuple(M);key=(M,r);assert key in expected and key not in seen;seen.add(key)
   v,np=check(M,3,r,D,ws,theta,lam,five_profiles(M,r));count+=np
   if v>worst[0]:worst=(v,key)
  assert seen==expected
 print('PASS',part,len(seen),'rows;',count,'profiles; max',worst[0],float(worst[0]),'at',worst[1],flush=True)
if __name__=='__main__':
 root=Path(__file__).parent
 for part in sys.argv[1:] or ('four','0','1'):main(root,part)
