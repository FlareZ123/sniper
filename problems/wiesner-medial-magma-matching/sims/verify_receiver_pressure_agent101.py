"""Exact scalar/resource checks for the receiver-request theorem.

No support census, solver verdict, or full magma exclusion is claimed.
Run with Python 3 and only the standard library.
"""
import itertools
import json

def positive(x):
    return max(0,x)

def main():
    singleton=0;pair=0;collision=0;aligned=0;layers=0
    singleton_equalities=[];pair_sums=set()
    for r in range(11):
        value=r+positive(1-r)
        assert value>=1
        if value==1:singleton_equalities.append(r)
        singleton+=1
    rank_pairs=[(r,s) for r in range(11) for s in range(11) if r!=s]
    for r,s in rank_pairs:
        value=r+s-1+positive(5-r-s)
        assert value>=4
        if value==4:pair_sums.add(r+s)
        pair+=1
    assert pair_sums==set(range(1,6))
    for t in range(9):
        requested=set(range(t))
        for owner in range(9):
            failures=sum(z!=owner for z in requested)
            for weight in (1,4):
                assert weight*failures>=weight*max(0,t-1)
                collision+=1
    # Full mixed-layer identity and disjointness of canonical requests.
    for n in range(1,6):
        for u in itertools.product(range(4),repeat=n):
            rank_cost=sum(r*a for r,a in enumerate(u))
            overlap=sum(min(u[r],u[s]) for r in range(n) for s in range(r))
            gaps=[];requests={}
            for j in range(1,max(u,default=0)+1):
                inds=tuple(r for r,a in enumerate(u) if a>=j)
                gap=sum(inds)-len(inds)*(len(inds)-1)//2
                assert gap>=0;gaps.append(gap)
                if j>=2 and len(inds) in (1,2) and len(inds) not in requests:
                    requests[len(inds)]=(j,inds,gap)
            assert rank_cost-overlap==sum(gaps)
            if len(requests)==2:
                assert requests[1][0]!=requests[2][0]
                assert len(requests[1][1])==1 and len(requests[2][1])==2
            layers+=1
    # For two aligned larger groups, reserve layer2 for their common
    # receiver-edge requests and singleton upper layers for their common loop.
    # Coefficient a is the number of such upper singleton layers (>=1).
    min_margin=10**9
    for (r,s),(t,v) in itertools.product(rank_pairs,repeat=2):
        for a,b in itertools.product(range(1,4),repeat=2):
            for edge_owner,loop_owner in itertools.product(range(3),repeat=2):
                edge_fail=(edge_owner!=0)+(edge_owner!=1)
                loop_fail=(loop_owner!=0)+(loop_owner!=1)
                lhs=(r+s-1)+(t+v-1)+a*r+b*t
                if edge_owner!=0:lhs+=positive(5-r-s)
                if edge_owner!=1:lhs+=positive(5-t-v)
                if loop_owner!=0:lhs+=positive(1-r)
                if loop_owner!=1:lhs+=positive(1-t)
                rhs=4*edge_fail+loop_fail
                assert lhs>=rhs
                assert rhs>=5
                if edge_owner==2:assert rhs>=9
                if edge_owner==2 and loop_owner==2:assert rhs==10
                min_margin=min(min_margin,lhs-rhs);aligned+=1
    assert min_margin==0
    print(json.dumps({
        'singleton_rank_cases':singleton,
        'singleton_equality_ranks':singleton_equalities,
        'two_row_rank_cases':pair,
        'two_row_equality_rank_sums':sorted(pair_sums),
        'physical_colour_collision_cases':collision,
        'exact_layer_vectors':layers,
        'aligned_two_colour_cases':aligned,
        'aligned_minimum_integer_margin':min_margin,
        'status':'PASS',
        'scope':'local exact integer resource checks; no full table exclusion'
    },sort_keys=True,indent=2))

if __name__=='__main__':main()
