#!/usr/bin/env python3
"""Finite attainment check using the exact winding certificate."""
from collections import defaultdict
from pathlib import Path
import runpy,sys
D=runpy.run_path(str(Path(__file__).with_name('noninteger-circular-agent8.py')))
f,a,b,S,conv,solve=(D[k] for k in ('f','a','b','S','conv','solve'))
H={
25:[33554432,119570432,210280841,265283804,329061618,425656424,480019259,425656424,329061618,265283804,210280841,119570432,33554432],
26:[67108864,231096320,627490705,1104553055,1688912156,2027868965,2231702519,2027868965,1688912156,1104553055,627490705,231096320,67108864],
30:[1073741824,3068723200,6598109745,11639200600,16509230876,20212599400,22068011494,20212599400,16509230876,11639200600,6598109745,3068723200,1073741824],
44:[17592186044416,30548617592832,70978638697185,88993701932575,141423528322024,146846199120953,177504236985711,146846199120953,141423528322024,88993701932575,70978638697185,30548617592832,17592186044416]}
def div_g(p):
 c=[0]*(12*p+1)
 for i,v in enumerate(H[p]):c[i*p]=v
 lam=[0]*(len(c)-len(f)+1)
 for i in range(len(lam)-1,-1,-1):
  q,r=divmod(c[i+len(f)-1],f[-1]);assert not r
  lam[i]=q
  for j,v in enumerate(f):c[i+j]-=q*v
 assert not any(c)
 return lam
def verify(path):
 C=defaultdict(list)
 for line in Path(path).read_text().splitlines():
  n,*v=map(int,line.split());assert n==len(v)>0 and n<=47 and any(v)
  B=conv(v);assert B==conv(v[::-1]);C[n]+=[(tuple(v),B),(tuple(v[::-1]),B)]
 old={()};trimtotal=0
 for n in range(1,48):
  new=set()
  for w in old:
   for s in S:
    z=w+(s,)
    if n>1 and z[1:] not in old:continue
    if any(b*abs(sum(i*j for i,j in zip(z,v)))>a*B for v,B in C[n]):continue
    new.add(z)
  rounds=0
  if n>1:
   while True:
    P={w[:-1] for w in new};R={w[1:] for w in new};core={w for w in new if w[:-1] in R and w[1:] in P}
    if core==new:break
    new=core;rounds+=1
  trimtotal+=rounds
  old=new;print(n,len(old),rounds,trimtotal,flush=True)
 assert len(old)==228
 P={w[:-1]:w[1:] for w in old};assert len(P)==len(old) and set(P)==set(P.values())
 seen=set();cycles=[]
 for start in sorted(P):
  if start in seen:continue
  q=start;w=[]
  while q not in seen:
   seen.add(q);w.append(q[0]);q=P[q]
  assert q==start
  v=solve(w);m=max(map(abs,v));p=len(w);cycles.append((p,m));lam=div_g(p);norm=sum(H[p]);k=max(range(p),key=lambda j:abs(v[j]));assert all(c>0 for c in H[p]);assert conv(lam)==norm
  dot=sum(x*w[(i+k)%p] for i,x in enumerate(lam));assert abs(dot)==m*norm;assert b*abs(dot)>=a*norm
  print('period',p,'norm',m,'relation len',len(lam)+p-1,'norm l1',norm,'lambda max',max(map(abs,lam)))
 assert len(cycles)==8
 L=max(12*p-11+(p-1) for p,_ in cycles)
 assert trimtotal==676 and L==560
 print('trim rounds',trimtotal,'max relation length',L,'sufficient relation window',2*trimtotal+L+47)
if __name__=='__main__':verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('noninteger-circular-agent8.cuts.txt'))
