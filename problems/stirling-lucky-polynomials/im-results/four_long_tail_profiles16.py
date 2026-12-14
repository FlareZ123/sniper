#!/usr/bin/env python3
"""Exact J4 tail-profile cutoff and charge constants; no history enumeration."""
from fractions import Fraction as F
from math import factorial
import argparse,json

def partitions(n,lo=1):
 if not n:yield ();return
 for k in range(lo,n+1):
  for p in partitions(n-k,k):yield(k,)+p

def falling(n,k):return factorial(n)//factorial(n-k) if 0<=k<=n else 0

def envelope(parts):
 coeff=[F(1)]+[F(0)]*4
 for d in parts:
  k=d+1;local=[]
  for s in range(5):
   if s>d:local.append(F(0));continue
   a,b=divmod(k-s,s+1)
   local.append(F(1,factorial(s)*factorial(a)**(s+1-b)*factorial(a+1)**b))
  coeff=[sum((coeff[i]*local[j-i] for i in range(j+1)),F(0)) for j in range(5)]
 return 24*coeff[4]

if not __debug__:raise RuntimeError('Assertions must be enabled.')
rows=[];checked=0
for D in range(6,11):
 for ds in partitions(D):
  checked+=1;cap=envelope(ds)
  if cap>75:rows.append({'D':D,'chains':[d+1 for d in ds],'cap':str(cap)})
assert checked==120
size3={}
for C in (5,6,7):
 vals=[]
 for q in range(5):
  vals.append(F(falling(C,4),2**(C-4)*6)+F(falling(C,3),2**(C-3))*(4-F(q,2))+F(falling(C,2),2**(C-2))*q*(4-q))
 size3[C]=[str(x) for x in vals]
 assert max(vals)<=75
for r in rows:
 assert all(k==2 for k in r['chains']) or sorted(r['chains']) in [[2]*C+[3] for C in (5,6,7)]
size2=[]
for C in range(6,11):
 K=F(falling(C,4),2**(C-4));odd=K*F(C+8,3*C);even=K*F(C-4,C)
 assert odd<=75 and even<=75
 size2.append({'C':C,'raw':str(K),'inherited_odd':str(odd),'no_inherited_odd':str(even)})
assert F(falling(5,4),2**(5-4))<=75
assert F(falling(11,4),2**(11-4))<=75
out={'checked_tail_partitions':checked,'above75':rows,'size3_coupled_by_q':size3,'size2_charges':size2,'PASS':True}
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--output',default='four_long_tail_profiles16.json')
args=parser.parse_args()
with open(args.output,'w') as stream:json.dump(out,stream,indent=2);stream.write('\n')
print(json.dumps(out))
