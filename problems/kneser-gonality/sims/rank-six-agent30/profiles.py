"""All unlabeled proper downsets on a four-point ground set."""
from itertools import permutations
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from collections import defaultdict
P=[]
for m in range(1<<15):
 if all(not(m>>s&1)or all(m>>t&1 for t in range(16)if t&s==t)for s in range(15)):
  P.append(m)
PERMS=[[sum(1<<p[j]for j in range(4)if s>>j&1)for s in range(16)]for p in permutations(range(4))]
def images(p):return {sum(1<<r[s]for s in range(15)if p>>s&1)for r in PERMS}
CAN={p:min(images(p))for p in P}; PS=sorted(set(CAN.values())); IM={p:images(p)for p in PS}
assert len(P)==167 and len(PS)==29
def size(p,t):return sum(p>>s&1 for s in range(15)if s.bit_count()==t)
def tops(p):return [s for s in range(15)if p>>s&1 and not any(p>>r&1 and r!=s and r&s==s for r in range(15))]
def comp(p,q):return not any(p>>s&1 and q>>(15^s)&1 for s in range(16))
def compat(p,q):return any(comp(p,r)for r in IM[q])
def w(p):return sum(Q(size(p,t),comb(4,t))for t in range(1,4))
