#!/usr/bin/env python3
"""Small p and positive gap complement to symbolic exponent-E reduction."""
from psi_e9_symbolic_agent20 import E,CUT,L,prime,ratio,rootfloor,match
from psi_two_prime_inverse_agent20 import solve_ratio
from itertools import combinations
from collections import Counter
from math import gcd
import time,sys
C=Counter();res=[];t0=time.monotonic()
lo=int(sys.argv[2]) if len(sys.argv)>2 else 2
hi=int(sys.argv[3]) if len(sys.argv)>3 else CUT
assert 2<=lo<=hi<=CUT
for p in range(lo,hi):
    if not prime(p):continue
    C['p']+=1
    for l1,l2 in combinations(L,2):
        d=l1[0]-l2[0]
        if d==0:continue
        C['pairs']+=1;a,b=ratio(l1,l2,p)
        for k in range(1,max(2,d)):
            m=rootfloor(a,b,k)
            for q in (m,m+1):
                if q<=p:continue
                C['q_candidates']+=1
                if not match(p,l1,l2,k,q) or not prime(q):continue
                C['exact_inverse']+=1
                found,term,cyc,calls=solve_ratio(q,a,b);C['terminal']+=term;C['cycles']+=cyc;C['calls']+=calls
                if found:res.append((p,l1,l2,k,q,a,b,found))
                print('CANDIDATE',p,l1,l2,k,q,a,b,'terminal',term,'found',found,flush=True)
print('TOTAL_SMALL',E,CUT,lo,hi,dict(C),'survivors',res,'seconds',round(time.monotonic()-t0,2),flush=True)
assert not res
