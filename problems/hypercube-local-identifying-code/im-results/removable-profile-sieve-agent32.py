#!/usr/bin/env python3
"""Exact Q10 necessary profiles: sharp alpha-three cover and exact alpha-two safe-deletion gap.

Run from any directory:
    python removable-profile-sieve-agent32.py
or pass the exact Agent 17 census file as the first argument.

All profile arithmetic is integral. The script prints a JSON summary.
"""
from collections import Counter
from functools import lru_cache
import importlib.util
import json
from pathlib import Path
import sys

source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('isolate-repair-profiles-agent17.py')
spec = importlib.util.spec_from_file_location('base_census',source)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
old_B = base.B

@lru_cache(None)
def sharpened_B(s,alpha):
    return min(old_B(s,alpha),{0:0,1:2,2:4,3:6}.get(alpha,s))

base.B = sharpened_B

def ball_size_lower(n,s,Omax,alpha):
    if s==0:
        return 0
    delta=2*Omax-n*s
    diff=n*s-4*base.f(s)
    E0=(s*(s-alpha)+2*alpha-1)//(2*alpha)
    excess=4*E0-n*s
    assert delta>=0
    if delta==0:
        assert diff<=0 and excess<=0
        return 1
    J=1
    if diff>delta:
        J=max(J,2+(diff+delta-1)//delta)
    if excess>0:
        J=max(J,(excess+delta-1)//delta)
    return J

def rho_lower(n,s,Omax,alpha,tau):
    rho=alpha
    if alpha<=1:
        rho=max(rho,tau)
    elif alpha==2:
        # Only an exact C5 permits positive gap; its overlap is >=5*n-10.
        if not(s==5 and tau==3 and Omax>=5*n-10):
            rho=max(rho,tau)
    # A ball of size >=5 with tau>=5 forces rho>=4.
    if tau>=5 and ball_size_lower(n,s,Omax,alpha)>=5:
        rho=max(rho,4)
    return rho

def refine(rows,n,K):
    output=[]
    for row in rows:
        i,t,l,ip,iq,a,b,P,Q,op,oq,combos=row
        kept=[]
        for mp,mq,alpha_p,alpha_q,cover_p,cover_q in combos:
            possible=False
            for tau_p in range((ip+n-1)//n,cover_p+1):
                for tau_q in range((iq+n-1)//n,cover_q+1):
                    rho_p=rho_lower(n,ip,Q,alpha_p,tau_p)
                    rho_q=rho_lower(n,iq,P,alpha_q,tau_q)
                    if a+tau_q-rho_p>=K and b+tau_p-rho_q>=K:
                        possible=True
            if possible:
                kept.append((mp,mq,alpha_p,alpha_q,cover_p,cover_q))
        if kept:
            output.append(tuple(row[:-1])+(kept,))
    return output

expected={
    119:(0,0,0,0),
    120:(242,860,126,407),
    121:(1706,12836,1300,10126),
}
records=[]
for k in (119,120,121):
    rows=base.profiles(10,k,62)
    reduced=refine(rows,10,62)
    values=(len(rows),sum(len(r[-1])for r in rows),len(reduced),sum(len(r[-1])for r in reduced))
    assert values==expected[k],(k,values)
    assert all(not(ap<=2 and aq<=2)
               for row in reduced for _,_,ap,aq,_,_ in row[-1])
    records.append({
        'dimension':10,
        'candidate_size':k,
        'profiles_before':values[0],
        'repair_tuples_before':values[1],
        'profiles_after':values[2],
        'repair_tuples_after':values[3],
        'remaining_parities':{
            f'{a}+{b}':v
            for(a,b),v in sorted(Counter(tuple(r[5:7])for r in reduced).items())
        },
    })
print(json.dumps({
    'cover_caps':{'1':2,'2':4,'3':6},
    'repair_gap_alpha2':'zero except exact C5',
    'large_ball_rule':'J>=5 and tau>=5 imply rho>=4',
    'profiles':records,
},indent=2,sort_keys=True))
