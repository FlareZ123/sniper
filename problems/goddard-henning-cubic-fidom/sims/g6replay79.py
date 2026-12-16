"""Independent exact enumeration and normalized permutation recurrence.
Every live leaf is still eligible to be a local minimum. Its thresholds
must all be unprocessed. Branch states count processed raw children and
record whether any of them was unblocked. After a successful branch is
processed it disappears. Irrelevant labels are marginalized, not guessed.
"""
from functools import lru_cache
from itertools import permutations, product
from fractions import Fraction
from math import factorial
from collections import Counter
import sys

# Independent generation: choose multiplicity of each *non-singleton*
# mask, in increasing global numerical order; fill deficits by singletons.
# Pair-use restriction makes every non-singleton multiplicity <= 1.
M=[m for m in range(1,64) if m.bit_count()>1 and all((m>>(2*j)&3).bit_count()<=1 for j in range(3))]
V={m:tuple(i for i in range(6) if m>>i&1) for m in M}
P={m:sum(1<<(6*i+j) for i in V[m] for j in V[m] if i<j) for m in M}
def gen():
 def rec(start,rem,used,ls):
  yield tuple(sorted(ls+[1<<i for i in range(6) for _ in range(rem[i])]))
  for k in range(start,len(M)):
   m=M[k]
   if used&P[m] or any(rem[i]==0 for i in V[m]):continue
   rr=list(rem)
   for i in V[m]:rr[i]-=1
   yield from rec(k+1,rr,used|P[m],ls+[m])
 yield from rec(0,[2]*6,0,[])

def reps():
 trans=[]
 for b in permutations(range(3)):
  for s in product(range(2),repeat=3):
   p=[2*b[i//2]+((i%2)^s[i//2]) for i in range(6)]
   trans.append([sum(1<<p[i] for i in range(6) if m>>i&1) for m in range(64)])
 raw=list(gen()); assert len(raw)==len(set(raw))==2038
 return sorted(set(min(tuple(sorted(t[m] for m in a)) for t in trans) for a in raw),key=lambda a:(len(a),a))

# States: live unprocessed depth-one vertices (B), unprocessed depth-two
# vertices (C), still-eligible depth-three vertices (L), unprocessed
# common external thresholds (E); D marks unprocessed blocked children;
# W marks unprocessed branches with an unblocked earlier child.
# Probability is calculated by uniform next token. To keep integers, use
# the count of accepting permutations of *only the relevant tokens*.
# Marginalization of discarded irrelevant tokens preserves the fraction.
def count(pat):
 L=len(pat);n_ext=max(3-m.bit_count() for m in pat)
 ep=tuple((1<<(3-m.bit_count()))-1 for m in pat)
 cl=[sum(1<<j for j,m in enumerate(pat) if m>>i&1) for i in range(6)]
 el=[sum(1<<j for j,e in enumerate(ep) if e>>i&1) for i in range(n_ext)]
 fac=[factorial(i) for i in range(25)]
 cb=[sum(3<<(2*i) for i in range(3) if B>>i&1) for B in range(8)]
 pl=[0]*(1<<L);pe=[0]*(1<<L)
 for Z in range(1,1<<L):
  b=Z&-Z;j=b.bit_length()-1
  pl[Z]=pl[Z^b]|pat[j];pe[Z]=pe[Z^b]|ep[j]
 keep=[sum(1<<j for j,m in enumerate(pat) if m&cb[B]) for B in range(8)]
 def each(x):
  while x:
   b=x&-x;yield b,b.bit_length()-1;x^=b
 def size(B,C,Z,E):return 1+B.bit_count()+C.bit_count()+Z.bit_count()+E.bit_count()
 def f(B,C,Z,E,D,W):
  k=size(B,C,Z,E)
  Z&=keep[B];C&=cb[B]|pl[Z];E&=pe[Z];D&=C;W&=B
  j=size(B,C,Z,E)
  return fac[k]//fac[j]*dp(B,C,Z,E,D,W)
 @lru_cache(None)
 def dp(B,C,Z,E,D,W):
  k=size(B,C,Z,E)
  if not B:return fac[k]
  ans=fac[k-1] # root first
  # first a branch: reject iff <2 raw earlier and no unblocked earlier child
  for b,i in each(B):
   if C&(3<<(2*i)) and not W&b:continue
   ans+=f(B^b,C,Z,E,D,W^ (W&b))
  # first a child: all incident leaves lose eligibility; mark earlier witness
  for b,i in each(C):
   ans+=(fac[k-1]//fac[k-1-(Z&cl[i]).bit_count()])*f(B,C^b,Z&~cl[i],E,D&~b,W|(0 if D&b else (1<<(i//2))&B))
  # first still eligible leaf: block all its unprocessed parents
  for b,i in each(Z):ans+=f(B,C,Z^b,E,D|(pat[i]&C),W)
  # first external threshold: incident leaves lose eligibility
  for b,i in each(E):ans+=(fac[k-1]//fac[k-1-(Z&el[i]).bit_count()])*f(B,C,Z&~el[i],E^b,D,W)
  return ans
 num=f(7,63,(1<<L)-1,(1<<n_ext)-1,0,0)
 den=fac[10+L+n_ext]
 states=dp.cache_info().currsize;dp.cache_clear()
 return num,den,states

if __name__=='__main__':
 pats=reps();assert len(pats)==78
 print('labelled 2038, representatives',len(pats),'distribution',sorted(Counter(map(len,pats)).items()),flush=True)
 start=int(sys.argv[1]) if len(sys.argv)>1 else 0
 end=int(sys.argv[2]) if len(sys.argv)>2 else len(pats)
 vals=[]
 for j in range(start,end):
  a=pats[j];x,y,s=count(a);assert 5*x<2*y
  vals.append((Fraction(x,y),a)); print(j+1,*a,':',x,y,s,flush=True)
 if vals: print('maximum',max(vals),flush=True)
