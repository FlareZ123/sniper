#!/usr/bin/env python3
"""Exact scalar necessary-condition sieve, exponent <=16 BGGH.
Conditional on A11 quotient saturation and A87 involution rigidity.
All coefficient bounds are upward rounded integer powers; no floating point.
"""
from math import isqrt
from functools import lru_cache
from collections import Counter

# magnitude upper bounds ceil(10^6*cos(pi*j/16)), j=0..8
C=(1000000,980786,923880,831470,707107,555571,382684,195091,0)
BASE=10**6
SCALE=10**30

def F(m):return (m+1)**2//4+1

def cap(M,N,m):
 if N==1:return 0
 B=min(N-1,(F(m)-1)//(M//N))
 return max(0,isqrt(4*B-1)-1) if B else -1

def ceildiv(a,b):return (a+b-1)//b

def mul_up(x,y):return ceildiv(x*y,SCALE)
@lru_cache(None)
def power_up(c,n):
 # c is in units SCALE
 result=SCALE
 while n:
  if n&1:result=mul_up(result,c)
  c=mul_up(c,c);n//=2
 return result

def cost_vector(r,units=(1,)):
 v=[]
 for j in range(r):
  a=SCALE
  for u in units:
   x=j*u%r;k=min(x,r-x)*16//r
   a=mul_up(a,C[k]*(SCALE//BASE))
  v.append(a)
 return tuple(v)

@lru_cache(None)
def costs(r,units):return cost_vector(r,units)

def char_bound(M,h,m,e,r,k,units=(1,)):
 """k=|ker chi intersect G[2]|. Max product under relaxed capacities.
 If k=h/2 the two residues in each K-coset share capacity e*M/(r*k).
 Choose the cheaper of paired residues, since divisibility capacities coincide
 except for the forbidden residue r/2.
 Greedy maximizing a positive multiplicative weight is exact for nested caps.
 """
 if r==2:return 0
 w=costs(r,units); c=e*M//(r*k)
 residues=[]
 if k==h:
  residues=[j for j in range(r) if w[j]]
 else:
  assert k*2==h
  residues=[max((j,j+r//2),key=lambda x:w[x]) for j in range(r//2)]
  residues=[j for j in residues if w[j]]
 # Kernel of chi^(r/s) consists of residues divisible by s.
 limits={s:cap(M,M//s,m) for s in (2,4,8,16) if s<=r}
 if min(limits.values())<0:return 0
 total=m;ans=SCALE
 for j in sorted(residues,key=lambda j:w[j],reverse=True):
  groups=[s for s in limits if j%s==0]
  n=min([total,c]+[limits[s] for s in groups])
  if n<0:raise AssertionError((M,h,m,e,r,k,limits,n))
  for s in groups:limits[s]-=n
  total-=n;ans=mul_up(ans,power_up(w[j],n))
  if total==0:return ans
 return 0

def chartypes(a,b,c,d):
 # G = C16^a C8^b C4^c C2^d; trivial on K iff in 2 G^dual
 pre=pre0=1
 for s in range(1,5):
  T=2**(min(s,4)*a+min(s,3)*b+min(s,2)*c+d)
  T0=2**(min(s,3)*a+min(s,2)*b+min(s,1)*c)
  N0=T0-pre0;N=T-pre-N0
  if N0:yield 2**s,True,N0
  if N:yield 2**s,False,N
  pre,pre0=T,T0

def bounds(M,a,b,c,d,m,e,orbit=False):
 h=2**(a+b+c+d);D=M-min(F(m),M)+1
 maxB=0;t1=t2=0
 for r,killK,N in chartypes(a,b,c,d):
  k=h if killK else h//2
  B=char_bound(M,h,m,e,r,k)
  maxB=max(maxB,B)
  if not orbit or r<8 or B==0:
   t1+=N*B;t2+=N*mul_up(B,B);continue
  # Pair product bound with unit a. For the maximum member x, every other
  # orbit member y satisfies y<=x, xy<=P_a, hence y<=sqrt(P_a).
  # The full product inequality for pair is bounded by the same capacity DP.
  a1=B;a2=mul_up(B,B)
  for u in range(3,r,2):
   P=char_bound(M,h,m,e,r,k,(1,u));
   sq=isqrt(P*SCALE);sq+=sq*sq<P*SCALE
   a1+=min(B,sq);a2+=min(mul_up(B,B),P)
  assert N%(r//2)==0
  t1+=N//(r//2)*a1;t2+=N//(r//2)*a2
 # missing point & Parseval
 if maxB*(M-1)<SCALE:return 'max'
 if maxB*maxB*(M-D)*(M-1)<D*SCALE*SCALE:return 'max2'
 if t1<SCALE:return 'mass1'
 if t2*(M-D)<D*SCALE:return 'mass2'
 return 'remain'

def rows():
 for logM in range(4,19):
  M=1<<logM
  for a in range(1,logM//4+1):
   for b in range((logM-4*a)//3+1):
    for c in range((logM-4*a-3*b)//2+1):
     d=logM-4*a-3*b-2*c
     h=2**(a+b+c+d)
     for m in range(1,isqrt(4*M)+1):
      if F(m-1)>=M or F(m)<=M//2+1:continue
      D=M-min(F(m),M)+1
      if D*h>M:continue
      if m>M-h:continue
      if M<100:e=h # no A87 structure for small groups, use trivial cap
      elif 12*D<=2*m+1:e=min(4,h)
      elif 4*D<=2*m-3:e=min(2,h)
      else:e=1
      # New missing-fiber signed-pair lemma: every t-direction has at most
      # Davenport(G/<t>)-1 disjoint pairs, <=sum(2^s-1)-min(2^(s-1)).
      soc=15*a+7*b+3*c+d
      loss=1 if d else 2 if c else 4 if b else 8
      if M>=100 and e>1:
       if (max(0,m-2*(soc-loss)))**2+4*D>2*m-3:e=1
      if m*h>e*M:continue
      yield (logM,a,b,c,d,m,e)

def cos_certificate():
 # Recursively bracket cos(j*pi/2^n) using the positive half-angle
 # square root on [0,pi/2]. Integer rational bounds at scale 10^18.
 T=10**18
 def rootlo(n): return isqrt(n*T)
 def roothi(n):
  z=isqrt(n*T);return z+(z*z<n*T)
 vals=[(T,T),(0,0)]
 for _ in range(3):
  # from cos(j*pi/2^n) on first quadrant to half-angle grid
  # even indices exact reuse, odd indices use half-angle with reflection
  old=vals;L=len(old)-1;vals=[]
  for j in range(2*L+1):
   if j%2==0:vals.append(old[j//2]);continue
   if j<=L:lo,hi=old[j]
   else:lo,hi=-old[2*L-j][1],-old[2*L-j][0]
   vals.append((rootlo((T+lo)//2),roothi(ceildiv(T+hi,2))))
 assert len(vals)==9
 assert all(hi*BASE<=c*T for (_,hi),c in zip(vals,C))
 # General unbounded cutoff, two residue classes of D modulo two.
 for D in (19,20):
  m=(1<<((D+1)//2))-1;n=3*m//4
  assert (1<<D)*981**n<1000**n
 assert C[2]*1000**2<BASE*981**2
 assert C[1]*1000<BASE*981

def gradcap(row):
 D,a,b,c,d,m,e=row;M=1<<D;r=a+b+c+d
 # A_h bounds elements in the inverse image of a binary h-space.
 A=[cap(M,M//(1<<(r-i)),m) for i in range(r)]
 grades=(d,c,b,a)
 for split in range(4):
  low=sum(grades[:split]);high=r-low
  if high==0:continue
  soc=sum((2**(j+1)-1)*grades[j] for j in range(split))
  loss=(high+1)*soc
  if soc and loss>=m-A[-1]:continue
  if all(m-A[low+i]-loss>14*((1<<(high-i))-1) for i in range(high)):
   return True
 return False

def carrycap(row):
 D,a,b,c,d,m,e=row;M=1<<D;r=a+b+c+d
 L=m-cap(M,M//2,m)
 for rj in (r,a+b+c,a+b,a):
  if rj==0:break
  if L<=0:return False
  L=ceildiv(L-rj-(1<<(rj-1)),2)
 return True

def highsplit(row):
 D,a,b,c,d,m,e=row;M=1<<D;r=a+b+c+d
 if a!=1:return False
 A=[cap(M,M//(1<<(r-i)),m) for i in range(r)]
 # If at least one high direction has eight copies, reserve its eighth
 # power, then saturate the first three binary grades with carry bases.
 # Otherwise high count <=7*2^(r-1), and use a pure-low flag.
 L=m-A[-1]-8
 carry=True
 for rj in (r,a+b+c,a+b):
  if L<=0:carry=False;break
  L=ceildiv(L-rj-(1<<(rj-1)),2)
 u_max=7*(1<<(r-1))
 purelow=(m-A[-1]>=15 and all(m-u_max-A[i]>6*((1<<(r-1-i))-1) for i in range(r-1)))
 return carry and purelow

def Q(c,C):
 c=max(0,c);q,s=divmod(c,C)
 return 1+(C-s)*(F(q)-1)+s*(F(q+1)-1)

def all_lifts(row,P,loss,previous={}):
 D,a,b,c,d,m,e=row;M=1<<D
 # require E=1 for elementary occupancy
 for logN in range(P.bit_length()-1,D):
  N=1<<logN;q=M//N
  hmin=1<<ceildiv(logN,4)
  C=e*N//hmin
  for J,ej in previous.items():
   if J<=N and N%J==0:C=min(C,N//J+ej)
  for aa in range(cap(M,N,m)+1):
   z=min(q,Q(m-aa-loss,C))
   B=max(F(aa),N-N//hmin)
   if B*q+(N-B)*z<min(F(m),M):return False,(N,aa,C,z,B)
 return True,None


def kernel_subgroups(row,r,killK):
 D,a,b,c,d,m,e=row;M=1<<D
 # kernel contains G[4] intersect H; size at least |G[4]| / min(4,r),
 # sharper using actual chi restriction possible, but this lower bound suffices.
 h=1<<(a+b+c+d); k=h if killK else h//2
 Z=1<<(2*(a+b+c)+d)
 # chi on G[4] of order <=4, <=2 if kills K. Also <=r.
 div=min(r,2 if killK else 4)
 z=Z//div
 # G[4] intersect H contains H0=K intersect H, choose all subgroup sizes 2^s>=k.
 assert z>=k
 return [(Q,Q-k) for Q in (k*(1<<j) for j in range((z//k).bit_length())) if Q>k]

def reduced_bound(M,m,r,Q,B,units):
 w=costs(r,units); c=M//(r*Q)
 limits={s:cap(M,M//s,m) for s in (2,4,8,16) if s<=r}
 total=max(0,m-B);ans=SCALE
 for j in sorted((j for j in range(r) if w[j]),key=lambda j:w[j],reverse=True):
  groups=[s for s in limits if j%s==0]
  n=min([total,c]+[limits[s] for s in groups])
  for s in groups:limits[s]-=n
  total-=n;ans=mul_up(ans,power_up(w[j],n))
  if total==0:return ans
 return 0

def extra(row,r,killK,units=(1,)):
 D,a,b,c,d,m,e=row;M=1<<D;h=1<<(a+b+c+d);k=h if killK else h//2
 v=char_bound(M,h,m,e,r,k,units)
 if e==1 and r>2:
  for Q,B in kernel_subgroups(row,r,killK):v=min(v,reduced_bound(M,m,r,Q,B,units))
 return v

def collision_fourier(row):
 D,a,b,c,d,m,e=row;M=1<<D;Delta=M-min(F(m),M)+1
 maxB=0;t1=t2=0
 for r,killK,N in chartypes(a,b,c,d):
  B=extra(row,r,killK);maxB=max(maxB,B)
  if r<8 or B==0:t1+=N*B;t2+=N*mul_up(B,B);continue
  a1=B;a2=mul_up(B,B)
  for u in range(3,r,2):
   P=extra(row,r,killK,(1,u));sq=isqrt(P*SCALE);sq+=sq*sq<P*SCALE
   a1+=min(B,sq);a2+=min(mul_up(B,B),P)
  t1+=N//(r//2)*a1;t2+=N//(r//2)*a2
 if maxB*(M-1)<SCALE:return 'max'
 if maxB*maxB*(M-Delta)*(M-1)<Delta*SCALE*SCALE:return 'max2'
 if t1<SCALE:return 'mass1'
 if t2*(M-Delta)<Delta*SCALE:return 'mass2'
 return 'remain'


def main():
 cos_certificate()
 count=Counter();remain=[]
 for row in rows():
  logM,a,b,c,d,m,e=row
  s=bounds(1<<logM,a,b,c,d,m,e,False);count[s]+=1
  if s=='remain':
   s=bounds(1<<logM,a,b,c,d,m,e,True);count['orb_'+s]+=1
   if s=='remain':
    if gradcap(row):count['graded']+=1
    elif carrycap(row):count['carry']+=1
    elif highsplit(row):count['highsplit']+=1
    else:
     if e==1:
      assert all_lifts(row,4,6)[0]
     z=collision_fourier(row)
     if z!='remain':count['collision_'+z]+=1
     elif logM<=6:count['small_census']+=1
     else:remain.append(row)
 assert len(remain)==28
 print(dict(count));print('remain',len(remain),'groups',len(set(x[1:5] for x in remain)))
 for logM in range(4,19):
  v=[x for x in remain if x[0]==logM];print(logM,len(v),'groups',len(set(x[1:5] for x in v)), 'm', min((x[5] for x in v),default=0),max((x[5] for x in v),default=0))
 print('D a b c d m e')
 for row in remain:print(*row)
if __name__=='__main__':main()
