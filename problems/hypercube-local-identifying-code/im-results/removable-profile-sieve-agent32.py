#!/usr/bin/env python3
"""Exact Q10 profiles: sharp alpha-three cover, exact alpha-two gap, and small-removal certificates.

Run from any directory:
    python removable-profile-sieve-agent32.py
or pass the exact Agent 17 census file as the first argument.

All profile arithmetic is integral. The script prints a JSON summary.
"""
from collections import Counter
from math import comb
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

@lru_cache(None)
def edge_max(a,m):
    """Erdos-Gallai maximum edges given a matching-number cap."""
    if a<=2*m+1:
        return comb(a,2)
    return max(comb(2*m+1,2),comb(m,2)+m*(a-m))

@lru_cache(None)
def overlap_possible(n,s,Omax,alpha,tau):
    if s==0:
        return tau==0
    J=ball_size_lower(n,s,Omax,alpha)
    for b in range(J,min(n,s)+1):
        if b==1:
            if tau==s and alpha==s and Omax>=n*s:
                return True
            continue
        a=s-b
        if tau>1+base.B(a,min(alpha,a)):
            continue
        m=min(a//2,a-tau+1)
        if m<0 or a-2*m>alpha:
            continue
        M=1+comb(b,2)+min(2*edge_max(a,m),n*a//2)+2*a
        if M>=n*s-Omax:
            return True
    return False

def rho_lower(n,s,Omax,alpha,tau):
    if not overlap_possible(n,s,Omax,alpha,tau):
        return None
    rho=alpha
    if alpha<=1:
        rho=max(rho,tau)
    elif alpha==2:
        # Only an exact C5 permits positive gap; its overlap is >=5*n-10.
        if not(s==5 and tau==3 and Omax>=5*n-10):
            rho=max(rho,tau)
        # Exact alpha=2,tau=4: two separated tetrahedra or a five-face set.
        if tau==4:
            if s!=8 and s<11:
                return None
            if s>=11:
                rho=max(rho,s-4)
    elif alpha==3:
        rho=max(rho,tau-1)
    # Exact Q10 four-anchor branch certificate.
    if n==10 and alpha==4 and tau>=8:
        rho=max(rho,5)
    # Universal small-removal theorem: analytic reductions and finite certificates.
    if tau>=5:
        rho=max(rho,4)
    # At alpha<=3, the six-word equality case also forces rho>=5.
    threshold=6 if alpha<=3 else 7
    if tau>=6 and ball_size_lower(n,s,Omax,alpha)>=threshold:
        rho=max(rho,5)
    return rho

def spectral_edge_lower(M):
    return max(0,(2*M*(3*M-128)+(250 if M%2 else 0)+127)//128)

@lru_cache(None)
def internal_extra_edges(l,R,n=10):
    dp=[0]*(R+1)
    for j in range(3,l+3):
        dp=[max(dp[r-z]+min(j-2,comb(z+2,2)-1)
                for z in range(min(r,n-2)+1)) for r in range(R+1)]
    return dp[R]

@lru_cache(None)
def spectral_noniso_upper(n,M,t,l,R):
    if R<0:
        return -1
    return M-t+max(internal_extra_edges(l,d,n)+comb(R-d,2)
                   for d in range(R+1))

def refine(rows,n,K):
    output=[]
    for row in rows:
        i,t,l,ip,iq,a,b,P,Q,op,oq,combos=row
        # Q10 spectral edge bound with no cross-component distance-two pair.
        if n==10:
            if spectral_edge_lower(b-iq)>spectral_noniso_upper(n,b-iq,t,l,P-op):
                continue
            if spectral_edge_lower(a-ip)>spectral_noniso_upper(n,a-ip,t,l,Q-oq):
                continue
            extra=l*(l+1)//2
            if P<=1 and b*(3*b-128)>64*(b-iq-t+extra):
                continue
            if Q<=1 and a*(3*a-128)>64*(a-ip-t+extra):
                continue
        kept=[]
        for mp,mq,alpha_p,alpha_q,cover_p,cover_q in combos:
            possible=False
            for tau_p in range((ip+n-1)//n,cover_p+1):
                for tau_q in range((iq+n-1)//n,cover_q+1):
                    rho_p=rho_lower(n,ip,Q,alpha_p,tau_p)
                    rho_q=rho_lower(n,iq,P,alpha_q,tau_q)
                    if rho_p is None or rho_q is None:
                        continue
                    if a+tau_q-rho_p>=K and b+tau_p-rho_q>=K:
                        possible=True
            if possible:
                kept.append((mp,mq,alpha_p,alpha_q,cover_p,cover_q))
        if kept:
            output.append(tuple(row[:-1])+(kept,))
    return output

expected={
    119:(0,0,0,0),
    120:(242,860,0,0),
    121:(1706,12836,526,2801),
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
    'repair_gap_alpha3':'at most one',
    'alpha2_tau4':'s=8 with rho=4, or s>=11 with rho=s-4',
    'small_removal_rule':'tau>=5 implies rho>=4',
    'large_ball_rule':'tau>=6 and (J>=7 or (alpha<=3 and J>=6)) imply rho>=5',
    'largest_ball_residual_matching':True,
    'q10_four_anchor_rule':'rho<=4 implies tau<=7',
    'q10_spectral_small_overlap':True,
    'q10_spectral_nonisolates_collision_budget':True,
    'profiles':records,
},indent=2,sort_keys=True))
