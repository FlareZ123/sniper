#!/usr/bin/env python3
"""Independent exact pattern enumeration and binary-word certificate."""
from collections import Counter
from fractions import Fraction
A={'12345','12435','13254','21435','13245'}
B=A-{'13245'}
C=B-{'12435'}
P='12435';Q='12345'
def rankpat(x):
 return ''.join(str(1+sum(y<z for y in x)) for z in x)
def direct(n,allowed):
 count=0;freq=Counter()
 def dfs(pre,rem,stats):
  nonlocal count
  if not rem:
   count+=1;freq.update(stats);return
  for x in rem:
   w=pre+(x,)
   if len(w)<5:dfs(w,rem-{x},stats);continue
   q=rankpat(w[-5:])
   if q in allowed:dfs(w,rem-{x},stats+(q,))
 dfs((),set(range(1,n+1)),())
 return count,freq
def word_to_perm(bits):
 n=len(bits)+1;p=list(range(1,n+1))
 for i,b in enumerate(bits):
  if b=='1':p[i],p[i+1]=p[i+1],p[i]
 return p
def edges(allowed):
 out={}
 for pat in allowed:
  bits=''.join('1' if x>y else '0' for x,y in zip(pat,pat[1:]))
  assert rankpat(word_to_perm(bits))==pat
  out.setdefault(bits[:-1],[]).append((bits[1:],pat))
 return out
def graph(n,allowed):
 out=edges(allowed);vertices=set(out)|{t for w in out.values() for t,_ in w}
 states={v:(1,Counter()) for v in vertices}
 for _ in range(n-4):
  nxt={v:(0,Counter()) for v in vertices}
  for v,(count,freq) in states.items():
   for u,p in out.get(v,[]):
    nc,nf=nxt[u];nf.update(freq);nf[p]+=count;nxt[u]=(nc+count,nf)
  states=nxt
 ans=Counter()
 for count,freq in states.values():ans.update(freq)
 return sum(count for count,freq in states.values()),ans
if __name__=='__main__':
 for n in range(5,11):
  for allowed in (A,B,C):
   d=direct(n,allowed);g=graph(n,allowed)
   assert d==g,(n,allowed,d,g)
  print('Independent exhaustive match',n,[direct(n,a)[0] for a in (A,B,C)],flush=True)
 for n in range(6,1001):
  a,af=graph(n,A);b,bf=graph(n,B);c,cf=graph(n,C)
  assert a==5+(n%2==0) and b==4 and c==3
  assert af[Q]==bf[Q]==cf[Q]==n-4
  assert bf[P]==1 and cf[P]==0
  assert bf['13254']+bf['21435']==3*(n-4)-1
  assert abs(bf['13254']-bf['21435'])<=3
  assert cf['13254']==cf['21435']==n-4
 print('Exact graph formulas, n=6..1000: PASS')
 for n in (100,101):
  a,af=graph(n,A);b,bf=graph(n,B);c,cf=graph(n,C)
  print(n, 'nonexistence', Fraction(af[Q],n*a),'zero pattern',Fraction(bf[P],n*b),'before',Fraction(bf[Q],n*b),'after',Fraction(cf[Q],n*c))
