"""Exact cuts for the original e2 direction plane and its minimal submultisets."""
from itertools import combinations
from math import comb
from pathlib import Path
import json
from verify_e3_weighted_six_agent30 import hist,pats,features,rhs,dot

def census(path):
 return {tuple(map(int,l.split()[1:7])) for l in Path(path).read_text().splitlines() if l.startswith('P ')}
unit=census('unit.out');assert len(unit)==367
partial=census('double.out');residual=census('full2.out')
assert len(partial)==17 and len(residual)==43
full={(18-sum(p),*p[:5]) for p in residual}
full|={(0,*p) for p in pats(28,18,5) if sum(p)==18}
assert len(full)==66 and len(full|partial)==83
doubles=full|partial

def cols(ts):
 for t,n in enumerate(ts):
  if not n:continue
  for p in pats(12+17*t):
   if (t==0 and (sum(p)<3 or p[5]>1)) or not sum(p[:5]) or (t==1 and p not in unit and sum(p)!=18) or (t==2 and p not in doubles):continue
   yield features(p)+tuple(int(t==j) for j in range(len(ts)))+tuple(t*x for x in p)

def small_hist(n,v):
 W=18*n-614; E=10*W+1228-n*n-17*(n+2*v)
 for h6 in range(min(W//6,11)+1):
  R=W-6*h6; D=5*R-E
  if not 0<=D<=4*R:continue
  for h5 in range(min(R//5,D//20)+1):
   for h4 in range(min((R-5*h5)//4,(D-20*h5)//12)+1):
    for h3 in range(min((R-5*h5-4*h4)//3,(D-20*h5-12*h4)//6)+1):
     q=D-20*h5-12*h4-6*h3
     if q%2:continue
     h2=q//2;h1=R-5*h5-4*h4-3*h3-2*h2
     if h1>=0:yield (h1,h2,h3,h4,h5,h6)

def small_cols(n,v,U,D):
 k=n-36;ts=(307-n+v,n-2*v,v) if v else (307-n,n)
 for t,num in enumerate(ts):
  if not num:continue
  for p in pats(k+17*t):
   if t==1 and p not in U:continue
   if t==2 and (sum(p)>k+2 or (D is not None and p not in D)):continue
   yield features(p)+tuple(int(t==j) for j in range(len(ts)))+tuple(t*x for x in p)

def check(y,C,B):
 C=list(C);B=list(B);lo=min(dot(y,c) for c in C);hi=max(dot(y,b) for b in B)
 assert lo>=0 and hi<0
 print('PASS H',len(B),'C',len(C),'min/max',lo,hi)
 return len(B),len(C)

if __name__=='__main__':
 import sys
 base=Path(sys.argv[1]) if len(sys.argv)>1 else Path('.')
 cuts=json.loads((base/'cuts-e2-doubled.json').read_text());assert {a['V'] for a in cuts}=={16,18,20,22}
 totalH=totalC=0
 for a in cuts:
  v=a['V']//2;ts=(259+v,48-2*v,v);assert tuple(a['ts'])==ts
  print('e2',v)
  H,C=check(a['cut'],cols(ts),(rhs(2,h,ts) for h in hist(2,2*v)));totalH+=H;totalC+=C
 assert not list(hist(2,24))
 cuts=json.loads((base/'cuts-minblock.json').read_text());assert {(a['n'],a['v']) for a in cuts}=={(n,v) for n in (45,46) for v in range(8)}|{(47,v) for v in range(2,8)}
 U={n:census(f'minblock{n-36}.out') for n in range(45,48)};assert [len(U[n]) for n in range(45,48)]==[3,12,76]
 D=census('minblock2-11.out');assert len(D)==4
 for a in cuts:
  n,v=a['n'],a['v'];ts=(307-n+v,n-2*v,v) if v else (307-n,n)
  print('minimal',n,v)
  H,C=check(a['cut'],small_cols(n,v,U[n],D if n==47 else None),(rhs(2,h,ts) for h in small_hist(n,v)));totalH+=H;totalC+=C
 print('TOTAL',totalH,totalC)
