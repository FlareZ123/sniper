#!/usr/bin/env python3
from anchor_cnf18 import CNF,P,PI,VS
from quotient_exact18 import R,M,quotient,mod_rank
from itertools import product, permutations
import sys
L=[6,7,8,10,12,13,14,16,18,19,20,22]
assert all(sum(r[i] for i in L)%2==quotient(r)[0]%2 for r in R)
assert mod_rank(R,2)==45 and mod_rank(M,2)==75
# Equivalence: binary kernel has dimension45 and is precisely the reduction
# of the integral trade lattice. A nonzero quotient is nonzero on some pair,
# moved to 0,1 by a label permutation.
f=CNF();X=[f.var() for p in P]
for ss in VS:
 for w in product((0,1),repeat=6):
  if sum(w)%2:f.add(*(X[i] if not b else -X[i] for i,b in zip(ss,w)))
y=X[L[0]]
for i in L[1:]:y=f.xor(y,X[i])
f.add(y)
f.atmost(X,int(sys.argv[1]))
# Signed symmetry preserving the quotient coordinate mod2. Test the
# transformations on the full spanning set, then impose lex leader.
for a,b in [(0,1),(1,0)]:
 for ext in permutations(range(2,5)):
  g=(a,b)+ext
  for rev in (0,1):
   J=[PI[tuple(g[j] for j in (p[::-1] if rev else p))] for p in P]
   if J==list(range(120)):continue
   if not all(sum(r[i] for i in range(120) if J[i] in L)%2==sum(r[i] for i in L)%2 for r in R):continue
   # X lex <= X transformed. Equal-prefix indicator; equality at each step
   # may be assigned actual value. Stop comparing once a strict inequality occurs.
   prev=None
   for i,j in enumerate(J):
    if i==j:continue
    G=[] if prev is None else [-prev]
    f.add(*G,-X[i],X[j]);eq=f.var()
    # prev & X[i]==X[j] -> eq; no converse needed for correctness.
    f.add(*G,-X[i],-X[j],eq);f.add(*G,X[i],X[j],eq)
    prev=eq
f.write(sys.argv[2]);print(f.n,len(f.cl),flush=True)
