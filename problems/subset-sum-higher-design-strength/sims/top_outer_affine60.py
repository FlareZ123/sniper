"""Finite quotient exceptions in the top-digit target alignment proof."""
from collections import Counter
import p11_digit60 as core
from top_digit60 import prime,div,mass,theta_R
from fractions import Fraction
from math import comb
core.P=tuple(p for p in range(3,46,2) if prime(p))
core.primes.cache_clear();core.rad.cache_clear();core.phi.cache_clear();core.mu.cache_clear();core.ram.cache_clear();core.M.cache_clear();core.errors.cache_clear()
CASES=((23,25,2),(17,27,2),(19,27,2),(23,27,2),(29,33,2),(31,33,2),(31,35,2),(37,39,2),(31,45,2),(37,45,2),(41,45,2),(43,45,2))
ctr=Counter();roots=[];families=[]
for p,H,s in CASES:
 for ell in range(p):
  if ell==(p-1)//2:continue
  # all foreign target residues, no alignment assumption.
  core.test_geometry(p,1,H,s,p,ell,range(H),ctr,roots,families,kmin=2)
 print(p,H,s,dict(ctr),flush=True)
assert not roots and not families,(roots,families)
print('PASS',dict(ctr),flush=True)
