#!/usr/bin/env python3
"""Exact closure certificate for the exponent-sixteen BGGH frontier.
Run ExponentSixteen120.py first, saving its output as final28.txt.
Run this program with that file as its argument; paired census inputs go to stdout,
all scalar and occupancy diagnostics to stderr. See proof for the three doubled-list tests.
"""
from ExponentSixteen120 import *
from itertools import product,combinations
from fractions import Fraction
from math import factorial
import sys

def pairs(n,C):
 if C==0:return 0 if n==0 else 10**12
 q,s=divmod(n,C);return C*q*(q-1)//2+s*q

def global_cap(row):
 D,a,b,c,d,m,e=row;M=1<<D;h=2**(a+b+c+d);J=2**(2*(a+b+c)+d);B=J-h
 return pairs(m,M//J)<=B

def cb(row,r,killK,units=(1,)):
 D,a,b,c,d,m,e=row;M=1<<D;h=2**(a+b+c+d);k=h if killK else h//2
 if r==2:return 0
 J=2**(2*(a+b+c)+d);B=J-h
 # Upper bound on |chi(J)| is sufficient for a valid weaker per-class cap.
 t=min(r,2 if killK else 4);p=r//t;C=M//J//p
 if C==0:return extra(row,r,killK,units)
 cc=max([n for n in range(m+1) if pairs(n,C)+pairs(m-n,M//J-C)<=B],default=-1)
 if cc<0:return 0
 # Original residue paired capacities; extra partition into classes mod p (compatible with nested caps).
 w=costs(r,units);c=e*M//(r*k)
 residues=([j for j in range(r) if w[j]] if k==h else [max((j,j+r//2),key=lambda x:w[x]) for j in range(r//2)])
 residues=[j for j in residues if w[j]]
 lim={s:cap(M,M//s,m) for s in (2,4,8,16) if s<=r};cl=[cc]*p
 total=m;ans=SCALE
 for j in sorted(residues,key=lambda j:w[j],reverse=True):
  groups=[s for s in lim if j%s==0];n=min([total,c,cl[j%p]]+[lim[s] for s in groups])
  for s in groups:lim[s]-=n
  cl[j%p]-=n;total-=n;ans=mul_up(ans,power_up(w[j],n))
  if total==0:return min(ans,extra(row,r,killK,units))
 return 0

def test(row):
 if not global_cap(row):return 'global'
 D,a,b,c,d,m,e=row;M=1<<D;Delta=M-min(F(m),M)+1
 maxB=0;t1=t2=0
 for r,killK,N in chartypes(a,b,c,d):
  B=cb(row,r,killK);maxB=max(maxB,B)
  if r<8 or B==0:t1+=N*B;t2+=N*mul_up(B,B);continue
  a1=B;a2=mul_up(B,B)
  for u in range(3,r,2):
   P=cb(row,r,killK,(1,u));sq=isqrt(P*SCALE);sq+=sq*sq<P*SCALE
   a1+=min(B,sq);a2+=min(mul_up(B,B),P)
  t1+=N//(r//2)*a1;t2+=N//(r//2)*a2
 if maxB*(M-1)<SCALE:return 'max'
 if maxB*maxB*(M-Delta)*(M-1)<Delta*SCALE*SCALE:return 'max2'
 if t1<SCALE:return 'mass1'
 if t2*(M-Delta)<Delta*SCALE:return 'mass2'
 return 'remain'



def profiles(m,nmax,maxbins):
 def rec(left,k,bins):
  if k==1:
   if left<=bins:yield (left,)
   return
  for n in range(min(left//k,bins)+1):
   for tail in rec(left-k*n,k-1,bins-n):yield tail+(n,)
 yield from rec(m,nmax,maxbins)

def cap_prof(row,P,previous):
 D,a,b,c,d,m,e=row;M=1<<D;assert e==1
 maxE=-1;alive=[];num=0;ex=0
 # origin cap; any P is cyclic (P=8 or16), excluding its two involutions
 for aa in range(min(P//2-1,cap(M,P,m))+1):
  for prof in profiles(m-aa,P//2,M//P-1):
   if any(max(0,aa-P//J)+sum(max(0,n-P//J)*c for n,c in enumerate(prof,1))>B for J,B in previous.items()):continue
   num+=1
   g0=max([P-1]+[P//J-1+B for J,B in previous.items()])
   occ=[n for n,c in reversed(list(enumerate(prof,1))) for _ in range(c)]
   g=0;used=0;res=occ[:]
   for i,n in enumerate(occ):
    if n==1:break
    g+=n-1;used+=1;res[i]-=2
    if g>=g0:break
   eliminated=False
   if g>=g0:
    # full P extraction, 2 terms lost per chosen bin; virtual copies remain
    z=1+sum(F(sum(x>=i for x in res))-1 for i in range(1,P//2+1))
    q=M//P;B=max(F(aa),P//2)
    if B*q+(P-B)*min(q,z)>=min(F(m),M):eliminated=True
    else:
     # already failed P itself; cannot certify for all lifts
     eliminated=False
    if eliminated:
     res=sorted(res+[aa],reverse=True)
     for Nlog in range(P.bit_length(),D):
      N=1<<Nlog;q=M//N;hmin=1<<ceildiv(Nlog,4)
      C=min(N//hmin,sum(res[:N//P]))
      for J,B0 in previous.items():C=min(C,N//J+B0)
      if C<=0:raise Exception('empty')
      for ap in range(aa,cap(M,N,m)+1):
       z=min(q,Q(m-ap-2*used,C));B=max(F(ap),N-N//hmin)
       if B*q+(N-B)*z<min(F(m),M):eliminated=False;break
      if not eliminated:break
   if eliminated:ex+=1;continue
   E=max(0,aa-1)+sum((n-1)*c for n,c in enumerate(prof,1));maxE=max(maxE,E);alive.append((aa,prof,E))
 return maxE,alive,num,ex



def subspaces(r,k):
 if k==1:
  for x in range(1,1<<r):yield (0,x)
 elif k==2:
  yield from sorted({tuple(sorted((0,x,y,x^y))) for x,y in combinations(range(1,1<<r),2)})

def groupgrades(row):
 D,a,b,c,d,m,e=row
 return (4,)*a+(3,)*b+(2,)*c+(1,)*d



def quotient_soc(row,E):
 gs=groupgrades(row);n=len(E).bit_length()-1
 # dimensions of E intersect 2^j G (coordinates with grade>j)
 logs=[0]
 for j in range(1,5):
  ee=sum(all(not(t>>i&1) or g>j for i,g in enumerate(gs)) for t in E)
  logs.append(sum(min(g,j) for g in gs)+(ee.bit_length()-1)-n)
 ranks=[logs[j]-logs[j-1] for j in range(1,5)]+[0]
 return sum(((1<<(j+1))-1)*(ranks[j]-ranks[j+1]) for j in range(4))

def prof4(row,E):
 D,a,b,c,d,m,e=row;M=1<<D;Delta=M-min(F(m),M)+1
 V=isqrt(max(0,2*m-3-4*Delta));V-=((m-V)&1)
 # If a projected involution exists, avoid its E orbit, forcing A87's
 # N=8 a=3/4. Select one pair inside and another independent outside;
 # remaining projected involution forces same N=8 but too many terms.
 assert all(8*Q(m-ao-2,8)>=M for ao in (3,4))
 C=quotient_soc(row,E);alive=[];num=0;zex=0;dhex=0
 for n4 in range(m//4+1):
  for n3 in range((m-4*n4)//3+1):
   for n2 in range((m-4*n4-3*n3)//2+1):
    n1=m-4*n4-3*n3-2*n2
    if n1+n2+n3+n4>M//(1<<len(groupgrades(row)))-1:continue # origin K coset empty
    for p in range(n2+1):
     for q in range(n2-p+1):
      rr=n2-p-q;vs=(n1+n3+2*(n2-p),n1+n3+2*(n2-q),n1+n3+2*(n2-rr))
      if max(vs)>V:continue
      num+=1
      if 3*n4+2*n3+n2-max(3,p,q,rr)>C:dhex+=1;continue
      # all independent pair choices in distinct E bins; if any gives enough full E-cosets exclude
      bins=[(2,1<<i) for i,cnt in enumerate((p,q,rr)) for _ in range(cnt)]+[(3,7)]*n3+[(4,7)]*n4+[(1,0)]*n1
      good=False
      for i,j in combinations(range(len(bins)),2):
       ni,di=bins[i];nj,dj=bins[j]
       if not di or not dj or (di==dj and di in (1,2,4)):continue
       res=[n-(2 if k in (i,j) else 0) for k,(n,_) in enumerate(bins)]
       z=1+sum(F(sum(x>=v for x in res))-1 for v in range(1,5))
       if z>=M//4-Delta+1:good=True;break
      if good:zex+=1;continue
      alive.append((n1,p,q,rr,n3,n4))
 return num,dhex,zex,alive


def costs_exact():
 ret=[];scale=10**6
 for j in range(16):
  c=C[min(j,16-j)]
  if c==0:ret.append(100*scale);continue
  # -log(c^2) = sum (1-c^2)^k/k, truncate downward.
  x=1-Fraction(c*c,BASE*BASE);v=x;y=Fraction(0)
  for k in range(1,151):y+=v/k;v*=x
  ret.append((y*scale).__floor__())
 return ret

def char_orbits(gs,t):
 r=len(gs);q=[1<<g for g in gs];k=gs.index(t)
 # chi kills canonical t iff its k-th coefficient is even.
 unseen={v for v in product(*(range(n) for n in q)) if v[k]%2==0 and any(v) and max(qi//(x&-x) if x else 1 for x,qi in zip(v,q))>=4}
 reps=[]
 while unseen:
  v=min(unseen);unseen.remove(v);Q=[v];reps.append(v)
  for a in Q:
   for i in range(r):
    for u in (-1,5):
     b=list(a);b[i]=a[i]*u%q[i];b=tuple(b)
     if b in unseen:unseen.remove(b);Q.append(b)
    for j in range(r):
     if i==j:continue
     # primal shear x_i += h*x_j, dual c_j += c_i*h*q_j/q_i
     # if j is t factor and i grade>=t, h must be even times minimal hom.
     f=(1<<max(gs[j]-gs[i],0))*(2 if j==k and gs[i]>=gs[j] else 1)
     b=list(a);b[j]=(a[j]+f*a[i])%q[j];b=tuple(b)
     if b in unseen:unseen.remove(b);Q.append(b)
  # BFS covers inverse because finite group and generator permutation.
 return reps


def cyclic_fourier(row):
 D,a,b,c,d,m,e=row;M=1<<D;Delta=M-min(F(m),M)+1
 B,_,n8,x8=cap_prof(row,8,{4:2,2:0})
 C,L,n16,x16=cap_prof(row,16,{8:B,4:2,2:0})
 def wbound(r,killK,units):
  z=extra(row,r,killK,units)
  if r!=16:return z
  # Primitive character kernel is cyclic of order 16 in C16^2.
  # Rearrangement gives an upper bound without assigning exact paired residues.
  w=sorted((x for j,x in enumerate(costs(r,units)) if j not in (0,8)),reverse=True)
  ans=0
  for aa,prof,E in L:
   occ=sorted((n for n,c in enumerate(prof,1) for _ in range(c)),reverse=True)
   if len(occ)>len(w):continue
   v=SCALE
   for c,n in zip(w,occ):v=mul_up(v,power_up(c,n))
   ans=max(ans,v)
  return min(z,ans)
 t2=0
 for r,killK,N in chartypes(a,b,c,d):
  b0=wbound(r,killK,(1,));a2=mul_up(b0,b0)
  for u in range(3,r,2):a2+=min(mul_up(b0,b0),wbound(r,killK,(1,u)))
  assert N%(r//2)==0;t2+=N//(r//2)*a2
 assert t2*(M-Delta)<Delta*SCALE
 return B,C,len(L),n8,x8,n16,x16

def main(path):
 lines=open(path).read().splitlines();i=lines.index('D a b c d m e')
 R=[tuple(map(int,l.split())) for l in lines[i+1:] if l.strip()]
 assert len(R)==28 and len(set(R))==28
 # Collision-free branches.
 count=Counter();cyclic=[]
 for row in R:
  D,a,b,c,d,m,e=row;M=1<<D;rr=row[:-1]+(1,)
  if m*(1<<(a+b+c+d))>M:count['Kcap']+=1;continue
  if bounds(M,a,b,c,d,m,1,True)!='remain':count['Fourier']+=1;continue
  assert all_lifts(rr,4,6)[0]
  z=test(rr);count[z]+=1
  if z=='remain':cyclic.append(rr)
 assert cyclic==[(8,2,0,0,0,27,1),(8,2,0,0,0,28,1)]
 for rr in cyclic:print('cyclic',rr,cyclic_fourier(rr),file=sys.stderr)
 print('E=1',count,file=sys.stderr)
 # Fourfold actual E: check each possible binary two-dimensional subspace.
 N=U=W=0;ec=Counter()
 for row in R:
  D,a,b,c,d,m,e=row;M=1<<D;h=1<<len(groupgrades(row));Delta=M-min(F(m),M)+1
  if e<4 or m>4*M//h or 12*Delta>2*m+1:continue
  gs=groupgrades(row);soc=sum((1<<g)-1 for g in gs)
  V=isqrt(max(0,2*m-3-4*Delta));V-=(m-V)&1
  for E in subspaces(len(gs),2):
   if V<0 or any((m-V)//2>soc-(1<<(min(gs[j] for j in range(len(gs)) if t>>j&1)-1)) for t in E[1:]):ec['height']+=1;continue
   num,x,y,L=prof4(row,E);assert not L,(row,E,L)
   N+=num;U+=x;W+=y;ec['closed']+=1
 assert N==41378 and U==39174 and W==2204
 print('E=4',N,U,W,ec,file=sys.stderr)
 # Twofold E: canonical involution specified by height of its first nonzero coordinate.
 cases=[];high=[]
 for row in R:
  D,a,b,c,d,m,e=row;M=1<<D;gs=groupgrades(row);h=1<<len(gs);Delta=M-min(F(m),M)+1
  if e<2 or m>2*M//h:continue
  V=isqrt(max(0,2*m-3-4*Delta));V-=(m-V)&1
  for t in sorted(set(gs)):
   C0=sum((1<<g)-1 for g in gs)-(1<<(t-1))
   for v in range(m%2,V+1,2):
    L=(m-v)//2
    if L+v>M//h-1 or L>C0:continue
    # Some single-pair extraction has trivial residual stabilizer.
    if F(L+v-1)+F(L-1)-1>=M//2-Delta+1:continue
    # Maximum signed zero-sum-free length k of doubled auxiliary list.
    k=C0-L;mu=2 if t>=2 else 1;L0=L-(t>=2)
    if L0>k+2*mu*((1<<k)-1):continue
    if D==10:
     # Q=2(G/<t>) = C8^2 in each surviving high family.
     assert gs in ((4,4,1,1),(4,4,2)) and t==gs[-1]
     high.append((k,L0,mu));continue
    cases.append((t,m,v,cap(M,M//2,m),gs))
 assert len(cases)==51 and sorted(high)==[(3,27,2),(4,26,2),(4,27,1)]
 co=costs_exact();x=Fraction(694,1000);assert sum(x**j/factorial(j) for j in range(5))>2
 count=Counter()
 for t,m,v,c,gs in cases:
  D=sum(gs);L=(m-v)//2
  if D==7:
   print(t,m,v,c,len(gs),0,*gs,*([0]*len(gs)),*([0]*16));count[D]+=1
  else:
   assert D in (8,9) and L>D
   for chi in char_orbits(gs,t):print(t,m,v,c,len(gs),694000*D,*gs,*chi,*co);count[D]+=1
 assert count=={7:22,8:126,9:60}
 print('E=2',len(cases),count,'doubled-list tests',sorted(high),file=sys.stderr)

if __name__=='__main__':main(sys.argv[1])
