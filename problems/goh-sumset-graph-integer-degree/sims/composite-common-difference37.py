#!/usr/bin/env python3
# Exact outward interval cover building on A3's composite-terminal-rectangle3.py.
from math import isqrt
from collections import Counter
from functools import lru_cache
import sys
Q0=int(sys.argv[1]) if len(sys.argv)>1 else 289
P=int(sys.argv[2]) if len(sys.argv)>2 else 17
ODD=int(sys.argv[3]) if len(sys.argv)>3 else 0
DEP=int(sys.argv[4]) if len(sys.argv)>4 else 42
LEVEL=int(sys.argv[5]) if len(sys.argv)>5 else 3
D=1<<27
E=(D+Q0-1)//Q0
GAM=(D+P-1)//P
ERR=GAM*GAM//4+1
CAP=D if ODD else D//2
N=Counter(); bad=[]; maxdepth=0
def allowed(n):
 return n%4!=0 and (not ODD or n%2!=0) and all(n%p for p in range(3,P,2))
IND=tuple(i for i in range(P,121) if allowed(i))
TAIL=(D+120)//121
@lru_cache(maxsize=200000)
def kn(x,y,avoid=False):
 if x<=0 or y<=0:return max(0,x,y)
 cap=D if avoid or ODD else CAP
 ans=min(cap, max(0,x+y-TAIL))
 for m in IND:
  a=(m*x+D-1)//D; b=(m*y+D-1)//D
  ans=min(ans, (a+b-1)*D//m)
 return max(x,y,ans)
@lru_cache(maxsize=200000)
def grow(M,i,avoid=False):
 if M<=0:return 0
 cap=D if avoid or ODD else CAP
 ans=min(cap, i*M-(i-1)*TAIL)
 for m in IND:
  a=(m*M+D-1)//D
  ans=min(ans, (i*(a-1)+1)*D//m)
 return max(M,ans)
def lbavg(x,y,k):
 klo=k-E
 if klo<=0:return 0
 return max(x,y, min(CAP,x+y-k)-(ERR+klo-1)//klo,min(CAP,x+y-max((4*k+2)//3,GAM)))
def close(box):
 b,B,c,C,s,S=box; U=D-s
 if B<=0 or 2*b+c-E>S:return 'Kneser'
 T=s*D//(17*B)
 hi=min(C,U,S-b-c)
 if T>hi:return 'degree'
 loell=s-2*B-C
 if loell>=min(B,hi):return 'excess'
 H=S-b-c-T
 if H<0:return 'degree'
 ell=S-2*b-c+E
 G=C-T
 if G<0:return 'degree'
 avoid=2*T-U>G
 L=kn(c,c,avoid) if LEVEL>=2 else max(c,min(CAP,2*c-GAM))
 Lmix=kn(b,c,False) if LEVEL>=2 else max(b,c,min(CAP,b+c-GAM))
 if avoid and L+Lmix>D:return 'mixed-support'
 for k in {min(c,(2*c-U)//2),*[i*c//12 for i in range(1,13)]}:
  if k>E and k<=c:
   lower=max((k-E)*min(CAP,2*c-k)-ERR,(k-E)*min(CAP,2*c-max((4*k+2)//3,GAM)),(k-E)*c)
   if lower-k*U>C*G:return 'CC'
 if max(0,L-E)*max(0,2*T-U)>C*C:return 'difference'
 if avoid:
  for K in {max(2*E,2*G+E),min(b,c),*[i*min(b,c)//8 for i in range(1,8)]}:
   klo=K-E
   if klo<=0 or klo<2*G or K>min(b,c):continue
   low=lbavg(b,c,K)
   if 2*low>D-L:return 'BP'
 lstar=isqrt(max(0,2*G*(b+c-4*G)))
 for l in {min(c,lstar),min(c,2*G+E+1),c,*[(i*c)//12 for i in range(1,12)]}:
  if l<=G+E or l>c:continue
  k=max(G,(2*G*(l-G)+l-1)//l)+E
  if k>min(b,c) or k<=E:continue
  dl=lbavg(c,c,l); el=lbavg(b,c,k)
  if (dl-D)*(l-E)+2*(l-E-G)*max(0,el)>0:return 'W'
 if b<=4*E:return None
 W=min(H,B)
 Y=T>H+G
 KY=min(T,CAP-(S-b-c))
 def term_slice(wl,wu):
  HH=H-wl if Y else H
  if HH<0:return True
  mlo=b-wu; M=mlo-GAM; A=mlo-H-E; J=max(0,min(G,H-wl)); Mhi=B-wl
  if A>E and T>E and C+B<=CAP:
   Kmax=min(T,A)
   for K in {Kmax,min(Kmax,(A+J)//2),min(Kmax,A//2),*[Kmax*i//8 for i in range(1,8)]}:
    if K>E and (K-E)*(A-K)-ERR>(Mhi-K+E)*J:return True
    if K>E and (K-E)*max(0,A-max((4*K+2)//3,GAM))>(Mhi-K+E)*J:return True
  lam=E
  HP=max(0,S-2*b-c+wu+lam+2*G)
  MY=kn(T,T,False) if LEVEL>=2 else max(T,min(CAP,2*T-GAM))
  def rect(pl,pu,dep=3):
   if pu<pl:return True
   if pl<=0:return False
   pu=min(pu,C)
   if pu<pl:return True
   L0=max(0,MY-E)
   if min(L0*(pl-HP)-pl*pl,L0*(pu-HP)-pu*pu)>0:return True
   llo=max(0,mlo-pu)
   lhi=min(H+E,Mhi-pl)
   Z=S-b-c-llo+lam
   R=2*T-Z
   Ymax=min(C,S-b-c-wl)
   RP=max(pl-HP,2*(pl-G)-Z)
   if LEVEL>=1 and RP>0 and R>0 and (2*RP>pu or 2*R>Ymax):
    if max(pl,T)>GAM and (RP>H+lam or R>G):return True
   MP=kn(pl,pl,False) if LEVEL>=2 else max(pl,min(CAP,2*pl-GAM))
   if R>0 and max(0,MP-E)*R>Ymax*Ymax:return True
   if LEVEL>=1 and RP>0 and R>0:
    Mnew=max(MY,MP)
    if R>G or RP>H+lam:
     Mnew=max(Mnew,kn(T,T,True),kn(pl,pl,True))
    L0=max(0,Mnew-E)
    if min(L0*(pl-HP)-pl*pl,L0*(pu-HP)-pu*pu)>0:return True
    if L0*R>Ymax*Ymax:return True
   HY=max(0,J+H-llo+lam)
   for V0,rad,avoidm in [(MY,HP,pl-H-lam),(MP,HY,T-G)]:
    slope2=max(0,V0-GAM)
    for i in range(1,9):
     if avoidm<=i*rad:break
     V=grow(V0,i,True) if LEVEL>=2 else min(D,V0+(i-1)*slope2)
     if V+Lmix>D:return True
     for K in {max(2*E,2*G+E),min(b,c),min(b,c)//2}:
      klo=K-E
      if klo<=0 or klo<2*G or K>min(b,c):continue
      low=lbavg(b,c,K)
      if 2*low>D-V:return True
   for V0,rad,limit in [(MY,HP,min(pl,CAP-pu)),(MP,HY,min(T,CAP-Ymax))]:
    if limit<=E:continue
    slope2=max(0,V0-GAM)
    for i in range(1,7):
     mm=min(slope2,max(0,(CAP-V0)//max(1,i-1)))
     for K in {limit,min(limit,(i+1)*rad),min(limit,max(E,(V0+(i-1)*mm)//2))}:
      if K<=E:continue
      low=V0*max(0,K-E-rad)+mm*sum(max(0,K-E-j*rad) for j in range(2,i+1))
      if low>K*K+ERR:return True
   if LEVEL>=3 and llo>E:
    VK=kn(llo,llo,False); RK=max(0,H-wl)
    nmin=max(0,D-S); nmax=U
    limit=min(nmin,CAP-nmax)
    if limit>E:
     for i in range(1,7):
      Gs=[0]+[grow(VK,j,False) for j in range(1,i+1)]
      for K in {limit,min(limit,(i+1)*RK),min(limit,max(E,Gs[-1]//2))}:
       if K<=E:continue
       low=sum((Gs[j]-Gs[j-1])*max(0,K-E-j*RK) for j in range(1,i+1))
       if low>K*K+ERR:return True
   if dep<=0 or pu-pl<=1:return False
   mid=(pl+pu)//2
   return rect(pl,mid,dep-1) and rect(mid,pu,dep-1)
  if rect(max(0,A),Mhi):return True
  if M<=0:return False
  slope=max(0,M-GAM)
  for j in range(1,21):
   if T>j*HH+G:
    V=grow(M,j,True) if LEVEL>=2 else min(D,M+(j-1)*slope)
    if V+Lmix>D:return True
    for K in {max(2*E,2*G+E),min(b,c),*[i*min(b,c)//8 for i in range(1,8)]}:
     klo=K-E
     if klo<=0 or klo<2*G or K>min(b,c):continue
     low=lbavg(b,c,K)
     if 2*low>D-V:return True
  if KY<=E:return False
  for j in range(1,21):
   mm=min(slope,max(0,(CAP-M)//max(1,j-1)))
   for K in {KY,min(KY,(j+1)*HH),min(KY,max(E,j*mm//2)),min(KY,max(E,j*mm//2+E)),*[KY*i//10 for i in range(1,10)]}:
    if K<=E:continue
    low=M*max(0,K-E-HH)+mm*sum(max(0,K-E-i*HH) for i in range(2,j+1))
    if low>K*K+ERR:return True
  return False
 if term_slice(0,W):return 'terminal-start'
 def covers(wl,wu,dep):
  if term_slice(wl,wu):return True
  if dep==0 or wu-wl<=1:return False
  mid=(wl+wu)//2
  return covers(wl,mid,dep-1) and covers(mid,wu,dep-1)
 if W>0 and covers(0,W,7):return 'terminal-sliced'
 return None

def visit(box,depth):
 global maxdepth
 N['nodes']+=1; maxdepth=max(maxdepth,depth)
 r=close(box)
 if r:N[r]+=1;return
 if depth>=DEP:
  bad.append(box);N['bad']+=1
  if len(bad)<=12:print('BAD',tuple(round(x/D,7) for x in box),flush=True)
  if len(bad)>=100:raise RuntimeError('too many unresolved boxes')
  return
 widths=[box[1]-box[0],box[3]-box[2],box[5]-box[4]]
 i=2*max(range(3),key=widths.__getitem__);m=(box[i]+box[i+1])//2
 if m==box[i] or m==box[i+1]:raise RuntimeError('grid exhausted')
 L=list(box);R=list(box);L[i+1]=m;R[i]=m
 visit(tuple(L),depth+1);visit(tuple(R),depth+1)
if __name__=='__main__':
 visit((D//17,D//2,0,D,0,D),0)
 print('Q0',Q0,'P',P,'ODD',ODD,'depth',maxdepth,'counts',dict(N),'bad',len(bad))
 assert not bad
