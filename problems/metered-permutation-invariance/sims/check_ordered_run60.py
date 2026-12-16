#!/usr/bin/env python3
# Literal FIFO cross-check of the ordered-run projection and exact signed rows.
from itertools import permutations
from collections import defaultdict
from subprocess import check_output
import sys,os,math
CAP=32760
exe=sys.argv[1]
env=dict(os.environ,OMP_NUM_THREADS='2')
configs=states=literal=0
for n in range(2,8):
 for t in range(1,min(4,n-1)+1):
  allq=[list(permutations(range(n),p)) for p in range(t+1)]
  for q in range(1,n-t+1):
   for K in sorted(set([0,1,min(2,t),t])):
    def key(Q):
     p=len(Q);age={j:i for i,j in enumerate(Q)};r=0;run0=[];labels={}
     for j in range(n):
      if j not in age:r+=1;continue
      a=age[j];labels[a]=min(r,q)
      if r==0:run0.append(a)
     M=sum(1<<a for a in run0);pref=tuple(run0[:K]);code=0;place=1
     for a in range(p):
      if not(M>>a&1):code+=(labels[a]-1)*place;place*=q
     return (p,M,pref,code)
    Qs=[Q for a in allq for Q in a];groups=defaultdict(list)
    for Q in Qs:groups[key(Q)].append(Q)
    keys=sorted(groups);idx={k:i for i,k in enumerate(keys)}
    # Compare every output for one arbitrary signed input as well as hazard init.
    sign=1 if (n+t+q+K)%2 else -1;A=7;D=5
    out=check_output([exe,str(n),str(t),str(q),str(K),str(sign),str(A),str(D),'1'],env=env,text=True).splitlines()
    assert len(out)==4,(n,t,q,K,out[:1]);init,rnd,got=[list(map(int,l.split())) for l in out[1:]]
    assert len(keys)==len(init)==len(rnd)==len(got),(n,t,q,K,len(keys),len(init))
    scale=max(1,A,abs(A-D*t))
    want=[CAP*sign*(A-D*k[1].bit_count())//scale for k in keys];assert init==want,(n,t,q,K,'init')
    want=[]
    for k in keys:
     low=10**100
     for Q in groups[k]:
      occupied=set(Q);z=0
      for pref in range(n):
       j=pref
       while j>=0 and j in occupied:j-=1
       if j>=0:
        N=(Q[1:] if len(Q)==t else Q)+(j,)
        z+=rnd[idx[key(N)]]
      low=min(low,z//n)
     want.append(low)
    if want!=got:
     i=next(i for i,(a,b) in enumerate(zip(want,got)) if a!=b);raise AssertionError((n,t,q,K,keys[i],groups[keys[i]],want[i],got[i]))
    configs+=1;states+=len(keys);literal+=len(Qs)
print('PASS configurations',configs,'projected rows',states,'literal queues',literal)
