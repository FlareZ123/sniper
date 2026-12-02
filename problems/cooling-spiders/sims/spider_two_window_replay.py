"""Output-only two-marker DP vs independent unrestricted arm-subset DP."""
from itertools import combinations_with_replacement
from random import Random
from spider_log_mixed_check import ordinary_states,terminal_states
from spider_two_window import feasible,solve,pure_bounds,initial,pop_marker,pure_step,complete,clip
from time import perf_counter


def trace():
    # Same 4-marker terminal arrangement as the original 3-marker trace.
    # The length-8 pure extension into the phase after two future markers
    # is stored before its next endpoint is revealed, then clipped at pop.
    A=(4,1,1);B=(10,3,3);C=(26,7,7);D=(58,15,15)
    S=(15,16,16); F=(17,16);c=1
    def succ(M):return {B:(C,),C:(D,)}.get(M,())
    def move(s,L,j,i):
        q,k,z=s;w=list(z[j]);w[i]+=1
        t=(q,k,z[:j]+(tuple(w),)+z[j+1:])
        assert t in pure_step({s},L,c,F,S),(s,L,j,i,t)
        return t
    def pop(s,q,k):
        ts=[t for t in pop_marker(s,succ,c,F,S) if t[:2]==(q,k)]
        assert len(ts)==1,(s,q,k,ts)
        return ts[0]
    s=initial((A,B),False,F,S)
    s=move(s,2,1,0)
    s=pop(s,(B,C),False);s=move(s,4,1,0)
    s=move(s,8,2,0)
    s=pop(s,(C,D),True)
    s=move(s,16,2,0);s=move(s,17,3,0)
    s=pop(s,(D,),True);s=pop(s,(),True)
    assert complete(s,c,F,S),s
    # Explicit delayed clipping: phase after marker B is filled to 4,
    # then clipped to 3 when next marker is revealed. All intermediate
    # amounts are reachable using the assigned pure arm or skipping it.
    E=(22,4,4);F2=(10,10)
    q,closed,z=initial((A,B),False,F2,None)
    z=(z[0],(2,1),(4,3))
    ts=list(pop_marker((q,closed,z),lambda M:(E,),c,F2,None))
    assert any(q==(B,E) and zz[1]==(3,3) for q,k,zz in ts),ts
    return 2


def oracle(legs):
    M=W=0;states=0;data={}
    for c in (0,1):
        d=ordinary_states(legs,c);t=terminal_states(legs,c,d)
        M=max(M,max((x+y+1-c for x,y in d[-1]),default=0))
        W=max(W,max((x+y+1-c for x,y in t[-1]),default=0))
        states+=sum(map(len,d))+sum(map(len,t));data[c]=(d[-1],t[-1])
    return (M,max(M,W)),states,data


def main():
    rng=Random(20261202)
    ex=[legs for m in range(1,6) for legs in combinations_with_replacement(range(1,7),m)]
    rnd=[tuple(rng.randint(1,12) for _ in range(rng.randint(2,6))) for _ in range(50)]
    cases=ex+rnd
    n=targets=states=0;t0=perf_counter()
    for legs in cases:
        o,s,d=oracle(legs);f=solve(legs)
        assert f==o,(legs,f,o);n+=1;states+=s
        if len(legs)<=3 and max(legs)<=5 or legs in [(3,4,4),(2,5,5,5),(1,3,5),(1,2,3,4,5)]:
            for c in (0,1):
                H=max(legs)
                for x in range(H+c):
                    for y in range(H+c+1):
                        assert feasible(legs,c,(x,y))==((x,y) in d[c][0]),(legs,c,x,y,'ordinary')
                        assert feasible(legs,c,(x,y),True)==((x,y) in d[c][1]),(legs,c,x,y,'terminal')
                        targets+=2
            # Unaccelerated solver must independently agree on these cases.
            assert solve(legs,False)==o
        if n%100==0:print(n,targets,states,round(perf_counter()-t0,2),flush=True)
    print('PASS',n,'multisets',len(ex),'exhaustive',len(rnd),'random',targets,'targets',states,'unrestricted states',round(perf_counter()-t0,2),'seconds',flush=True)


if __name__=='__main__':
    print('traces',trace(),flush=True)
    main()
