"""Compare logarithmic-marker solver against unrestricted common-order DP."""
from spider_quasipoly import solve,feasible,pure_feasible
from spider_log_mixed_check import ordinary_states,terminal_states
from itertools import combinations_with_replacement
from random import Random


def main():
    n=targets=0
    for m in range(2,5):
        for legs in combinations_with_replacement(range(1,6),m):
            M=W=0
            for c in (0,1):
                d=ordinary_states(legs,c);t=terminal_states(legs,c,d)
                M=max(M,max((x+y+1-c for x,y in d[-1]),default=0))
                W=max(W,max((x+y+1-c for x,y in t[-1]),default=0))
                # Check every target for a few diverse instances, including impossible targets.
                if legs in [(1,2),(3,4,4),(2,5,5,5),(1,3,5)]:
                    H=max(legs)
                    for x in range(H+c):
                        for y in range(H+c+1):
                            assert feasible(legs,c,(x,y))==((x,y) in d[-1]),(legs,c,x,y)
                            assert feasible(legs,c,(x,y),True)==((x,y) in t[-1]),(legs,c,x,y,'terminal')
                            targets+=2
            assert solve(legs)==(M,max(M,W)),(legs,solve(legs),M,W)
            n+=1
    print('solver multisets',n,'target checks',targets,flush=True)
    rng=Random(20261202)
    for _ in range(40):
        legs=tuple(rng.randint(1,9) for _ in range(rng.randint(2,5)))
        M=W=0
        for c in (0,1):
            d=ordinary_states(legs,c);t=terminal_states(legs,c,d)
            M=max(M,max((x+y+1-c for x,y in d[-1]),default=0))
            W=max(W,max((x+y+1-c for x,y in t[-1]),default=0))
        assert solve(legs)==(M,max(M,W)),(legs,solve(legs),M,W)
    print('random solver checks 40',flush=True)


if __name__=='__main__':main()
