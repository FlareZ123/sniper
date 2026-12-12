#!/usr/bin/env python3
"""Check exact finite and all-future count comparison; optional fresh C++ replay."""
import argparse,json,os,re,subprocess
from fractions import Fraction as F
from math import prod
from functools import lru_cache

CAP=65520
@lru_cache(None)
def state_count(t,c):
 if t==0:return 1
 return sum(state_count(t-1,c[:i]+(v-1,)+c[i+1:]) for i,v in enumerate(c) if v)

def verify_half(n,lam,s,sign,exe=None):
 assert sum(s['capacities'])==n
 h=s['anchor'];d=s['divisors'];e=s['empty'];lo=s['minimum']
 assert len(d)==len(e)==len(lo)==h+2 and d[0]==1 and e[0]==lo[0]==CAP
 assert all(1<=x<=n for x in d) and all(0<a<=b<=CAP for a,b in zip(lo,e))
 assert state_count(s['meter'],tuple(s['capacities']))==s['states']
 ratio=F(*s['ratio']);rate=d[-1]*ratio
 assert sign*(rate-lam)>=0
 P=1;v=[]
 for x,y in zip(d,e):
  P*=x;v.append(F(P*y,CAP))
 if exe:
  cmd=[exe,str(s['meter']),str(h+1),str(sign),str(lam.numerator),str(lam.denominator),str(h),*map(str,s['capacities'])]
  p=subprocess.run(cmd,check=True,capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':os.environ.get('OMP_NUM_THREADS','4')})
  rows=[{k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',l)} for l in p.stdout.splitlines()]
  assert len(rows)==len(d) and rows[-1]['cert']==1
  assert [x['divisor'] for x in rows]==d and [x['empty'] for x in rows]==e and [x['min'] for x in rows]==lo
  assert F(rows[-1]['ratio_num'],rows[-1]['ratio_den'])==ratio
  assert f"state={s['states']} " in p.stderr
 def bound(m):
  return v[m] if m<=h else v[h]*lam**(m-h)
 print("meter",s['meter'],"anchor",h,"exact rate bound",rate,"approx",float(rate))
 return bound

def verify(data,exe=None):
 n=data['street'];lam=F(*data['separator'])
 L,U=data['lower'],data['upper']; assert L['meter']==9 and U['meter']==10
 l=verify_half(n,lam,L,1,exe);u=verify_half(n,lam,U,-1,exe)
 M=max(L['anchor'],U['anchor']); ratios=[(l(m)/u(m),m) for m in range(22,M+1)]
 assert all(v>1 for v,m in ratios)
 worst,m=min(ratios)
 print("PASS n=",n,"finite 22..",M,"minimum ratio",worst,"approx",float(worst),"at",m)
 print("Both envelopes propagate by the same rate after M.")

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('data');p.add_argument('--exe');a=p.parse_args()
 verify(json.load(open(a.data)),a.exe)
