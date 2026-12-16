#!/usr/bin/env python3
"""Exact diagnostics for the analytic middle-residue theorem."""
from itertools import product, combinations
from weighted_profile_agent8 import prod_profile, diamond

def count(groups,R):
    a=tuple(x for g in groups for x in g)
    f=tuple(i for i,g in enumerate(groups) for _ in g)
    return prod_profile(a,f,2,3,R)[-1]

def check_tables():
    n=0
    for q in range(1,21):
        R=3*q+1;T=2*q*q+2*q
        table=[(((),()),T+1),(((1,),()),T+1),(((1,1),()),T-1),
               (((1,2),()),T-1),(((1,),(1,)),T),(((1,),(2,)),T),
               (((1,1),(1,)),T-1),(((1,1),(2,)),T-1),
               (((1,2),(1,)),T),(((1,1,1),()),T-3+(q==1)),
               (((1,1,2),()),T-1)]
        for g,v in table:assert count(g,R)==v,(q,g,count(g,R),v);n+=1
        table=[(((),()),3*q-1,2*q*q-2*q+1),(((1,),()),3*q,2*q*q),
               (((1,),()),3*q-1,2*q*q),(((1,1),()),3*q,2*q*q),
               (((1,2),()),3*q,2*q*q+2*q-1),(((1,),(1,)),3*q,2*q*q+q),
               (((1,),(2,)),3*q,2*q*q+q)]
        for g,r,v in table:assert count(g,r)==v,(q,g,r,count(g,r),v);n+=1
        if q<=8:
            assert sum(-2<=x[0]-x[1]<=3 for x in diamond(3,R))==27*T-1
    print('profile table:',n,'exact coefficients; 8 exact band enumerations')

def check_graphs():
    edges=[(i,j,a,b) for i,j in combinations(range(3),2) for a,b in product((1,2),repeat=2)]
    lookup={e:i for i,e in enumerate(edges)};n=0;best=100
    for m in range(1<<len(edges)):
        if any(all(m>>lookup[i,j,a[i],a[j]]&1 for i,j in combinations(range(3),2)) for a in product((1,2),repeat=3)):continue
        n+=1
        bad=[e for i,e in enumerate(edges) if not m>>i&1]
        loss=len(bad)+sum(a==b for i,j,a,b in bad)
        assert len(bad)>=4 and sum(a==b for i,j,a,b in bad)>=2
        best=min(best,loss)
    assert best==6
    print('central graphs:',n,'triangle-free labelled states, sharp loss',best)

if __name__=='__main__':check_tables();check_graphs()
