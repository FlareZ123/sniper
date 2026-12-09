#!/usr/bin/env python3
"""Independent exact reverse-outcome automaton for repaired metered parking.
Compressed alphabet 0..t: 0 has weight n-t, all higher letters weight 1.
"""
from itertools import permutations, product
from collections import defaultdict, Counter
from functools import lru_cache

def hall(t, w):
 return all(sum(x>=j for x in w)<=t-j+1 for j in range(1,t+1)) and len(w)<=t+1

def park(t,w):
 used=set();out=[]
 for p in w:
  x=next((x for x in range(p,t+1) if x not in used),None)
  if x is None:return None
  used.add(x);out.append(x)
 return tuple(out)

def next_state(t,pi,p):
 """Extra occupied site f relative to old reverse prefix. Process all t cars."""
 f=p;new=[p];old=set()
 for x in pi:
  old.add(x)
  if x==f:
   f=next((z for z in range(x+1,t+1) if z not in old),None)
   if f is None:return None
   new.append(f)
  else:new.append(x)
 return tuple(new[:t])

def direct(t,w,p):
 w=(0,)*max(0,t-len(w))+w[-t:] if t else ()
 z=(p,)+w[::-1]
 s=park(t,z)
 return None if s is None else s[:t]

def profile(t,pi):
 # M(k,j): maximum number of j-or-higher letters in first k future steps.
 return tuple(sum(x>=j for x in range(t+1) if x not in pi[:t+1-k])
              for k in range(1,t+1) for j in range(1,t+1))

def residual(t,w):
 w=(0,)*max(0,t-len(w))+w[-t:] if t else ()
 return tuple(min(k,min(t-h+1-sum(x>=h for x in w[-(t+1-k):])
                         for h in range(1,j+1)))
              for k in range(1,t+1) for j in range(1,t+1))

def witness(t,pi,k,j):
 # pi itself is a history in reverse order with distinct prefs.
 w=pi[::-1];M=lambda l:min(l,min(t-h+1-sum(x>=h for x in w[-(t+1-l):]) for h in range(1,j+1))) if l else 0
 return tuple(j if M(l)>M(l-1) else 0 for l in range(1,k+1))

def accepts(t,pi,w):
 for p in w:
  pi=next_state(t,pi,p)
  if pi is None:return False
 return True

def brute_words(t,n,m):
 d={():1}
 for _ in range(m):
  e=defaultdict(int)
  for w,c in d.items():
   for p in range(t+1):
    if hall(t,w+(p,)):
     e[(w+(p,))[-t:] if t else ()]+=c*(n-t if p==0 else 1)
  d=e
 return sum(d.values())

def counts(t,n,m):
 d={tuple(range(t)):1};ans=[1]
 for _ in range(m):
  e=defaultdict(int)
  for pi,c in d.items():
   for p in range(t+1):
    s=next_state(t,pi,p)
    if s is not None:e[s]+=c*(n-t if p==0 else 1)
  d=e;ans.append(sum(d.values()))
 return ans

def verify(max_t=6):
 checks=0;hist_checks=0;witness_checks=0
 for t in range(max_t+1):
  states=list(permutations(range(t+1),t));assert len(set(profile(t,pi) for pi in states))==len(states)
  for pi in states:
   h=next(x for x in range(t+1) if x not in pi)
   for p in range(t+1):
    z=next_state(t,pi,p);assert (z is not None)==(p<=h)
    assert z==direct(t,pi[::-1],p)
    checks+=1
   for k in range(1,t+1):
    for j in range(1,t+1):
     q=witness(t,pi,k,j);assert accepts(t,pi,q)
     assert q.count(j)==profile(t,pi)[(k-1)*t+j-1]
     witness_checks+=1
  # Exhaust actual possibly-repeated histories (not just outcome representatives).
  for w in product(range(t+1),repeat=t):
   pi=park(t,w[::-1]);assert (pi is not None)==hall(t,w)
   if pi is None:continue
   assert residual(t,w)==profile(t,pi)
   for p in range(t+1):
    assert next_state(t,pi,p)==direct(t,w,p)
    hist_checks+=1
  if t<=4:
   for n in range(t+1,t+5):
    C=counts(t,n,12)
    assert all(c==brute_words(t,n,m) for m,c in enumerate(C))
  print('t',t,'live',len(states),'transition',checks,'hist',hist_checks,'witness',witness_checks,flush=True)
 print('PASS',checks,hist_checks,witness_checks)
if __name__=='__main__':
 import sys
 verify(int(sys.argv[1]) if len(sys.argv)>1 else 6)
