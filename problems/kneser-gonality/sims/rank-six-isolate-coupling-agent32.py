#!/usr/bin/env python3
"""Rank-six mixed-slice phase certificate with shifted packing and isolate pivots.
An unresolved singleton is a relaxation failure, not a mathematical obstruction.
"""
from pathlib import Path
from fractions import Fraction as Q
import runpy,sys,json
base=runpy.run_path(str(Path(__file__).with_name('inverse-shadow-agent4.py')))
C,make,fastphase=(base[s]for s in ('C','make','fastphase'))

def augmented(lo,hi):
 n,k=15,6;N=C(n,k);F=C(n-1,k-1)+1;h=n-2*k;sz=3*k+1;na=k+1;nb=k
 lp=make(n,k,lo,hi)
 # After crossshadow, DS is the final degree histogram; DS[0] counts
 # retained-star isolates per outsider.  Retained star vertices have no
 # internal edges, so zero cross degree is precisely isolation.
 DS0=len(lp.c)-36;assert lp.bounds[DS0][0]==0
 E0=sz;Y=sz+na+nb;Z=sz+na+k-1;q=2*sz+1
 lam=Q(9,50);delta=Q(31,50);rho=Q(N,F)-2+delta
 row=[(E0,lam/2),(Y,lam),(DS0,delta),(Z,-rho)]
 lp.add(row,rho)
 # Pair-of-isolates pivot blocking events, disjoint from all separation
 # events and first/last-isolate events (Agent 11's permutation lemma).
 # For I retained star isolates, intersection-one ordered pairs >=
 # I*(196*I/2002-70) by Hoffman on KG(14,5).  There are h pivot positions.
 c=Q(N*h,n*C(n-1,k-1)*C(n-k,k-1));a=Q(196,C(n-1,k-1));b=70
 for I in range(720,2001,40):
  # Tangent to c*(a I^2-b I), divided by outsider count t.
  lp.add(row+[(DS0,c*(2*a*I-b)),(q,-c*a*I*I)],rho)
 return lp

def check(lo,hi,width):
 pending=[(a,min(a+width-1,hi))for a in range(lo,hi+1,width)][::-1]
 passes=[];unresolved=[]
 while pending:
  a,b=pending.pop();lp=augmented(a,b);dual,val,num=fastphase(lp)
  if val is not None and val>0:
   assert lp.lower(dual)==val
   passes.append((a,b,str(val)));print('PASS',a,b,float(val),flush=True)
  elif a<b:
   m=(a+b)//2;pending.extend([(m+1,b),(a,m)])
  else:
   unresolved.append(a);print('UNRESOLVED',a,num,flush=True)
   if len(unresolved)>=4:break
 print(json.dumps(dict(passes=passes,unresolved=unresolved,remaining=pending)),flush=True)
 assert not unresolved and not pending, 'unresolved relaxation; no conclusion for those outsider counts'

if __name__=='__main__':check(*map(int,sys.argv[1:4]))
