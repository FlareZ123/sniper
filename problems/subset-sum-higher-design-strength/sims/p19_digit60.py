"""Extend the pinned p11 exact affine certificate to new supports <=19."""
from itertools import combinations
import p11_digit60 as core
import sys
P=(3,5,7,11,13,17,19)
core.P=P;core.L=553
core.SUPPORTS=tuple(ds+(q,) for q in P[4:] for j in range(1,P.index(q)+1)
                    for ds in combinations(P[:P.index(q)],j))
original=core.solve
def solve(args,r,period,kmin,nmin=1):
 p,F,H,s,c,ell,z,T=args
 return original(args,r,period,7*max(core.primes(p*H))+1,nmin=1)
core.solve=solve
if __name__=='__main__':
 for ps in core.SUPPORTS:
  if len(sys.argv)>1 and sys.argv[1]!=','.join(map(str,ps)):continue
  core.large_quotient(ps);core.terminal(ps)
  core.terms.cache_clear();core.errors.cache_clear()
