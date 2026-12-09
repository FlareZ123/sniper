"""Prove that every small-order nonjoin with b4>=B has e>=L[n]."""
from a4_degree_certificate_agent78 import *
L=[0,0,0,0,0,0,0,0,16,22,27,34,42,49,59,69,78,90,102,114,128]
assert len(L)==21
for n in range(4,21):assert L[n-1]<=L[n]-2*L[n]//n
count=0;least=None
for n in range(8,21):
 c=0;gap=None
 for e,a,dm in cases(n):
  if e>=L[n]:continue
  data=model(n,e,a,dm);ls,ns=find_certificate(data,B(n));g=B(n)-verify(data,ls,ns)
  assert g>0,(n,e,a,dm,g)
  c+=1;gap=g if gap is None else min(gap,g)
 count+=c
 if gap is not None:least=gap if least is None else min(least,gap)
 print(n,L[n],c,'minimum gap',float(gap) if gap is not None else 'scalar')
print('PASS',count,'exact rational small-order density certificates; least gap',least)
