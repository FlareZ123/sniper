#!/usr/bin/env python3
"""Independent exact regression for four-letter examples and length-three table."""
from itertools import permutations, combinations
from collections import Counter
from fractions import Fraction as F
A={'4321','1243','1324','2143','1423'}
B=A-{'1423'};C=B-{'1243'}
P='1243';Q='4321'
def rankpat(x):return ''.join(str(1+sum(y<z for y in x))for z in x)
def direct(n,allowed):
 c=0;f=Counter()
 def dfs(pre,rem,stats):
  nonlocal c
  if not rem:c+=1;f.update(stats);return
  for x in rem:
   w=pre+(x,)
   if len(w)<4:dfs(w,rem-{x},stats);continue
   q=rankpat(w[-4:])
   if q in allowed:dfs(w,rem-{x},stats+(q,))
 dfs((),set(range(1,n+1)),());return c,f
def graph(n,allowed):
 out={}
 for pat in allowed:out.setdefault(rankpat(pat[:3]),[]).append((rankpat(pat[1:]),pat))
 vertices=set(out)|{t for w in out.values() for t,_ in w}
 states={v:(1,Counter()) for v in vertices}
 for _ in range(n-3):
  nxt={v:(0,Counter())for v in vertices}
  for v,(c,f) in states.items():
   for u,p in out.get(v,[]):
    nc,nf=nxt[u];nf.update(f);nf[p]+=c;nxt[u]=(nc+c,nf)
  states=nxt
 ans=Counter()
 for c,f in states.values():ans.update(f)
 return sum(c for c,f in states.values()),ans
ALL=tuple(''.join(p)for p in permutations('123'))
def complete_orbits():
 def rev(x):return x[::-1]
 def comp(x):return ''.join(str(4-int(c)) for c in x)
 maps=[lambda x:x,rev,comp,lambda x:rev(comp(x))]
 vals={}
 def add(d):
  for fun in maps:
   d2={fun(p):v for p,v in d.items()};k=frozenset(d2)
   if k in vals:assert vals[k]==d2
   vals[k]=d2
 # For all-positive spectral classes the values below are positive sentinels,
 # not numerical claims. No deletion comparison involves such a class.
 rows=[('213 231',[F(1,2)]*2),('231 321',[0,1]),('123 321',[F(1,2)]*2),('123 231',[1,0]),('231 312',[F(1,2)]*2),('231 312 321',[F(1,2),F(1,2),0]),('213 312 321',[0,0,1]),('123 312 321',[F(1,2),0,F(1,2)]),('213 231 321',[F(1,2),F(1,2),0]),('213 231 312',[F(1,4),F(1,2),F(1,4)]),('132 213 321',[F(1,3)]*3),('132 213 312 321',[F(1,4)]*4),('123 132 312 321',[F(1,4)]*4),('123 231 312 321',[F(1,4)]*4),('132 213 231 312',[F(1,4)]*4),('213 231 312 321',[F(1,4),F(1,2),F(1,4),0]),('123 213 312 321',[F(1,2),0,0,F(1,2)]),('123',[1]),('132 213 231 312 321',[F(1,5)]*5),('123 213 231 312 321',[F(1,5)]*5),('123 132 213 231 312 321',[F(1,6)]*6)]
 for pat,v in rows:add(dict(zip(pat.split(),v)))
 empty={frozenset(),frozenset(['132']),frozenset(['213']),frozenset(['231']),frozenset(['312']),frozenset(['213','312']),frozenset(['132','231'])}
 universe={frozenset(c)for k in range(7)for c in combinations(ALL,k)}
 assert set(vals)|empty==universe and not(set(vals)&empty)
 tests=0
 for k,d in vals.items():
  for p,v in d.items():
   if v==0:
    d2=vals[k-{p}];assert d2=={q:w for q,w in d.items()if q!=p};tests+=1
 print('Length-3 orbit coverage:',len(vals),'eventually nonempty sets;',len(empty),'eventually empty; deletion comparisons:',tests)
if __name__=='__main__':
 for n in range(4,12):
  for allowed in (A,B,C):assert direct(n,allowed)==graph(n,allowed)
  print('Direct match',n,[graph(n,a)[0]for a in (A,B,C)],flush=True)
 for n in range(5,1001):
  a,af=graph(n,A);b,bf=graph(n,B);c,cf=graph(n,C)
  assert (a,b,c)==(5+(n%2==1),4,3)
  assert af[Q]==bf[Q]==cf[Q]==n-3 and bf[P]==1
  assert bf['1324']+bf['2143']==3*(n-3)-1
  assert cf['1324']==cf['2143']==n-3
 print('Four-letter graph formulas, n=5..1000: PASS')
 complete_orbits()
