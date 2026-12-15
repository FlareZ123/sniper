import json
from core240 import *
from collections import Counter
S0=[(tuple(S),tuple(map(tuple,cc))) for S,cc in json.load(open('a240-survivors.json'))]
_,cores,_=enumerate_cores()
kept=[]
for i,(weights,edges,slots,cuts) in enumerate(cores.values()):
 for S,cc in S0:
  if cc!=cuts:continue
  _,tail=get_cuts(weights,edges,slots)
  coeff=[]
  for C in tail:
   m=sum(weights[j] for j in C)+A*sum(slots[k] in C for k in (0,1,2))
   v=tuple(int(j in C) for j in slots)
   coeff.append((m+121*(v[0]+v[3]),v[1],v[2],v[4]))
  ok=[]
  for y in range(2,118):
   for z in range(2,120-y):
    w=121-y-z
    if w<2:continue
    if any((m+a*y+b*z+c*w)%242==0 for m,a,b,c in coeff):continue
    ok.append((y,z))
  if ok:kept.append((S,weights,edges,slots,cuts,len(ok)))
print('kept',len(kept),'total weight rows',sum(x[-1] for x in kept))
for k,x in enumerate(kept):print(k,x)
json.dump(kept,open('a240-cores.json','w'))
