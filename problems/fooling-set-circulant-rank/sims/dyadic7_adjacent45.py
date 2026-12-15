#!/usr/bin/env python3
"""Exact adjacent and higher-dyadic support certificate (A45).

The exclusion predicates are justified in ../im-results/dyadic7-adjacent-agent45.md.
The inherited b=6 CRT theorem is used for projected ranks. No numerical Fourier
transforms, floating-point optimization, or feasibility assumptions.
"""
from collections import Counter
import json
import sys
import dyadic_cover_next49 as cover
from dyadic_exact6_agent49 import exclude, canon

prior_lb=cover.exactlb
def improved_lb(b,p,a,q):
    if b==6:return cover.target((64,p**a,q))
    return prior_lb(b,p,a,q)
cover.exactlb=improved_lb

def signed_arch(S,b,p,a,q):
    if b<3 or a<2 or p==q:return None
    Z0=[(i,j) for i,j,k in S if k]
    if not Z0 or any(i>1 for i,j in Z0):return None
    j=max(j for i,j in Z0);top=[i for i,l in Z0 if l==j]
    if len(top)!=1:return None
    tw=top[0];Z={(i^tw,l) for i,l in Z0};low={(i^tw,l) for i,l,k in S if i<=1 and k==0}
    H=tuple(tuple(l for l in range(a+1) if (i,l,0) in S) for i in range(2,b+1))
    # A62 three-coset 2-adic product obstruction, independent of K,q.
    if p==3 and H==((1,),)*(b-1) and Z=={(0,l) for l in range(1,a+1)} and low==({(0,0),(1,1)}|{(0,l) for l in range(2,a+1)}):
        return 'p3_product'
    # General high q signed transform on the origin subgroup.
    d=max((l for hh in H for l in hh),default=0)
    if 1<d<a:
        L={(i,l) for i,l in Z if l<=d};U={(i,l) for i,l in Z if l>d}
        r=max((l for i,l in L),default=-1)
        if (1<=r<d and len(L)==r+1 and {l for i,l in L}==set(range(r+1)) and len({i for i,l in L})==2 and len(U)==a-d and {l for i,l in U}==set(range(d+1,a+1)) and any(all(l==0 or l>r for l in hh) for hh in H)):
            signs={l:{i for i in range(2) if (i,l) in low} for l in range(d+1,a+1)}
            if any(not x for x in signs.values()):return 'missing_high_mean'
            if all(len(x)==1 for x in signs.values()):
                if any((1-i,l) in low for i,l in U):return 'denominator'
                if len({i for i,l in U})==2:return 'high_sign_parseval'
                if sum((i,d) in low for i in range(2))<=1:return 'mean_fibres'
    # q highest level below top P, and high X misses it.
    if j<a and not any(j in hh for hh in H):
        L=Z-{(0,j)};r=max((l for i,l in L),default=-1)
        if (0<=r<j-1 and len(L)==r+1 and {l for i,l in L}==set(range(r+1)) and any(all(l==0 or l>r for l in hh) for hh in H) and any(sum((i,l) in low for i in range(2))<=1 for l in range(j+1,a+1))):
            return 'outer_high_mean'
    return None

def special(S,b,p,a,q):
    # Subgroup restriction may cancel coefficients; the proof uses allowed
    # supports (absence and permitted unique sign), not exact nonvanishing.
    for cut in range(a-1):
        P=frozenset((i,max(0,j-cut),k) for i,j,k in S)
        z=signed_arch(P,b,p,a-cut,q)
        if z:return z if not cut else 'projected_'+z
    return None

PROFILES = {
    (7,3,2,127,1270):(861,33,49),
    (7,5,2,127,3302):(227,17,33),
    (7,7,2,127,6350):(204,17,33),
    (7,11,2,127,15494):(716,17,33),
    (7,3,3,127,3554):(7582,341,1076),
    (7,5,3,127,15998):(8466,528,19221),
    (7,3,4,127,10406):(150000,3659,51965),
}

def solve(exe,profile,reference=None):
    b,p,a,q,T=profile
    T,n,mins=cover.search(b,p,a,q,T,exe)
    print("B&B",profile,n,"minimal masks",len(mins),flush=True)
    full=cover.expand(b,p,a,q,T,mins)
    print("Full strict masks",len(full),flush=True)
    if reference and a<=3:
        _,_,old=cover.search(b,p,a,q,T,reference)
        assert full==cover.expand(b,p,a,q,T,old),profile
        print("EXACT REFERENCE SET AGREEMENT",profile,flush=True)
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
        assert (n,len(mins),len(full))==PROFILES[profile],(n,len(mins),len(full))
        assert not residual,(ct,residual[:5])
    print("LOWER BOUND PASS" if not residual else "RESIDUAL REMAINS",profile,flush=True)
    return result

def main():
    exe=sys.argv[1]
    reference=None
    if len(sys.argv)==4 and sys.argv[2]=='--reference':
        profiles=list(PROFILES);reference=sys.argv[3]
    elif len(sys.argv)==7:profiles=[tuple(map(int,sys.argv[2:7]))]
    else:
        assert len(sys.argv)==2
        profiles=list(PROFILES)
    out=[solve(exe,p,reference) for p in profiles]
    with open("dyadic7-residual-agent45.json","w") as f:json.dump(out,f,indent=2)
    if len(profiles)==7:
        assert all(not x["residual"] for x in out)
        print("SEVEN ADJACENT PROFILES PASS",flush=True)

if __name__=="__main__":main()
