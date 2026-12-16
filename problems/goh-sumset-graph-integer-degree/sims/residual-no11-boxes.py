import math,sys,functools
KN=int(sys.argv[1]) if len(sys.argv)>1 else 69
KD=int(sys.argv[2]) if len(sys.argv)>2 else 1000
limit=int(sys.argv[3]) if len(sys.argv)>3 else 15
Mmax=int(sys.argv[4]) if len(sys.argv)>4 else 100
Ms=[m for m in range(1,Mmax+1) if m%4 and math.gcd(m,1155)==1]
D=math.lcm(2**limit,2000,*Ms)
Eps=D//2000
Ks=[(D*i//100-Eps,D*i//100) for i in [3,4,5,6,7,8,9,10,11,12]]
PShift=D//13 + (D*23)//1000
ceildiv=lambda a,b: -((-a)//b)
@functools.lru_cache(None)
def K(m,a,b):return min((ceildiv(a,j)+ceildiv(b,j)-1)*j for j in range(1,m+1) if m%j==0)
@functools.lru_cache(None)
def diffLB(A):
 return max(A,min([max(0,2*A-ceildiv(D,Mmax+1))]+[(2*ceildiv(A*m,D)-1)*(D//m) for m in Ms if A>0]))
# C+C loss (as in first certificate, not using fiber filters)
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
  # for small k only; structural J<=D/(Mmax+1), use weaker T>=k(2c-j)
  V=min(V,lo*max(0,2*A+C-D-ceildiv(D,Mmax+1)))
 return V
# Normalized lower truncated average. Optional structural graph filters.
def avg(V0,V1,W0,W1,lo,hi,g,mode=0,other=0):
 base=max(0,V0+W0-ceildiv(4*hi,3))
 ans=base
 if lo<ceildiv(D,Mmax+1):
  tail=ceildiv(D,Mmax+1)
  wlo=max(0,W0-hi)
  Dcore=max(wlo,min(max(0,2*wlo-D//13),D//2))
  # in a mixed structural popular core k>g, the quotient difference
  # packing excludes the entire large-index tail under this bound.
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

def branch(A,B,C,E,L,tmax,bmax,over,blow=0,depth=0):
 if bmax<=0 or tmax<=0:return True
 need=KN*C*D
 W=E-A;U=D-C
 for _ in range(3):
  if KD*bmax*tmax<need:return True
  blo=max(blow,need//(KD*tmax));tlo=need//(KD*bmax)
  if not over:break
  # Overlap b+t<=W: root bounds, tightened by b+t upper.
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
 # Improve C+C lower with symmetric core exclusions. Also test popular lower vs maximum g.
 for lo,hi in Ks:
  if hi>A:continue
  val=avg(A,B,A,B,lo,hi,g,3,blo)
  # T-kU lower >=lo*max(0,val-U)
  if lo*max(0,val-U)>B*g:return True
 # If high degree forces D and E disjoint, use full support packing.
 if 3*tlo>U+B:
  # adaptive k=ceil(2gq/D), or fixed k fractions, all valid.
  choices=[(max(2*Eps,2*g),max(2*Eps,2*g)+Eps),(max(2*Eps,g),max(2*Eps,g)+Eps)]
  choices += [(D*i//1000-Eps,D*i//1000) for i in [10,15,20,25,30,35,40,45,50,60,70,80,90,100,120,150,180,200]]
  for lo,hi in choices:
   if lo<=0 or lo<g or hi>min(A,blo):continue
   val=avg(blo,bmax,A,B,lo,hi,g,1)
   if 2*val*lo>max(lo,2*g)*(D-L):return True
 # Additional general weighted packing, only if not resolved.
 for ll,lh in [(D*i//1000-Eps,D*i//1000) for i in [25,30,35,40,45,50,55,60,65,70,75,80,90,100,120,140,160,180,200,220]]:
  if ll<=g or lh>A:continue
  Dval=avg(A,B,A,B,ll,lh,g,2,blo)
  # k=q ceil normalized sufficient bound based on l upper
  k0=max(2*Eps,g,ceildiv(2*g*(lh-g),lh))
  for lo,hi in [(k0,k0+Eps),(max(2*Eps,2*g),max(2*Eps,2*g)+Eps)]:
   if lo<g or hi>min(A,blo):continue
   if 2*g*(lh-g)>lh*lo:continue
   EVal=avg(blo,bmax,A,B,lo,hi,g,1)
   if ll*Dval+2*(ll-g)*EVal>ll*D:return True
 # Split beta only when x,z are already fairly localized; a single
 # interval is insufficient near equality because beta and y correlate.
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
 bo=ceildiv(W+Eps,2);bd=min(bo,ceildiv(W+PShift,3))
 if KD*bo*tmax<KN*C*D:return True
 for lo,hi in Ks:
  V=loss(A,B,C,E,lo,hi)
  tmax=min(tmax,ceildiv(max(0,B*B-V),B))
  if KD*bo*tmax<KN*C*D:return True
 return branch(A,B,C,E,L,tmax,bo,True) and branch(A,B,C,E,L,tmax,bd,False)

nodes=leaves=maxdepth=0;bad=[]
def visit(A,B,C,E,h):
 global nodes,leaves,maxdepth
 nodes+=1;maxdepth=max(maxdepth,h)
 if safe(A,B,C,E):leaves+=1;return
 if h==limit:bad.append((A,B,C,E));return
 m=(A+B)//2;n=(C+E)//2
 for a,b in [(A,m),(m,B)]:
  for c,e in [(C,n),(n,E)]:visit(a,b,c,e,h+1)
visit(0,D,0,D,0)
print(D,KN,KD,'nodes',nodes,'leaves',leaves,'depth',maxdepth,'bad',len(bad))
if bad:
 import collections
 print(collections.Counter((round((r[0]+r[1])/2/D,2),round((r[2]+r[3])/2/D,2)) for r in bad))
 for row in bad[:20]:print([a/D for a in row])
