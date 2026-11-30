#!/usr/bin/env python3
"""Exact necessary-profile refinement using the analytic safe-deletion gap.

Usage: python removable-profile-sieve.py [path/to/isolate-repair-profiles-agent17.py]

The source census supplies the established component, overlap, and repair bounds.
We add the established cover caps at alpha=1,2,3, then the new proved bound
    tau-rho <= 0 if alpha<=1, and <=1 if alpha=2.
The output makes no assertion excluding all 120- or 121-word codes.
"""
from collections import Counter
from functools import lru_cache
import importlib.util
import json
from pathlib import Path
import sys

source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('isolate-repair-profiles-agent17.py')
spec = importlib.util.spec_from_file_location('base_census', source)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
old_B = base.B

@lru_cache(None)
def sharpened_B(s, alpha):
    return min(old_B(s, alpha), {0:0,1:2,2:4,3:7}.get(alpha, s))
base.B = sharpened_B

def rho_lower(alpha, tau):
    if alpha<=1:
        return max(alpha,tau)
    if alpha==2:
        return max(alpha,tau-1)
    return alpha

def refine(rows, n, K):
    output=[]
    for row in rows:
        i,t,l,ip,iq,a,b,P,Q,op,oq,combos=row
        kept=[]
        for mp,mq,alpha_p,alpha_q,cover_p,cover_q in combos:
            witnesses=[]
            # Every radius-one open ball contains n same-parity vertices.
            for tau_p in range((ip+n-1)//n,cover_p+1):
                for tau_q in range((iq+n-1)//n,cover_q+1):
                    rho_p=rho_lower(alpha_p,tau_p)
                    rho_q=rho_lower(alpha_q,tau_q)
                    if a+tau_q-rho_p>=K and b+tau_p-rho_q>=K:
                        witnesses.append((tau_p,tau_q,rho_p,rho_q))
            if witnesses:
                kept.append((mp,mq,alpha_p,alpha_q,cover_p,cover_q))
        if kept:
            output.append(tuple(row[:-1])+(kept,))
    return output

expected={119:(0,0,0,0),120:(341,1144,273,927)}
for k in (119,120,121):
    rows=base.profiles(10,k,62)
    reduced=refine(rows,10,62)
    values=(len(rows),sum(len(r[-1])for r in rows),len(reduced),sum(len(r[-1])for r in reduced))
    if k in expected:
        assert values==expected[k],(k,values)
    # The sum of the two repair inequalities rules these out analytically.
    assert all(not(alpha_p<=2 and alpha_q<=2)
               for row in reduced for _,_,alpha_p,alpha_q,_,_ in row[-1])
    print(json.dumps({
        'dimension':10,'candidate_size':k,
        'profiles_before':values[0],'repair_tuples_before':values[1],
        'profiles_after':values[2],'repair_tuples_after':values[3],
        'remaining_parities':{
            f'{a}+{b}':v for (a,b),v in sorted(Counter(tuple(r[5:7])for r in reduced).items())
        }
    },sort_keys=True))
