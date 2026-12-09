#!/usr/bin/env python3
"""Exact stable numerical semigroup gap certificates through b=38.
Depends on verify_prime_plateaus_agent54.py, no third-party packages.
"""
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm
from verify_prime_plateaus_agent54 import C_TABLE, C39, minimum_deficit, min_count

# b, previous plateau a, minimum count J, forced generators;
# b itself is forced by strict residual jump, not an extra residual test.
ROWS = [(4,3,1,(1,)), (5,4,1,(2,3)), (7,5,4,(1,)), (9,7,6,(1,)),
        (11,9,7,(2,5)), (13,11,8,(3,4)), (16,13,10,(1,)),
        (17,16,10,(2,5)), (19,17,9,(4,6,13)), (20,19,15,(2,3)),
        (22,20,15,(1,)), (23,22,13,(2,3)), (25,23,15,(4,6,25)),
        (29,25,16,(2,3)), (35,29,22,(1,)), (37,35,26,(1,)), (38,37,22,(1,))]
EXPECTED = {
    5: [(1,)], 11: [(1,3)], 13: [(1,2,5)], 17: [(1,3)],
    19: [(1,2,3,5,7,11),(1,2,3,5,9)], 23: [(1,)],
    25: [(1,2,3,5),(1,3,5,7)], 29: [(1,)]}

def residual_data(b, gaps):
    den=list(range(2,b))+[b+h for h in sorted(set(gaps))]
    L=lcm(*den);C=C_TABLE[b-1];upper=L//C
    r=minimum_deficit(den,upper)
    assert r is not None, (b,gaps)
    val=Fraction(L,r)
    if val != C:
        assert val>C
        return val,None
    assert L%C==0
    return val,min(min_count(den,L//C,y) for y in [1]+den)

def gaps_of(gens):
    # Stop when a full block of m consecutive members is reachable.
    # Addition of generator m implies all larger integers are reachable.
    m=min(gens); assert gcd(*gens)==1
    reach=[True];run=1;gaps=[]
    while run<m:
        n=len(reach);ok=any(g<=n and reach[n-g] for g in gens)
        reach.append(ok)
        if ok:run+=1
        else:gaps.append(n);run=0
    return tuple(gaps)

def semigroup(gaps):
    F=max(gaps,default=0);G=set(gaps);members=set(range(F+1))-G
    return not any(x+y in G for x in members for y in members)

def verify():
    total=0;lines=0
    assert [b for b,_,_,_ in ROWS] == [b for b in range(4,38) if C_TABLE[b]>C_TABLE[b-1]]+[38]
    for b,a,J,gens in ROWS:
        C=C_TABLE[b-1];beta=Fraction(C,b)
        assert residual_data(b,())==(C,J)
        assert Fraction(C_TABLE[a-1],a)<beta<C39/39
        assert all(Fraction(C_TABLE[c-1],c)>beta for c in range(a+1,39) if c!=b)
        for h in gens:
            if h==b:continue
            v,j=residual_data(b,(1,h))
            assert v>C,(b,h,v,j)
        base=gaps_of(gens);g=gcd(b,C);maximal=[];tested=0
        for size in range(len(base),0,-1):
            for gaps in combinations(base,size):
                if not any(q%g==0 for q in gaps) or not semigroup(gaps):continue
                if any(set(gaps)<=set(M) for M in maximal):continue
                v,j=residual_data(b,gaps);tested+=1
                if v==C and j==J:maximal.append(gaps)
        assert maximal==EXPECTED.get(b,[]),(b,maximal)
        qs=sorted(set(q for G in maximal for q in G if q%g==0))
        total+=tested;lines+=len(qs)
        print('b=',b,'J=',J,'forced=',gens,'base=',base,'maximal=',maximal,'q=',qs,'tests=',tested,flush=True)
    assert lines==18
    print('PASS:',len(ROWS),'critical slopes,',total,'maximality tests,',lines,'possible arithmetic lines')

if __name__ == '__main__':
    verify()
