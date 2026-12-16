"""Independent exact minimum-defect envelope diagnostic for q9 (all E<=5).
For a general q, run the exact E5 reduced-representative classification.
No finite-power truncation; ordinary membership is tested against every
nonnegative ordinary slack and reduced count of the matching residue at q9.
"""
from itertools import product
from collections import defaultdict
import sys

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(s,u):return tuple(s*x for x in u)
def le(a,b):return all(x<=y for x,y in zip(a,b))
def sums(n,t):
 if n==1:yield (t,);return
 for x in range(t+1):
  for y in sums(n-1,t-x):yield (x,)+y

def literal18():
 D=18; U=(0,1,8,9); V=(8,9,0,1)
 def res(a):return tuple(x%D for x in a)
 H=defaultdict(list)
 for i,j in product(range(D),repeat=2):
  if i>=9 and j>=9:continue
  h=add(mul(i,U),mul(j,V));H[res(h)].append((i,j,h))
 assert len(H)==162 and max(i+j for S in H.values() for i,j,h in S)==25
 for E in range(6):
  req=[defaultdict(list) for _ in range(4)]
  for i in range(4):
   for s in sums(3,E):
    w=s[:i]+(-1,)+s[i:]
    for r,S in H.items():
     for a,b,h in S:req[i][res(add(h,w))].append(add(h,w))
  common=set.intersection(*(set(x) for x in req))
  if E<5:assert not common;continue
  assert len(common)==162
  onsets=[];choices=0
  for r in sorted(common):
   for p in product(*(req[i][r] for i in range(4))):
    A=tuple(max(x[j] for x in p) for j in range(4))
    assert min(A)>=0 and (sum(A)+1-E)%D==0
    k=(sum(A)+1-E)//D;choices+=1
    if any(le(h,tuple(x-y for x,y in zip(A,z)))
      for z in sums(4,E-1)
      for a,b,h in H.get(res(tuple(x-y for x,y in zip(A,z))),[])):continue
    onsets.append((k,A))
  assert len(onsets)==4 and min(onsets)==(27,(111,134,111,134))
  assert sorted(k for k,A in onsets)==[27,28,28,29]
  print("d18 literal envelopes",choices,"nonmembers",sorted(onsets))

def family(q):
 assert q>=7 and q%2
 d=2*q
 def F(a,b):return ((q-1)*b,a+q*b,(q-1)*a,q*a+b)
 def reps(a,b):
  a%=d;b%=d;i=a%q;j=b%q
  if (a//q+b//q)%2==0:return [(i,j)]
  return [(i+q,j),(i,j+q)]
 delta=[(-2,0,0,2),(0,-2,2,0),(0,2,-2,0),(2,0,0,-2)]
 good=[]
 for i,j,z in product(range(q),range(q),range(2)):
  a=i+z*q;b=j;R=reps(a,b)
  for C in product(reps(a,b-2),reps(a+2,b),reps(a-2,b),reps(a,b+2)):
   B=tuple(max(F(*c)[j]+e[j] for c,e in zip(C,delta)) for j in range(4))
   if any(le(F(*c),B) for c in R):continue
   assert sum(B)%d==0
   A=add(B,(1,1,1,1));good.append((sum(B)//d,A))
   assert all(any(B[k]<F(*c)[k] for k in range(4) if k!=l) for l in range(4) for c in R)
 assert len(good)==4
 expected=(2*q*q-6*q+3,2*q*q-3*q-1)*2
 assert min(good)==(4*q-9,expected)
 assert sorted(k for k,A in good)==[4*q-9,4*q-8,4*q-8,4*q-7]
 print("q",q,"R",3*q-2,"vstab",4*q-9,"first",expected)

if __name__=="__main__":
 literal18()
 for q in range(7,int(sys.argv[1]) if len(sys.argv)>1 else 50,2):family(q)
