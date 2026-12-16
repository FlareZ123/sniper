"""Verify three explicit irreducible pencils attaining all mixed-four patterns."""
from collections import Counter
from functools import reduce
from operator import xor
I=0x8040201008040201
examples=[
 ((4665747012368204035,5809900985502028125,2355559420362687757),{4:2,8:2},{1:218,3:3,7:4}),
 ((4665747012368204035,5809900985502028125,2355570458428641031),{8:2,12:1,4:1},{1:224,3:1,7:4}),
 ((10412392844714574850,13866741857301954824,12689033752991565836),{1:1,2:1,4:1,8:1},{1:221,3:2,7:4})
]
def ap(a,x):
 z=0
 while x:
  i=(x&-x).bit_length()-1;z^=(a>>(8*i))&255;x&=x-1
 return z
def span(xs):
 s={0}
 for x in xs:s|={x^y for y in s}
 return s
for (Q,R,S),expected,expected_fib in examples:
 W=[I,Q,R,S];ops=[reduce(xor,[W[i] for i in range(4) if p>>i&1],0) for p in range(16)]
 assert all(len(span(ap(a,1<<i) for i in range(8)))==256 for a in ops if a)
 for v in range(1,256):
  s={0,v}
  while True:
   ns=span([ap(a,u) for a in W for u in s])
   if ns==s:break
   s=ns
  assert len(s)==256
 fib=Counter()
 for f in range(1,256):
  K=tuple(x for x in range(256) if all(not ((f&ap(a,x)).bit_count()%2) for a in W))
  assert len(K)==16
  fib[K]+=1
 labels=Counter()
 for K,n in fib.items():
  if n!=7:continue
  H=span(ap(a,v) for a in W for v in K)
  assert len(H)==32
  heavy=[tuple(sorted(ap(a,k) for k in K)) for a in ops[1:]]
  labs=[a for a in range(1,16) if len({heavy[p-1] for p in range(1,16) if (a&p).bit_count()%2==0})==1]
  assert len(labs)==1 and Counter(Counter(heavy).values())=={1:8,7:1}
  labels[labs[0]]+=1
 assert labels==expected and Counter(fib.values())==expected_fib
 print('PASS',W,labels,Counter(fib.values()))
