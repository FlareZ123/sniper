"""Independent exact graph-state cooling solver; no pivot or capacity lemmas.
Compare directly with the pinned Agent24 reference implementation.
"""
from functools import lru_cache
from itertools import combinations_with_replacement
import random
import sys
import time
from spider_polynomial import solve


def graph_state(legs):
    N=1+sum(legs)
    nb=[1<<u for u in range(N)]
    p=1
    for L in legs:
        u=0
        for _ in range(L):
            v=p;p+=1
            nb[u]|=1<<v;nb[v]|=1<<u
            u=v
    full=(1<<N)-1
    @lru_cache(None)
    def rec(mask):
        if mask==full:return 0,0
        expanded=mask
        x=mask
        while x:
            z=x&-x;x-=z
            expanded|=nb[z.bit_length()-1]
        if expanded==full:return 0,1
        M=CL=0
        x=full^expanded
        while x:
            z=x&-x;x-=z
            m,t=rec(expanded|z)
            M=max(M,m+1);CL=max(CL,t+1)
        return M,CL
    value=rec(0)
    return value,rec.cache_info().currsize


def partitions(total,minimum=1):
    if total==0:
        yield ()
    else:
        for a in range(minimum,total+1):
            for tail in partitions(total-a,a):yield (a,)+tail


def main(limit=14,random_count=50):
    ncases=nstates=terminal=0;t=time.monotonic()
    for N in range(1,limit+1):
        c=0
        for legs in partitions(N-1):
            expected,states=graph_state(legs)
            got=solve(legs)
            assert got==expected,(legs,got,expected)
            ncases+=1;c+=1;nstates+=states;terminal+=got[1]>got[0]
        print('N',N,'cases',c,'total_cases',ncases,'states',nstates,'terminal',terminal,'seconds',round(time.monotonic()-t,3),flush=True)
    rng=random.Random(4791708)
    for i in range(random_count):
        m=rng.randint(3,8)
        legs=tuple(sorted(rng.randint(1,7) for _ in range(m)))
        if sum(legs)>22:continue
        expected,states=graph_state(legs)
        got=solve(legs)
        assert got==expected,(legs,got,expected)
        ncases+=1;nstates+=states;terminal+=got[1]>got[0]
    print('PASS',ncases,nstates,terminal,flush=True)

if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 14,int(sys.argv[2]) if len(sys.argv)>2 else 50)
