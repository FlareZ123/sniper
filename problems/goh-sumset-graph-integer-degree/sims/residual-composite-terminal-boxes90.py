import math,sys,functools
KN=int(sys.argv[1]) if len(sys.argv)>1 else 1
KD=int(sys.argv[2]) if len(sys.argv)>2 else 17
limit=int(sys.argv[3]) if len(sys.argv)>3 else 10
Mmax=int(sys.argv[4]) if len(sys.argv)>4 else 100
Ms=[m for m in range(1,Mmax+1) if m%4 and math.gcd(m,15015)==1]
Q0=int(sys.argv[5]) if len(sys.argv)>5 else 2000
D=math.lcm(2**limit,Q0,*Ms)
Eps=D//Q0
Ks=[(D*i//100-Eps,D*i//100) for i in [3,4,5,6,7,8,9,10,11,12]]
ceildiv=lambda a,b: -((-a)//b)
@functools.lru_cache(None)
def K(m,a,b):return min((ceildiv(a,j)+ceildiv(b,j)-1)*j for j in range(1,m+1) if m%j==0)
@functools.lru_cache(None)
def diffLB(A):
 return max(A,min([max(0,2*A-ceildiv(D,Mmax+1))]+[(2*ceildiv(A*m,D)-1)*(D//m) for m in Ms if A>0]))
def loss(A,B,C,E,lo,hi):
 if A<hi:return 0
 e=max(0,2*A+C-D)
 base=min(max(0,3*lo*e-4*lo*lo),max(0,3*hi*e-4*hi*hi))//3
 G=min(max(0,lo*e-lo*lo),max(0,hi*e-hi*hi))
 V=base
 for m in Ms:
  J=D//m
  if J<=lo:break
  for r in range(1,(m+1)//2+1):
   R=r*J
   if 2*R+hi<2*A or 2*R+lo>2*B+J:continue
   dlow=max(0,A-R);rholow=2*max(0,R-B)
   if hi<=2*dlow or J<=rholow+lo:continue
   penalty=(hi-2*dlow)*(J-rholow-lo)
   V=min(V,max(0,G-penalty,lo*max(0,(2*r-1)*J+C-D)))
 if lo<ceildiv(D,Mmax+1):
  V=min(V,lo*max(0,2*A+C-D-ceildiv(D,Mmax+1)))
 return V
def avg(V0,V1,W0,W1,lo,hi,g,mode=0,other=0):
 base=max(0,V0+W0-ceildiv(4*hi,3))
 ans=base
 if lo<ceildiv(D,Mmax+1):
  tail=ceildiv(D,Mmax+1)
  wlo=max(0,W0-hi)
  Dcore=max(wlo,min(max(0,2*wlo-D//17),D//2))
  if not (mode==1 and lo>g and 2*max(0,V0+W0-hi-tail)+Dcore>D):
   ans=min(ans,max(0,V0+W0-tail))
 for m in Ms:
  J=D//m
  if J<=lo:break
  for r in range(max(1,ceildiv(V0-hi,J)),min(m,(V1+J-lo)//J)+1):
   for w in range(max(1,ceildiv(W0-hi,J)),min(m,(W1+J-lo)//J)+1):
    if r+w-1>m:continue
    if mode in (2,3) and r!=w:continue
    dlow=max(0,V0-r*J)+max(0,W0-w*J);rho=max(0,r*J-V1)+max(0,w*J-W1)
    if hi<=dlow or J<=rho+lo:continue
    if mode==1 and lo>g and (r+w>m or K(m,w,w)+2*(r+w-1)>m):continue
    if mode in (2,3) and lo>g:
     cap=g+(J-lo)//2
     ok=False
     for p in range(max(1,ceildiv(other,J)),m-w+1):
      E0=K(m,w,p)
      if 2*w-1+E0>m:continue
      heavy=0 if cap>=J or other<=p*cap else ceildiv(other-p*cap,J-cap)
      if heavy>p:continue
      F=K(m,w,heavy) if heavy else 0
      if mode==2: ok=2*w-1+E0+F<=m
      else:ok=2*w-1+max(E0,K(m,w+p,heavy) if heavy else 0)<=m
      if ok:break
     if not ok:continue
    lower=max(0,V0+W0-J,V0+W0-hi-ceildiv((hi-dlow)*(J-rho-lo),hi),(r+w-1)*J)
    ans=min(ans,lower)
 return ans

def mixed_terminal(A,B,C,E,blo,bhi,tlo,g):
 if B+bhi>D//2:return False
 K0=D-C+B-3*tlo
 if K0<0:return False
 J0=min(g,K0)
 gamma=ceildiv(D,17)
 cap=min(B,bhi)
 for k in {min(tlo,max(2*Eps,2*K0+2*Eps)),min(tlo,max(2*Eps,3*gamma//4+2*Eps)),min(tlo,max(2*Eps,J0+gamma//2+2*Eps)),min(tlo,max(2*Eps,4*K0+2*Eps)),*[(i*tlo)//12 for i in range(1,13)]}:
  lo=k-Eps
  if lo<=J0 or lo<2*Eps:continue
  L=max(ceildiv(4*k,3),gamma)
  pc=k+ceildiv(k*max(0,L+K0-lo),lo-J0)
  cap=min(cap,pc)
 cap=max(cap,2*J0)
 for lh in {*[D*i//1000 for i in range(20,301,5)], A}:
  ll=lh-Eps
  if ll<=g or lh>A:continue
  kl=max(2*Eps,2*g,ceildiv(cap*ll,ll-g));kh=kl+Eps
  if kh>min(blo,A):continue
  V=avg(A,B,A,B,ll,lh,g,2,blo)
  W=avg(blo,bhi,A,B,kl,kh,g,1)
  if V+2*W>D:return True
 return False

@functools.lru_cache(None)
def kneser_sum(V,W):
 tail=ceildiv(D,Mmax+1)
 values=[max(V,W,V+W-tail)]
 for m in Ms:
  J=D//m
  values.append(min(D,(ceildiv(V,J)+ceildiv(W,J)-1)*J))
 return max(V,W,min(values))
@functools.lru_cache(None)
def growth(M,j,avoid):
 tail=ceildiv(D,Mmax+1)
 val=max(M,min(D,j*M-(j-1)*tail))
 for m in Ms:
  if avoid and m<=2:continue
  J=D//m
  val=min(val,min(D,(j*(ceildiv(M,J)-1)+1)*J))
 return max(M,val)

def terminal_overlap(A,B,C,E,blo,bhi,tlo,g):
 H=E-blo-A-tlo
 if H<0:return True
 gamma=ceildiv(D,17)
 lossA=max(Eps,ceildiv(D,34))
 W=min(H,bhi)
 Y=tlo>H+g
 def slice(wl,wu):
  HH=H-wl if Y else H
  J0=max(0,min(g,H-wl));mlo=blo-wu;mhi=bhi-wl
  F=mlo-H-lossA
  if B+bhi<=D//2 and F>Eps:
   Kmax=min(tlo,F)
   for K in {Kmax,min(Kmax,max(2*Eps,F*3//8)),min(Kmax,max(2*Eps,gamma*3//4)),min(Kmax,max(2*Eps,(F+J0)*3//8)),*[Kmax*i//8 for i in range(1,8)]}:
    klo=K-Eps
    if klo<=0:continue
    L=max(ceildiv(4*K,3),gamma)
    if F>L and klo*(F-L)>(mhi-klo)*J0:return True
  M=max(0,mlo-gamma,mlo//2,F)
  if mlo>0:
   lm=max(0,mlo-ceildiv(D,Mmax+1))
   for idx in Ms:
    J=D//idx
    lm=min(lm,max(J,(ceildiv(mlo,J)-1)*J))
   M=max(M,lm)
  if M<=0:return False
  nmax=min(B,E-blo-A-wl) if Y else E-blo-A
  nmin=tlo
  G=[];last=0
  for j in range(1,21):
   avoid=tlo>j*HH+g
   v=max(last,growth(M,j,avoid));G.append(v-last);last=v
   if avoid:
    if v+kneser_sum(blo,A)>D:return True
    for k in {max(2*Eps,2*g),max(2*Eps,g),D//20,D//10,D//15}:
     if k<g or k+Eps>min(blo,A):continue
     mix=avg(blo,bhi,A,B,k,k+Eps,g,1)
     if 2*mix*k>max(k,2*g)*(D-v):return True
   if j*HH>=nmax:break
  if nmax<=D//4:
   for K in {min(tlo,nmax),*[min(tlo,nmax)*i//16 for i in range(1,16)],*[min(tlo,nmax,j*HH) for j in range(1,len(G)+2)]}:
    if K<=Eps:continue
    low=sum(z*max(0,K-Eps-j*HH) for j,z in enumerate(G,1))
    upper=K*K+max(ceildiv(max(0,nmax-K+Eps)**2,3),ceildiv(gamma*gamma,4))
    if low>upper:return True
  low=sum(z*max(0,nmin-j*HH) for j,z in enumerate(G,1))
  if low>nmax*nmax:return True
  return False
 if slice(0,W):return True
 def covers(wl,wu,dep):
  if slice(wl,wu):return True
  if dep==0 or wu-wl<=1:return False
  mid=(wl+wu)//2
  return covers(wl,mid,dep-1) and covers(mid,wu,dep-1)
 if W>0 and covers(0,W,5):return True
 return False

def branch(A,B,C,E,L,tmax,bmax,over=True,blow=0,depth=0):
 if bmax<=0 or tmax<=0:return True
 need=KN*C*D
 W=E-A;U=D-C
 for _ in range(3):
  if KD*bmax*tmax<need:return True
  blo=max(blow,need//(KD*tmax));tlo=need//(KD*bmax)
  discr=KD*W*W-4*need
  if discr<0:return True
  root=math.isqrt(discr//KD)
  if root*root*KD<discr:root+=1
  cap=ceildiv(W+root,2);floor=max(0,(W-root)//2)
  blo=max(blo,floor);tlo=max(tlo,floor)
  bmax=min(bmax,W-tlo,cap);tmax=min(tmax,W-blo,cap)
  if bmax<=0 or tmax<=0:return True
 if KD*bmax*tmax<need or blo>bmax or tlo>tmax:return True
 if blo<=0 or tlo<=0:return False
 g=B-tlo
 if g<0:return True
 for lo,hi in Ks:
  if hi>A:continue
  val=avg(A,B,A,B,lo,hi,g,3,blo)
  if lo*max(0,val-U)>B*g:return True
 if 3*tlo>U+B:
  choices=[(max(2*Eps,2*g),max(2*Eps,2*g)+Eps),(max(2*Eps,g),max(2*Eps,g)+Eps)]
  choices += [(D*i//1000-Eps,D*i//1000) for i in [10,15,20,25,30,35,40,45,50,60,70,80,90,100,120,150,180,200]]
  for lo,hi in choices:
   if lo<=0 or lo<g or hi>min(A,blo):continue
   val=avg(blo,bmax,A,B,lo,hi,g,1)
   if 2*val*lo>max(lo,2*g)*(D-L):return True
 for ll,lh in [(D*i//1000-Eps,D*i//1000) for i in [25,30,35,40,45,50,55,60,65,70,75,80,90,100,120,140,160,180,200,220]]:
  if ll<=g or lh>A:continue
  Dval=avg(A,B,A,B,ll,lh,g,2,blo)
  k0=max(2*Eps,g,ceildiv(2*g*(lh-g),lh))
  for lo,hi in [(k0,k0+Eps),(max(2*Eps,2*g),max(2*Eps,2*g)+Eps)]:
   if lo<g or hi>min(A,blo):continue
   if 2*g*(lh-g)>lh*lo:continue
   EVal=avg(blo,bmax,A,B,lo,hi,g,1)
   if ll*Dval+2*(ll-g)*EVal>ll*D:return True
 if mixed_terminal(A,B,C,E,blo,bmax,tlo,g):return True
 if terminal_overlap(A,B,C,E,blo,bmax,tlo,g):return True
 if B-A<=D//1024 and E-C<=D//1024 and depth<5 and bmax-blo>D//100000:
  mid=(blo+bmax)//2
  return branch(A,B,C,E,L,tmax,mid,over,blo,depth+1) and branch(A,B,C,E,L,tmax,bmax,over,mid,depth+1)
 return False

def safe(A,B,C,E):
 if E<=A:return True
 if B<=D//10:return True
 W=E-A;U=D-C
 L=diffLB(A)
 tmax=min(B,U)
 if L>0:tmax=min(tmax,ceildiv(U*L+B*B,2*L))
 bo=ceildiv(W+Eps,2)
 if KD*bo*tmax<KN*C*D:return True
 for lo,hi in Ks:
  V=loss(A,B,C,E,lo,hi)
  tmax=min(tmax,ceildiv(max(0,B*B-V),B))
  if KD*bo*tmax<KN*C*D:return True
 return branch(A,B,C,E,L,tmax,bo)

nodes=leaves=maxdepth=0;bad=[]
def visit(A,B,C,E,h):
 global nodes,leaves,maxdepth
 nodes+=1;maxdepth=max(maxdepth,h)
 if safe(A,B,C,E):leaves+=1;return
 if h==limit:bad.append((A,B,C,E));return
 m=(A+B)//2;n=(C+E)//2
 for a,b in [(A,m),(m,B)]:
  for c,e in [(C,n),(n,E)]:visit(a,b,c,e,h+1)
if __name__=='__main__':
 visit(0,D,0,D,0)
 print(D,KN,KD,'nodes',nodes,'leaves',leaves,'depth',maxdepth,'bad',len(bad))
 if bad:
  import collections
  print(collections.Counter((round((r[0]+r[1])/2/D,2),round((r[2]+r[3])/2/D,2)) for r in bad))
  for row in bad[:20]:print([a/D for a in row])
