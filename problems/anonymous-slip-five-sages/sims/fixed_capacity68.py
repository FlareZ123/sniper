#!/usr/bin/env python3
from itertools import combinations,combinations_with_replacement
H=[(i,j,4-i-j) for i in range(5) for j in range(5-i)]
maxima=[0]*16; witnesses={}; good=[]; supports=0
for x in range(81):
 for y in range(x,81-x):
  z=80-x-y
  if z<y:continue
  M=(x,y,z)
  cap=[min([20]+[M[c]//h[c] for c in range(3) if h[c]]) for h in H]
  sc=sorted(cap,reverse=True)
  for k in range(1,16):
   t=sum(sc[:k])
   if t>maxima[k]:maxima[k]=t;witnesses[k]=M
  if sum(sc[:11])<120:continue
  for J in combinations([i for i in range(15) if cap[i]],11):
   d=sum(cap[i] for i in J)-120
   if d<0:continue
   supports+=1
   tot=[sum(cap[i]*H[i][c] for i in J) for c in range(3)]
   for D in combinations_with_replacement(J,d):
    if any(D.count(i)>=cap[i] for i in set(D)):continue
    if all(tot[c]-sum(H[i][c] for i in D)==6*M[c] for c in range(3)):
     good.append((M,J,D));print('profile',M,[ (H[i],cap[i]-D.count(i)) for i in J])
print('maxima',maxima,'witnesses',witnesses,'supports',supports,'exact profiles',len(good))
assert maxima[10:12]==[115,122] and supports==101 and len(good)==1 and good[0][0]==(22,28,30)
