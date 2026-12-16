#!/usr/bin/env python3
from anchor_cnf18 import CNF,P,PI,VS
from quotient_exact18 import R,M,quotient,mod_rank
from itertools import product
import sys
L=[0,2,3,4,6,16,19,22,24,26,27,28,31,32,34,36,37,38,42,44,50,56]
assert all(sum(r[i] for i in L)%2==sum(quotient(r))%2 for r in R)
assert mod_rank(R,2)==45 and mod_rank(M,2)==75
# Nonzero odd quotient is invariant under relabeling and reflection.
S=set(L)
for g in P:
 for rev in (0,1):
  J=[PI[tuple(g[j] for j in (p[::-1] if rev else p))] for p in P]
  T=[i for i in range(120) if J[i] in S]
  assert all(sum(r[i] for i in T)%2==sum(r[i] for i in L)%2 for r in R)
f=CNF();X=[f.var() for p in P]
for ss in VS:
 for w in product((0,1),repeat=6):
  if sum(w)%2:f.add(*(X[i] if not b else -X[i] for i,b in zip(ss,w)))
y=X[L[0]]
for i in L[1:]:y=f.xor(y,X[i])
f.add(y);f.add(X[0]);f.atmost(X,int(sys.argv[1]))
# The fixed-identity normalization leaves combined label/row reversal.
J=[PI[tuple(4-j for j in p[::-1])] for p in P]
prev=None
for i,j in enumerate(J):
 if i==j:continue
 G=[] if prev is None else [-prev]
 f.add(*G,-X[i],X[j]);eq=f.var()
 f.add(*G,-X[i],-X[j],eq);f.add(*G,X[i],X[j],eq);prev=eq
f.write(sys.argv[2]);print(f.n,len(f.cl),flush=True)
