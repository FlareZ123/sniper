"""Exact rational diagnostics for renewal likelihood rigidity; not a proof of UD entropy."""
from fractions import Fraction as Q
from itertools import product
import random
from math import log,sqrt

def ud(C):
 C=set(C); S={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)};seen=set()
 while S:
  if '' in S or S&C:return False
  k=frozenset(S)
  if k in seen:return True
  seen.add(k)
  S={x[len(y):] for x in S for y in C if x.startswith(y)}|{y[len(x):] for x in S for y in C if y.startswith(x)}
 return True

def mass(w,p):return p**w.count('a')*(1-p)**w.count('b')
def likelihood(w,p,t):return (t/p)**w.count('a')*((1-t)/(1-p))**w.count('b')

def renewal(C,p,t,N):
 weights=[mass(w,p) for w in C];F=sum(weights,Q(0));Ft=sum((mass(w,t) for w in C),Q(0));theta=[x/F for x in weights];ell=sum((x*len(w) for x,w in zip(theta,C)),Q(0));f=Ft/F
 rr=max(t/p,(1-t)/(1-p));assert rr>=1
 U=sum((x*sum((likelihood(w[j:j+k],p,t) for j in range(len(w)) for k in range(1,len(w)-j+1)),Q(0)) for x,w in zip(theta,C)),Q(0))/ell
 V=sum((x*sum((likelihood(w[j:],p,t) for j in range(len(w))),Q(0)) for x,w in zip(theta,C)),Q(0))/ell
 W=sum((x*sum((likelihood(w[:k],p,t) for k in range(1,len(w)+1)),Q(0)) for x,w in zip(theta,C)),Q(0))
 M=sum((x*len(w)**2*rr**len(w) for x,w in zip(theta,C)),Q(0));assert U<=M and V<=M and W<=M
 B=[Q(1)];Z=[Q(1)]
 for n in range(1,N+1):
  B.append(sum((x*likelihood(w[:n],p,t)*(B[n-len(w)] if n>len(w) else 1) for x,w in zip(theta,C)),Q(0)))
  Z.append(sum((x*sum((likelihood(w[j:j+n],p,t)*(B[n-len(w)+j] if n>len(w)-j else 1) for j in range(len(w))),Q(0)) for x,w in zip(theta,C)),Q(0))/ell)
 if f<1:
  # The exact finite-sum identities: only missing renewal tails separate
  # the partial sums from U+V W/(1-f).
  assert sum(B[1:])<=W/(1-f)
  assert sum(Z[1:])<=U+V*W/(1-f)
  if N>=max(map(len,C)):
   assert sum(B[1:])==W+sum((x*likelihood(w,p,t)*sum(B[1:N-len(w)+1]) for x,w in zip(theta,C)),Q(0))
   assert sum(Z[1:])==U+sum((x*sum((likelihood(w[j:],p,t)*sum(B[1:N-len(w)+j+1]) for j in range(len(w))),Q(0)) for x,w in zip(theta,C)),Q(0))/ell
 if F==1:
  assert all(z==1 for z in Z)
 else:
  eps=-log(float(F))
  for n,z in enumerate(Z[1:],1):
   bound=float(rr**n)*sqrt(n*eps/(2*float(ell)))
   assert abs(float(z)-1)<=bound+1e-10
 return f<1

def abel(ns,q):
 p=1-q;N=[];t=0
 for n in ns:t+=n;N.append(t)
 k=len(ns)-1
 assert p*sum((n*q**i for i,n in enumerate(N)),Q(0))==sum((n*q**i for i,n in enumerate(ns)),Q(0))-N[-1]*q**(k+1)
 # Infinite cumulative tail N[-1] restores the finite point sum exactly.
 assert p**2*sum((n*q**i for i,n in enumerate(N)),Q(0))+p*N[-1]*q**(k+1)==p*sum((n*q**i for i,n in enumerate(ns)),Q(0))

def main():
 rng=random.Random(33);codes=0;strict=0;ab=0
 pool=[''.join(x) for k in range(1,6) for x in product('ab',repeat=k)]
 for _ in range(400):
  C=rng.sample(pool,rng.randrange(1,7))
  if not ud(C):continue
  p=rng.choice([Q(1,3),Q(1,2),Q(2,3)]);t=p+rng.choice([Q(-1,15),Q(-1,30),Q(1,30),Q(1,15)])
  strict+=renewal(C,p,t,22);codes+=1
 for C in [['a','b'],['a','ba','bb'],['aa','ab','ba','bb'],['a','abb','b','ba']]:
  if ud(C) and sum(mass(w,Q(2,3)) for w in C)==1:
   for p in [Q(1,3),Q(2,3)]:
    for t in [Q(1,4),Q(1,2),Q(3,4)]:renewal(C,p,t,20);codes+=1
 for _ in range(2000):
  ns=[rng.randrange(10) for _ in range(rng.randrange(1,30))];q=Q(rng.randrange(1,20),20);abel(ns,q);ab+=1
 print('PASS',codes,'renewal diagnostics;',strict,'strict-likelihood cases;',ab,'exact Abel identities')
if __name__=='__main__':main()
