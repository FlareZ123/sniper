#!/usr/bin/env python3
"""Exact adjacent-dyadic support certificate (A45).

The exclusion predicates are justified in ../im-results/dyadic7-adjacent-agent45.md.
The inherited b=6 CRT theorem is used for projected ranks. No numerical Fourier
transforms, floating-point optimization, or feasibility assumptions.
"""
from collections import Counter
import json
import sys
import dyadic_cover_next49 as cover
from dyadic_exact6_agent49 import exclude, canon

prior_lb = cover.exactlb
def improved_lb(b,p,a,q):
    if b == 6:
        return cover.target((64,p**a,q))
    return prior_lb(b,p,a,q)
cover.exactlb = improved_lb

def special(S,b,p,a,q):
    """Generalized mixed low signs + unique second-highest mean sign."""
    Z0=[(i,j) for i,j,k in S if k]
    if not Z0 or any(i>1 for i,j in Z0):
        return None
    top=[i for i,j in Z0 if j==a]
    if len(top)!=1:
        return None
    tw=top[0]
    Z={(i^tw,j) for i,j in Z0}
    low={(i^tw,j) for i,j,k in S if i<=1 and k==0}
    H=tuple(tuple(j for j in range(a+1) if (i,j,0) in S) for i in range(2,b+1))
    # A62 three-coset 2-adic product obstruction, independent of K,q.
    if p==3 and H==((1,),)*(b-1) and Z=={(0,j) for j in range(1,a+1)} and low==({(0,0),(1,1)}|{(0,j) for j in range(2,a+1)}):
        return "p3_product"
    if b<3 or a<3 or p==q:
        return None
    L=Z-{(0,a)}
    if not L:
        return None
    s=max(j for i,j in L)
    if not 1<=s<a-1 or len(L)!=s+1 or {j for i,j in L}!=set(range(s+1)):
        return None
    if len({i for i,j in L})!=2:
        return None
    if any(hh and max(hh)>=a for hh in H):
        return None
    if not any(0 in hh and all(j==0 or j>s for j in hh) for hh in H):
        return None
    if (1,a) in low and (0,a) not in low:
        return "denominator"
    if (0,a) in low and (1,a) not in low and sum((i,a-1) in low for i in range(2))==1:
        return "mean_fibres"
    return None

PROFILES = {
    (7,3,2,127,1270):(1766,33,49,{"A49":28,"rigidity":20,"p3_product":1}),
    (7,5,2,127,3302):(409,17,33,{"A49":24,"rigidity":9}),
    (7,7,2,127,6350):(498,17,33,{"A49":24,"rigidity":9}),
    (7,11,2,127,15494):(2210,17,33,{"A49":24,"rigidity":9}),
    (7,3,3,127,3554):(183974,341,1076,{"linear":576,"rigidity":174,"sign_unique":74,"missing_middle":16,"A49":8,"denominator":220,"mean_fibres":8}),
    (7,5,3,127,15998):(291736,528,19221,{"linear":18684,"rigidity":156,"sign_unique":33,"missing_middle":16,"A49":8,"denominator":316,"mean_fibres":8}),
}

def solve(exe,profile):
    b,p,a,q,T=profile
    T,n,mins=cover.search(b,p,a,q,T,exe)
    print("B&B",profile,n,"minimal masks",len(mins),flush=True)
    full=cover.expand(b,p,a,q,T,mins)
    print("Full strict masks",len(full),flush=True)
    reps=Counter(canon(S) for S in full)
    ct=Counter();residual=[]
    for S,m in sorted(reps.items()):
        status=exclude(frozenset(S),b,p,a,q)
        if status=="surviving":
            status=special(frozenset(S),b,p,a,q) or status
        ct[status]+=m
        if status=="surviving":
            cost=sum(cover.phi(2,i)*cover.phi(p,j)*cover.phi(q,k) for i,j,k in S)
            residual.append({"cost":cost,"multiplicity":m,"support":S})
    assert sum(ct.values())==len(full)
    print("COUNTS",dict(ct),flush=True)
    result={"profile":profile,"nodes":n,"minima":len(mins),"masks":len(full),"counts":dict(ct),"residual":residual}
    if profile in PROFILES:
        en,em,ef,ec=PROFILES[profile]
        assert (n,len(mins),len(full))==(en,em,ef),(n,len(mins),len(full))
        assert ct==Counter(ec) and not residual,(ct,residual)
    print("LOWER BOUND PASS" if not residual else "RESIDUAL REMAINS",profile,flush=True)
    return result

def main():
    exe=sys.argv[1]
    profiles=[tuple(map(int,sys.argv[2:7]))] if len(sys.argv)==7 else list(PROFILES)
    assert len(sys.argv) in (2,7)
    out=[solve(exe,p) for p in profiles]
    with open("dyadic7-residual-agent45.json","w") as f:
        json.dump(out,f,indent=2)
    if len(sys.argv)==2:
        assert all(not x["residual"] for x in out)
        print("SIX ADJACENT PROFILES PASS",flush=True)

if __name__=="__main__":
    main()
