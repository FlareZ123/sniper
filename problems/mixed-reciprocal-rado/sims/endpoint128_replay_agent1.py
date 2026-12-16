from math import lcm, prod
from heapq import heappop, heappush
from fractions import Fraction
import sys

def prime(p): return p>=2 and all(p%d for d in range(2,int(p**.5)+1))
def groups(n):
 L=lcm(*range(1,n+1)); gs=[]
 for p in reversed(range(2,n+1)):
  if not prime(p): continue
  A=p
  while A*p<=n: A*=p
  assert A*A>n
  d=lcm(*range(1,n//A+1)); c=L//(A*d); iv=pow(c,-1,p)
  H=[10**20]*p; H[0]=0; prev=[None]*p; heap=[(0,0)]
  while heap:
   w,r=heappop(heap)
   if H[r]!=w: continue
   for j in range(1,n//A+1):
    z=w+d//j; t=z%p
    if z<H[t]: H[t]=z; prev[t]=(r,A*j); heappush(heap,(z,t))
  hs=[H[(-r*iv)%p] for r in range(p)]
  gs.append((p,A,d,c,hs,prev))
 return L,gs

def recover(n,R):
 from collections import Counter
 L,gs=groups(n); D=L//prod(p for p,*_ in gs)
 rem=L-R; cnt=Counter()
 for p,A,d,c,H,prev in gs:
  h=H[R%p]; rem-=h*c
  t=h%p
  while t:
   t,x=prev[t];cnt[x]+=1
 if rem<0 or rem%(L//D): return None
 target=rem//(L//D)
 if target<0 or target>=D: return None
 smooth=[x for x in range(2,n+1) if all(x%A for p,A,d,c,H,prev in gs)]
 bit=1; mask=(1<<(target+1))-1
 for x in smooth:
  w=D//x
  while w<=target:
   bit|=bit<<w;bit&=mask;w*=2
 opt=[]
 for p,A,d,c,H,prev in gs:
  B=A//p*d
  if B<=n: continue
  h0=H[R%p]; reach=[None]*(A*d);reach[0]=(-1,-1)
  for h in range(A*d):
   if reach[h] is None: continue
   for j in range(1,n//A+1):
    u=h+d//j
    if u<len(reach) and reach[u] is None: reach[u]=(h,A*j)
  options=[]
  for h in range(h0,A*d,p):
   if reach[h] is not None: options.append(((h-h0)//p*(D//B),h,reach))
  opt.append((p,A,d,H,prev,options))
 hist=[bit]
 for p,A,d,H,prev,options in opt:
  nxt=0
  for sh,*_ in options:
   if sh<=target:nxt|=bit<<sh
  bit=nxt&mask;hist.append(bit)
 if not (bit>>target)&1: return None
 for idx in reversed(range(len(opt))):
  p,A,d,H,prev,options=opt[idx];h0=H[R%p]
  for sh,h,reach in options:
   if sh<=target and (hist[idx]>>(target-sh))&1:
    t=h0%p
    while t:
     t,x=prev[t];cnt[x]-=1
    while h:
     h,x=reach[h];cnt[x]+=1
    target-=sh;break
  else:raise AssertionError
 bits=[1]
 for x in smooth:
  w=D//x;v=bits[-1]
  while w<=target:
   v|=v<<w;v&=(1<<(target+1))-1;w*=2
  bits.append(v)
 assert (bits[-1]>>target)&1
 for i in reversed(range(len(smooth))):
  x=smooth[i];w=D//x
  while not ((bits[i]>>target)&1):
   target-=w;cnt[x]+=1
   assert target>=0
 assert target==0
 assert 1-sum(Fraction(m,x) for x,m in cnt.items())==Fraction(R,L)
 assert all(m>=0 for m in cnt.values())
 return dict(sorted((x,m) for x,m in cnt.items() if m))

def verify():
 from math import gcd
 L,g=groups(127);D=L//prod(p for p,*_ in g)
 old=423984930390627680
 assert L==6676878045498705789701874602220118271269436344024536000
 assert D==1663200 and [(p,A//p*d) for p,A,d,*_ in g if A//p*d>127]==[(17,420),(13,2520)]
 for R,T in [(389602977001678065,42812),(232519083004531730,51519),(334305976883968594,13351),(311459890604321349,55290),(64951883256949302,40277)]:
  rem=L-R-sum(c*H[R%p] for p,A,d,c,H,prev in g)
  assert rem==T*(L//D)
  assert recover(127,R) is None
 witness=recover(127,old);assert witness is not None
 C=Fraction(L,old)
 assert C==Fraction(6235866585450458940613922521029289879444904850,395980493)
 Q=Fraction(128,C);q,p=Q.numerator,Q.denominator
 assert q==25342751552
 assert p==3117933292725229470306961260514644939722452425
 assert 508838393+24833913159==q and p%508838393==p%24833913159==0
 L128,_=groups(128)
 new=Fraction(L128,129*554602518604255993)
 assert new==Fraction(132436443265368430399482768467703652272264912000,709537930687)
 assert Fraction(L128,134*447592912694153968)>new and 7*C/268>new>C/128
 A=[127,109,103,97,83,73,67,59,47,41,31,23,17,11,5,2]
 B=[113,107,101,89,79,71,61,53,43,37,29,19,13,7,3]
 assert sorted(A+B)==sorted(p for p,*_ in g)
 S=1<<60;assert S*5269//10000+S*4731//10000>=S-1
 # Exact check of periodic examples, not a substitute for proof.
 for s in [7,11,19,23,31]:
  assert prime(s) and s%4==3
  for a in range(2,5):
   p=s**a
   for t in range(2,102):
    q=4
    if t%4==0:
     xs=[t*p//4]*t
    elif t%4==1:
     x=(t-1)*p//4;xs=[x]*(t-2)+[2*x,2*x]
    else:
     u=1 if t%4==2 else 2
     v=next(v for v in [s,s*s] if (v*((t-1)//u)+1)%4==0)
     X=(p//v)*u*((v*((t-1)//u)+1)//4);Y=v*X//u
     xs=[X]*(t-1)+[Y]
    assert len(xs)==t and all(4*x>=(t-1)*p for x in xs)
    assert sum(Fraction(1,x) for x in xs)==Fraction(4,p)
 print("PASS five exact infeasibilities, upper witness, split, cutoff and 1500 periodic examples")

if __name__=='__main__':
 if sys.argv[1]=='verify':verify();sys.exit()
 n=int(sys.argv[1]);L,gs=groups(n)
 if len(sys.argv)>2 and sys.argv[2]=='recover':
  for R in map(int,sys.argv[3:]):print(n,R,recover(n,R))
 else:
  print(len(gs))
  for p,A,d,c,H,_ in gs:print(p,A*d,*H)
