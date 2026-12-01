import random
from collections import Counter

def run(n,samples):
 A=[x for x in range(1<<n) if x.bit_count()%2==0];B=[x for x in range(1<<n) if x.bit_count()%2]
 adj={x:[x^(1<<i) for i in range(n)] for x in A+B}
 def check(Z):
  h={x:sum(y in Z for y in adj[x]) for x in A}
  S={x for x in A if h[x]%2==0}
  k={y:sum(x in S for x in adj[y]) for y in B}
  assert all((k[y]%2==0)==(y in Z) for y in B)
  for C,degree,opdeg in [(Z,k,h),(S,h,k)]:
   R=Counter((sum(opdeg[x]>=2 for x in adj[y]),degree[y]) for y in C)
   charge=sum((n-v)//2 for v in degree.values() if v>=3 and v%2)
   G=sum((3*((r-k)//3)+((r-k)%3)//2)*c for (r,k),c in R.items() if k>0)
   assert 3*R[0,0]+2*R[3,0] <=3*charge+2*G
 if n==5:
  for mask in range(1<<len(B)):
   check({y for i,y in enumerate(B) if mask>>i&1})
  print('all Q5',1<<len(B),flush=True)
 rng=random.Random(3501+n)
 for i in range(samples):
  p=rng.choice([.01,.03,.05,.08,.1,.15,.25,.5,.75,.9,.99])
  Z={x for x in B if rng.random()<p};check(Z)
 print('random',n,samples,flush=True)
run(5,0);run(11,1000)
