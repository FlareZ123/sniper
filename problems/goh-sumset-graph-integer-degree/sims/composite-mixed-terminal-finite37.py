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
D=Q0
E=1
ODD=D%2
P=next(p for p in range(17,D+1,2) if D%p==0)
GAM=D//P
CAP=D if ODD else D//2
MU=max(j for j in range(1,CAP) if D%j==0)
ERR=MU*MU//4
N=Counter(); bad=[]; maxdepth=0
def allowed(n):
 return n%4!=0 and (not ODD or n%2!=0) and all(n%p for p in range(3,P,2))
IND=tuple(i for i in range(P,D+1) if D%i==0)
TAIL=0
@lru_cache(maxsize=200000)
def kn(x,y,avoid=False):
 if x<=0 or y<=0:return max(0,x,y)
 cap=D if avoid or ODD else CAP
 ans=cap
 for m in IND:
  a=(m*x+D-1)//D; b=(m*y+D-1)//D
  ans=min(ans, (a+b-1)*D//m)
 return max(x,y,ans)
@lru_cache(maxsize=200000)
def grow(M,i,avoid=False):
 if M<=0:return 0
 cap=D if avoid or ODD else CAP
 ans=cap
 for m in IND:
  a=(m*M+D-1)//D
  ans=min(ans, (i*(a-1)+1)*D//m)
 return max(M,ans)
def lbavg(x,y,k):
 klo=k
 if klo<=0:return 0
 return max(x,y, min(CAP,x+y-k)-(ERR+klo-1)//klo,min(CAP,x+y-max((4*k+2)//3,GAM)))
# Stronger graph-specific popular cores for Grynkiewicz-Wang alternatives.
@lru_cache(maxsize=100000)
def Ksmall(m,x,y):
 if x<=0 or y<=0:return 0
 return min(((x+j-1)//j+(y+j-1)//j-1)*j for j in range(1,m+1) if m%j==0)

def ceildiv(x,y):return -((-x)//y)

@lru_cache(maxsize=100000)
def mixed_core_ok(m,r,z,b,c):
 # C0-C0, B0-C0 and C'-B' are disjoint, where B',C' project ALL colors.
 # No shared color fiber since t>j and core holes+deletions<j.
 if r+z>m or Ksmall(m,z,z)+2*(r+z-1)>m:return False
 if m<P or D//m<17:return True
 R=max(r,ceildiv(m*b,D)); Z=max(z,ceildiv(m*c,D))
 for rr in range(R,m-Z+1):
  # In least counterexample rho_A>=j, since actual j>=17 at these small indices.
  zz=max(Z,ceildiv(m*(b+c),D)+(1 if D//m>=17 else 0)-rr)
  if rr+zz>m:continue
  if Ksmall(m,z,z)+(r+z-1)+Ksmall(m,rr,zz)<=m:return True
 return False

@lru_cache(maxsize=100000)
def symmetric_core_ok(m,z,b,c,klo,g,mode):
 # C0-C0 or C0+C0 exact popular support. All projected colors are disjoint.
 # Therefore index two gives disjoint component sums and is impossible here.
 if m<=2:return False
 cap=ceildiv(2*m*g+D-m*klo,2)
 R=max(1,ceildiv(m*b,D)); Z=max(z,ceildiv(m*c,D))
 for rr in range(R,m-Z+1):
  zz=max(Z,ceildiv(m*(b+c),D)+(1 if D//m>=17 else 0)-rr)
  if rr+zz>m:continue
  heavy=0 if cap>=D or m*b<=rr*cap else ceildiv(m*b-rr*cap,D-cap)
  if heavy>rr:continue
  if mode==2:
   if 2*z-1+Ksmall(m,zz,rr)+Ksmall(m,z,heavy)<=m:return True
  else:
   if max(2*z-1,Ksmall(m,z,zz))+max(Ksmall(m,z,rr),Ksmall(m,zz+rr,heavy))<=m:return True
 return False

@lru_cache(maxsize=100000)
def coreavg(v,V,w,W,k,g,mode,b):
 lo=k
 if lo<2:return 0 # ensures actual threshold >=2 for every q>=Q0
 ans=min(D,max(0,v+w-(4*k+2)//3))
 if lo<TAIL:ans=min(ans,max(0,v+w-TAIL))
 # Include index 1 or 2 unless graph-specific core tests exclude.
 # index one full popular set contributes D, irrelevant to the minimum.
 for m in ((2,)+IND if not ODD else IND):
  kl=lo*m;kh=k*m
  if kl>=D:continue
  for r in range(max(1,ceildiv(m*v-kh,D)),min(m,(m*V+D-kl)//D)+1):
   for z in range(max(1,ceildiv(m*w-kh,D)),min(m,(m*W+D-kl)//D)+1):
    if r+z-1>m or (mode in (2,3) and r!=z):continue
    dl=max(0,m*v-r*D)+max(0,m*w-z*D)
    rho=max(0,r*D-m*V)+max(0,z*D-m*W)
    if kh<=dl or D<=rho+kl:continue
    if lo>g:
     if mode==1 and not mixed_core_ok(m,r,z,v,w):continue
     if mode in (2,3) and not symmetric_core_ok(m,z,b,w,lo,g,mode):continue
    val=max(0,m*(v+w)-D,m*(v+w)-kh-ceildiv((kh-dl)*(D-rho-kl),kh),(r+z-1)*D)//m
    ans=min(ans,val)
 return ans

def close(box):
 b,B,c,C,s,S=box; U=D-s
 if B<=0 or 2*b+c>S:return 'Kneser'
 T=max(1,ceildiv(s*D,17*B),s-2*B-C+3)
 hi=min(C-1,U,S-b-c)
 if T>hi:return 'degree'
 loell=s-2*B-C+1
 if loell>=min(B-1,hi-1):return 'excess'
 H=S-b-c-T
 if H<0:return 'degree'
 ell=S-2*b-c+E
 G=C-T
 if G<0:return 'degree'
 avoid=2*T-U>G
 L=kn(c,c,avoid) if LEVEL>=2 else max(c,min(CAP,2*c-GAM))
 Lmix=kn(b,c,False) if LEVEL>=2 else max(b,c,min(CAP,b+c-GAM))
 if avoid and L+Lmix>D:return 'mixed-support'
 useCore=max(B-b,C-c,S-s)<=max(1,D//64)
 def mixavg(k):return max(lbavg(b,c,k),coreavg(b,B,c,C,k,G,1,b) if useCore else 0)
 def ccavg(k,mode):return max(lbavg(c,c,k),coreavg(c,C,c,C,k,G,mode,b) if useCore else 0)
 for k in {min(c,(2*c-U)//2),*[i*c//12 for i in range(1,13)]}:
  if k>0 and k<=c:
   lower=max(k*min(CAP,2*c-k)-ERR,k*min(CAP,2*c-max((4*k+2)//3,GAM)),k*c)
   if useCore:lower=max(lower,k*coreavg(c,C,c,C,k,G,3,b))
   if lower-k*U>C*G:return 'CC'
 if max(0,L-E)*max(0,2*T-U)>C*C:return 'difference'
 if avoid:
  for K in {max(2*E,2*G+E),min(b,c),*[i*min(b,c)//8 for i in range(1,8)]}:
   klo=K
   if klo<=0 or klo<2*G or K>min(b,c):continue
   low=mixavg(K)
   if 2*low>D-L:return 'BP'
 lstar=isqrt(max(0,2*G*(b+c-4*G)))
 for l in {min(c,lstar),min(c,2*G+E+1),c,*[(i*c)//12 for i in range(1,12)]}:
  if l<=G or l>c:continue
  k=max(G,1,(2*G*(l-G)+l-1)//l)
  if k>min(b,c) or k<=0:continue
  dl=ccavg(l,2); el=mixavg(k)
  if (dl-D)*l+2*(l-G)*max(0,el)>0:return 'W'
 # A90 mixed direction terminal cap, sharpened by capped Dyson and full weight.
 K0=U+C-3*T
 pc=min(B,C)
 if K0>=0 and B+C<=CAP:
  J0=min(G,K0)
  for K in {min(T,max(3*E,2*K0+2*E)),min(T,max(3*E,GAM//2+J0+2*E)),min(T,max(3*E,3*GAM//4+2*E)),*[i*T//24 for i in range(1,25)]}:
   klo=K
   if klo<=J0 or klo<=0:continue
   pc=min(pc,K+ceildiv(K*K0+ERR,klo-J0))
   Lmax=max((4*K+2)//3,GAM)
   pc=min(pc,K+ceildiv(K*max(0,Lmax+K0-klo),klo-J0))
  cap=max(pc,2*J0)
  if cap>0:
   for l in {c,*[i*c//20 for i in range(1,20)]}:
    ll=l
    if ll<=G or l>c:continue
    dl=ccavg(l,2)
    K0w=ceildiv(cap*ll,ll-G)
    for k in {min(b,c),max(2*G,K0w),max(2*G,cap),2*G,*[i*min(b,c)//12 for i in range(1,12)]}:
     kl=k
     if kl<2*G or kl<=0 or k>min(b,c):continue
     el=mixavg(k)
     den=ll*cap;num=min(den,kl*(ll-G))
     if den*(dl-D)+2*num*el>0:return 'mixed-terminal-W'
 if B<2:return "small-b"
 fullY=b-2*H-E>G and (K0<0 or b-2*H-E>pc)
 W=min(H,B-2)
 if fullY:W=min(W,S-b-2*c)
 if W<0:return 'full-Y'
 Y=fullY or T>H+G
 ymin=max(T,c) if fullY else T
 KY=min(ymin,CAP-(C if fullY else S-b-c))
 def term_slice(wl,wu):
  HH=H-wl if T>H+G or (fullY and ymin>H+G) else H
  if HH<0:return True
  mlo=max(2,b-wu); M=max(mlo-GAM,ceildiv(mlo,2)); A=max(1,mlo-H-E); J=max(0,min(G,H-wl)); Mhi=B-wl
  if A>E and T>E and C+B<=CAP:
   Kmax=min(T,A)
   for K in {Kmax,min(Kmax,(A+J)//2),min(Kmax,A//2),*[Kmax*i//8 for i in range(1,8)]}:
    if K>0 and K*(A-K)-ERR>(Mhi-K)*J:return True
    if K>0 and K*max(0,A-max((4*K+2)//3,GAM))>(Mhi-K)*J:return True
  lam=E
  HP=max(0,S-2*b-c+wu+lam+2*G)
  MY=kn(ymin,ymin,False) if LEVEL>=2 else max(ymin,min(CAP,2*ymin-GAM))
  def rect(pl,pu,dep=5):
   if pu<pl:return True
   if pl<=0:return False
   pu=min(pu,C,Mhi-1)
   if pu<pl:return True
   L0=max(0,MY-E)
   if min(L0*(pl-HP)-pl*pl,L0*(pu-HP)-pu*pu)>0:return True
   llo=max(1,mlo-pu)
   lhi=min(H+E,Mhi-pl)
   Z=min(U,S-b-c-llo+lam)
   R=2*T-Z
   Ymax=C if fullY else min(C,S-b-c-wl)
   HP0=min(HP,Z-pl+2*G)
   if HP0<0 or Z<T or Ymax<T:return True
   RP=max(pl-HP0,2*(pl-G)-Z)
   if LEVEL>=1 and RP>0 and R>0 and (2*RP>pu or 2*R>Ymax):
    if max(pl,ymin)>GAM and (RP>H+lam or R>G):return True
   MP=kn(pl,pl,False) if LEVEL>=2 else max(pl,min(CAP,2*pl-GAM))
   if R>0 and max(0,MP-E)*R>Ymax*Ymax:return True
   if LEVEL>=1 and RP>0 and R>0:
    Mnew=max(MY,MP)
    if R>G or RP>H+lam:
     Mnew=max(Mnew,kn(ymin,ymin,True),kn(pl,pl,True))
    L0=max(0,Mnew-E)
    if min(L0*(pl-HP)-pl*pl,L0*(pu-HP)-pu*pu)>0:return True
    if L0*R>Ymax*Ymax:return True
   HY=min(max(0,J+H-llo+lam),Ymax-2*T+Z)
   if HY<0:return True
   if C+B<=CAP:
    for K in range(1,min(pl,T)+1):
     if K*(T+pl-K-Z)-ERR>(pu-K)*J:return True
     if K*(T+pl-max((4*K+2)//3,GAM)-Z)>(pu-K)*J:return True
   for V0,rad,avoidm in [(MY,HP,pl-H-lam),(MP,HY,ymin-G)]:
    slope2=max(0,V0-GAM)
    for i in range(1,9):
     if avoidm<=i*rad:break
     V=grow(V0,i,True) if LEVEL>=2 else min(D,V0+(i-1)*slope2)
     if V+Lmix>D:return True
     for K in {max(2*E,2*G+E),min(b,c),min(b,c)//2}:
      klo=K
      if klo<=0 or klo<2*G or K>min(b,c):continue
      low=mixavg(K)
      if 2*low>D-V:return True
   for V0,rad,limit in [(MY,HP,min(pl,CAP-pu)),(MP,HY,min(ymin,CAP-Ymax))]:
    if limit<=E:continue
    slope2=max(0,V0-GAM)
    for i in range(1,7):
     mm=min(slope2,max(0,(CAP-V0)//max(1,i-1)))
     for K in {limit,min(limit,(i+1)*rad),min(limit,max(E,(V0+(i-1)*mm)//2))}:
      if K<=0:continue
      low=V0*max(0,K-rad)+mm*sum(max(0,K-j*rad) for j in range(2,i+1))
      if low>K*K+ERR:return True
   if LEVEL>=3 and llo>E:
    VK=kn(llo,llo,False); RK=max(0,S-b-2*c-wl if fullY else H-wl)
    nmin=max(0,D-S); nmax=U
    limit=min(nmin,CAP-nmax)
    if limit>E:
     for i in range(1,7):
      Gs=[0]+[grow(VK,j,False) for j in range(1,i+1)]
      for K in {limit,min(limit,(i+1)*RK),min(limit,max(E,Gs[-1]//2))}:
       if K<=0:continue
       low=sum((Gs[j]-Gs[j-1])*max(0,K-j*RK) for j in range(1,i+1))
       if low>K*K+ERR:return True
   if dep<=0 or pu==pl:return False
   mid=(pl+pu)//2
   return rect(pl,mid,dep-1) and rect(mid+1,pu,dep-1)
  if rect(max(0,A),Mhi):return True
  if M<=0:return False
  slope=max(0,M-GAM)
  for j in range(1,21):
   if (ymin if Y else T)>j*HH+G:
    V=grow(M,j,True) if LEVEL>=2 else min(D,M+(j-1)*slope)
    if V+Lmix>D:return True
    for K in {max(2*E,2*G+E),min(b,c),*[i*min(b,c)//8 for i in range(1,8)]}:
     klo=K
     if klo<=0 or klo<2*G or K>min(b,c):continue
     low=mixavg(K)
     if 2*low>D-V:return True
  if KY<=E:return False
  for j in range(1,21):
   mm=min(slope,max(0,(CAP-M)//max(1,j-1)))
   for K in {KY,min(KY,(j+1)*HH),min(KY,max(E,j*mm//2)),min(KY,max(E,j*mm//2+E)),*[KY*i//10 for i in range(1,10)]}:
    if K<=0:continue
    low=M*max(0,K-HH)+mm*sum(max(0,K-i*HH) for i in range(2,j+1))
    if low>K*K+ERR:return True
  return False
 if term_slice(0,W):return 'terminal-start'
 def covers(wl,wu,dep):
  if term_slice(wl,wu):return True
  if dep==0 or wu==wl:return False
  mid=(wl+wu)//2
  return covers(wl,mid,dep-1) and covers(mid+1,wu,dep-1)
 if W>0 and covers(0,W,7):return 'terminal-sliced'
 return None

def visit(box,depth):
 global maxdepth
 N['nodes']+=1; maxdepth=max(maxdepth,depth)
 r=close(box)
 if r:N[r]+=1;return
 if box[0]==box[1] and box[2]==box[3] and box[4]==box[5]:
  bad.append(box);N['bad']+=1
  if len(bad)<=200:print('BAD',D,box,flush=True)
  if len(bad)>=500:raise RuntimeError("too many unresolved boxes")
  return
 widths=[box[1]-box[0],box[3]-box[2],box[5]-box[4]]
 i=2*max(range(3),key=widths.__getitem__);m=(box[i]+box[i+1])//2
 if m==box[i+1]:raise RuntimeError('grid exhausted')
 L=list(box);R=list(box);L[i+1]=m;R[i]=m+1
 visit(tuple(L),depth+1);visit(tuple(R),depth+1)
if __name__=='__main__':
 visit((max(1,D//17),D//2,1,D-1,1,D-1),0)
 print('Q0',Q0,'P',P,'ODD',ODD,'depth',maxdepth,'counts',dict(N),'bad',len(bad))
 assert not bad
