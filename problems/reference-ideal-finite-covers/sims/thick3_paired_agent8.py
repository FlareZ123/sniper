#!/usr/bin/env python3
"""Exact coefficient tests for paired-radius envelope theorem."""
from thick3_middle_agent8 import count
from weighted_profile_agent8 import diamond

GROUPS=[((),()),((1,),()),((1,1),()),((1,2),()),((1,),(1,)),((1,),(2,)),
        ((1,1),(1,)),((1,1),(2,)),((1,2),(1,)),((1,1,1),()),((1,1,2),())]

def check():
    n=0
    for q in range(1,31):
        H=4*q*q+4*q
        vals=[H+2,H+2,H,H,H+1,H+1,H-2,H-2,H-1,H-6+2*(q==1),H-4+int(q==1)]
        for g,v in zip(GROUPS,vals):
            assert count(g,3*q)+count(g,3*q+2)==v,(q,g,v)
            n+=1
        for m,g in [(1,((1,),())),(2,((),()))]:
            assert count(g,3*q-m)+count(g,3*q+2-m)<=H
            n+=1
        for g in GROUPS[:6]:
            assert count(g,3*q-1)+count(g,3*q+1)<=H-2 or g==((1,),())
            n+=1
        assert count(((1,),()),3*q-2)+count(((1,),()),3*q)<=H-2
        assert count(((),()),3*q-3)+count(((),()),3*q-1)<=H-2
        n+=2
        if q>=2:
            T=4*q*q;vals=[T+2,T,T-2,T,T,T,T-3,T-3,T-3,T-6,T-6]
            for g,v in zip(GROUPS,vals):
                assert count(g,3*q-1)+count(g,3*q)==v,(q,g,v)
                n+=1
            for m,g,v in [(1,((1,),()),T-2*q+1),(2,((),()),T-4*q+2)]:
                assert count(g,3*q-1-m)+count(g,3*q-m)==v<=T-2
                n+=1
    def band(R):return sum(-2<=x[0]-x[1]<=3 for x in diamond(3,R))
    for q in range(1,9):
        assert band(3*q)+band(3*q+2)==108*q*(q+1)+10
        if q>=2:assert band(3*q-1)+band(3*q)==108*q*q-26
    print('paired-radius tables:',n,'exact checks; 15 paired band enumerations')
if __name__=='__main__':check()
