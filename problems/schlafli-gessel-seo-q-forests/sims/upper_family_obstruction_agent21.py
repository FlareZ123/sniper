"""Exact rational Taylor counterexample for a disjoint normalized path family.
This is not a negative minor; separated supports make the minor positive.
"""
from fractions import Fraction as Q
from math import comb,isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
P=[p for p in range(1000,1301) if prime(p)][:40]
assert len(P)==40
N=10**9
# Small pairs n=p-1, k=p with one undelayed move. Large pair n=N,
# k=3N-3, all moves delayed one stage.
# Small path: q^((n-1)^2) [3n-1]/[n+1] prod_{h=1}^n [3h]/[h].
# Large path: q^(3N-4) [3N]/[3N-4].
A=3*N-4+sum((p-2)**2 for p in P)
D=42
B=[Q(1)]
for m in range(1,D+1):
 B.append(-sum(comb(m+1,j)*B[j] for j in range(m))/(m+1))
# log F(e^x)/F(1) derivatives (cumulants)
C=[Q(0)]*(D+1)
for j in [1]+list(range(2,D+1,2)):
 delta=(3*N)**j-(3*N-4)**j
 for p in P:
  n=p-1
  delta+=(3**j-1)*sum(h**j for h in range(1,n+1))+(3*n-1)**j-p**j
 C[j]=A+Q(delta,2) if j==1 else B[j]*delta/j
# Complete Bell recurrence for x-derivatives of normalized F.
M=[Q(1)]
for h in range(1,D+1):M.append(sum(comb(h-1,j-1)*C[j]*M[h-j] for j in range(1,h+1)))
# r-derivatives: (d/dx) falling factorial since r=e^x-1.
s=[1];vals=[]
for h in range(D+1):
 v=sum(x*M[j] for j,x in enumerate(s));vals.append(v)
 s=[(s[j-1] if j else 0)-h*(s[j] if j<len(s) else 0) for j in range(len(s)+1)]
print('primes',P)
print('negative orders:',[h for h,v in enumerate(vals) if v<0])
assert vals[32] == Q(-640935068344652750600295883555808197651886202661592496217761725608785100854477134102708222183306288300870252788120049506044486353538372850236511931573669126670041836155388816446983653864464159671845813080410171722181821557173383270312095426851051966039817829886336285517013173313684701268000791894785605500928,19635)
# Each small denominator retains its cyclotomic factor Phi_p: p>3,
# [3h]/[h] is nonzero at every primitive p-th root, and the giant
# numerator 3N has only prime factors 2,3,5.
for p in P:
 assert all((3*q-4)%p for q in P) and 3*N%p
assert all(v>=0 for v in vals[:32])
assert vals[32]<0
print('PASS: negative order 32 of a genuine disjoint family; S=43')
