"""Independent strengthened rank-six replay.
The compact model projects graphical cut variables onto (a,b,u),
discarding only rows whose coefficients differ inside a fiber.
Every retained row is therefore necessary; no floating LP result is accepted.
"""
from pathlib import Path
import sys
from collections import defaultdict
sys.path.insert(0,str(Path(__file__).with_name("rank-six-agent30")))
from strength import *
from certify import structural
from fractions import Fraction as Q
import hashlib

# Exact dependency pin.
PINS={"certify.py":"0b82cc1336345176da1334bce4152808735160be",
"gaps.py":"a583a2eb4d3ad6f40c706450c099426f520636b5",
"global_lp.py":"2c11815362ffe7faa945278d05ecf1759eeb81dd",
"mixed.py":"061be9ad3e88f91bb746b2e78039591c0c245f75",
"profiles.py":"23c6a4d62d637e5dd3179cd1a38380f6ef4c96a2",
"shadow_lift.py":"b3124431a815525568a1a1994b84fb8174899825",
"strength.py":"73bae98d860633c85fedaf9a6de0d45799d8bfbc"}

def check_pins():
 for fn,sha in PINS.items():
  b=(Path(__file__).with_name("rank-six-agent30")/fn).read_bytes()
  assert hashlib.sha1(("blob %d\0"%len(b)).encode()+b).hexdigest()==sha,fn

TARGET=Q(39,25)
def compact(L):
 groups=defaultdict(list)
 for i,n in enumerate(L.names):
  key=n[:4] if isinstance(n,tuple) and n[0]=="x" else ("old",i)
  groups[key].append(i)
 K=LP();ix={};sz={}
 for key,ids in groups.items():
  a=ids[0];assert all(L.c[i]==L.c[a] for i in ids)
  lo=sum(L.bounds[i][0] for i in ids)
  hi=sum(L.bounds[i][1] for i in ids)
  if key[0]=="x":
   # All graphical cut counts sum to nc/F.  Each individual original
   # cut variable has that same upper bound, or is zeroed in a whole fiber.
   assert all(L.bounds[i]==L.bounds[a] for i in ids)
   hi=L.bounds[a][1]
  j=K.var(key,c=L.c[a],lo=lo,hi=hi)
  sz[j]=len(ids)
  for i in ids:ix[i]=j
 dropped=0
 for rows,eq in [(L.le,False),(L.eq,True)]:
  for row,rhs in rows:
   dd={};nn=defaultdict(int);ok=True
   for i,a in row.items():
    j=ix[i]
    if j in dd and dd[j]!=a:ok=False;break
    dd[j]=a;nn[j]+=1
   if ok and all(nn[j]==sz[j] for j in dd):
    K.add(list(dd.items()),rhs,eq)
   else:dropped+=1
 print("projection",len(L.c),"->",len(K.c),"variables;",dropped,"rows dropped",flush=True)
 return K

def order_cut(L,S,m):
 for (a,b,u,hh),i in S["X"].items():
  if a*b and a+b>m:L.bounds[i]=(Q(0),Q(0))

def local():
 structural()
 for m in range(2,43):
  L,S=base(m);order_cut(L,S,m)
  L.add([(S["E"],2)],sparse(15,6,m))
  L.c[S["NP"]]=1;L.c[S["E"]]=-Q(1,5)
  K=compact(L);r,val=K.solve();mode="compact"
  if val is None or val<=TARGET:r,val=L.solve();mode="full"
  assert val is not None and val>TARGET,(m,val)
  print("PASS local",m,mode,"margin >=",int((val-TARGET)*10**10),"/10^10",flush=True)
 print("PASS ALL local 2..42 with TARGET",TARGET,flush=True)

def improve(L,S,H):
 # All bad components have order at most 42 by independent layer cutoff.
 L.bounds[S["B"][43]]=(Q(0),Q(0))
 L.bounds[S["G"][43]]=(Q(0),Q(0))
 # Mixture of local bounds: for each component C with m>=2,
 # NP(C)>=max(TARGET*m+e/5, 2*m-e/42, N/462).
 # Summing these per order is at least as strong as summing each separately.
 terms=[(S["NP"],-1),(S["I"],2)]
 for m in S["G"]:
  B,G=S["B"][m],S["G"][m]
  z=L.var(("order-pack",m),hi=Q(N,F))
  terms.append((z,1))
  L.add([(z,-1),(B,TARGET*m),(G,Q(1,5))])
  L.add([(z,-1),(B,2*m),(G,-Q(1,42))])
  L.add([(z,-1),(B,Q(N,462))])
 L.add(terms)
 # The mixture implies the uniform improved envelope. This redundant
 # exact row helps numerical dual proposals.
 L.add([(S["NP"],-1),(S["I"],2-TARGET),(S["E"],Q(1,5))],-TARGET)

def lite(lo,hi):
 L,S=base();H=mixed(L,S,lo,hi);extra_shadow(L,H,lo,hi)
 strengthen(L,S,H);improve(L,S,H)
 return compact(L)
def global_case(lo,hi):
 K=lite(lo,hi);r,val=K.solve(True);mode="lite"
 if val is None or val<=0:
  L,S,H,R,RS=build(lo,hi);improve(L,S,H)
  K=compact(L);r,val=K.solve(True);mode="compact"
  if val is None or val<=0:r,val=L.solve(True);mode="full"
 assert val is not None and val>0,(lo,hi,mode,val)
 print("PASS global",lo,hi,mode,"margin >=",int(val*10**10),"/10^10",flush=True)

def witness():
 from itertools import combinations
 P=set(range(6));Q0=set(range(6,12));H=set(range(12,15))
 L=[frozenset(P)]+[frozenset((P-{p})|{h}) for p in P for h in H]
 R=[frozenset(Q0)]+[frozenset((Q0-{q})|{h}) for q in Q0 for h in H]
 R.extend(frozenset((Q0-set(q))|{12,13}) for q in list(combinations(sorted(Q0),2))[:4])
 U=L+R
 assert len(set(U))==42 and all(len(x)==6 for x in U)
 e=sum(not (a&b) for a,b in combinations(U,2))
 assert e==281 and 84*42-2*e==2966<3003
 assert all(any(not (a&b) for b in U) for a in U)
 print("PASS order-42 connected witness: 281 edges, boundary 2966",flush=True)

if __name__=="__main__":
 check_pins();witness()
 if sys.argv[1:]==["local"]:local()
 else:
  args=list(map(int,sys.argv[1:]));assert len(args)%2==0 and args
  for lo,hi in zip(args[::2],args[1::2]):global_case(lo,hi)
