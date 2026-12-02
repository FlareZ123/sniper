"""Exact local regression for diagonal transport.
All transitions are generated from the matching constraints, not wave formulas.
"""
from functools import lru_cache
from itertools import combinations


def check(a, max_h=3):
    full=(1<<a)-1
    independent=[e for e in range(full+1) if not e & (e<<1)]
    @lru_cache(None)
    def trans(e, old, h):
        free=full^e
        out=[]
        def visit(i,z):
            if i>=a:
                if not z:
                    return
                uncovered=free^(z|(z<<1))
                for holes in combinations([j for j in range(a) if uncovered>>j&1],h):
                    nxt=uncovered^sum(1<<j for j in holes)
                    if not nxt&(nxt<<1):
                        out.append((nxt,z))
                return
            visit(i+1,z)
            if i+1<a and (free>>i)&3==3 and not old>>i&1:
                visit(i+2,z|(1<<i))
        visit(0,0)
        return tuple(out)
    @lru_cache(None)
    def run(e,o):
        return max([0]+[1+run(v,z) for v,z in trans(e,o,0)])
    @lru_cache(None)
    def terminal(e,o):
        if not e:
            return 0
        return max([-1000]+[1+terminal(v,z) for v,z in trans(e,o,0)])
    @lru_cache(None)
    def streak(e,o,u,step):
        v=u+step
        if not 0<=v<=a-2:
            return 0
        return max([0]+[1+streak(n,z,v,step) for n,z in trans(e,o,0) if z>>v&1])
    counts=[0]*(max_h+1)
    maxima=[0]*(max_h+1)
    terminal2=0
    term_count=0
    for e in independent:
        for h in range(1,max_h+1):
            for v,z in trans(e,0,h):
                counts[h]+=1
                L,R=run(e,z),run(v,z)
                T=L+R+1
                maxima[h]=max(maxima[h],T)
                assert T<=a-1+h,(a,h,e,v,z,L,R)
                holes=full^(e|v|z|(z<<1))
                u=z.bit_length()-1
                t=min(streak(e,z,u,1),streak(v,z,u,1))
                assert all(holes>>(u+2*j)&1 for j in range(1,t+1)),(a,h,e,v,z,t)
                l=(z&-z).bit_length()-1
                t=min(streak(e,z,l,-1),streak(v,z,l,-1))
                assert all(l+1-2*j>=0 and holes>>(l+1-2*j)&1 for j in range(1,t+1)),(a,h,e,v,z,t)
                if h==2 and a in (8,9,10):
                    R0=terminal(v,z)
                    if R0>=0:
                        term_count+=1
                        terminal2=max(terminal2,L+R0+1)
    if a in (8,9,10):
        assert terminal2=={8:6,9:6,10:7}[a]
        assert terminal2<a
    return counts[1:],maxima[1:],term_count,terminal2


if __name__=='__main__':
    total=0
    for a in range(3,14):
        counts,maxima,tc,tm=check(a)
        total+=sum(counts)
        print(a,counts,maxima,tc,tm,flush=True)
    print('PASS:',total,'central transitions')
