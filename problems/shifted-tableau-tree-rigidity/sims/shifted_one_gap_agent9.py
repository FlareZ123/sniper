#!/usr/bin/env python3
"""Exact recurrence checks for the one-gap scalar separation proof.
Finite exceptional cases are exhaustive after the parameter-clipping lemma.
The width sweep is a diagnostic only.
"""
from collections import defaultdict
from itertools import permutations, combinations
from shifted_reflection_agent9 import total, reflect


def shape(h, m, r):
    w=h+m+r-1
    return ((1<<w)-1)^(((1<<m)-1)<<(h-1))


def sig(t, K):
    return tuple(total(shape(*t),k) for k in range(1,K+1))


def exception_tables():
    # K-clipping: parameters >= K have no influence through degree K.
    aS=[(1,c,2) for c in range(4,7)]
    aT=[(3,1,3),(3,3,1)]
    A={sig(t,6)[4:] for t in aS}
    AT={sig(t,6)[4:] for t in aT}
    assert A=={(130,417),(131,427),(131,428)}
    assert AT=={(130,425),(126,392)} and not A&AT
    B={sig(t,6)[5] for b in (5,6) for c in range(b,7)
       for t in set(permutations((2,b,c))) if t[0]!=2}
    assert sig((2,4,4),6)[5]==1027 and B=={1030,1031,1032}
    C={sig(t,5)[3:] for c in range(3,6)
       for t in set(permutations((1,2,c))) if t[0]!=1}
    assert sig((1,2,2),5)[3:]==(34,96) and (34,96) not in C
    E={sig((1,c,1),5)[3:] for c in range(3,6)}
    ES={sig(t,5)[3:] for t in [(2,1,1),(1,1,2)]}
    assert E=={(21,52),(22,56),(22,57)} and ES=={(21,51),(21,54)} and not E&ES
    print('finite exceptional tables PASS', 'A',sorted(A),sorted(AT),
          'B',sorted(B),'C',sorted(C),'E',sorted(E),sorted(ES))
    total.cache_clear()


def analytic_exception_test():
    count=0
    for b in range(2,12):
        s=shape(1,b,b+1)
        for C in (b+2,b+3,b+4):
            t=shape(1,C,b)
            n=b+3
            assert all(total(s,k)==total(t,k) for k in range(n))
            assert total(s,n)-total(t,n)==-n+(C==b+2)
            count+=1
        total.cache_clear()
    print('unbounded exceptional formula D PASS',count)


def sweep(W=15):
    ncases=0
    for w in range(1,W+1):
        states=[(1<<j)-1 for j in range(w+1)]
        for h in range(1,w+1):
            for m in range(1,w-h+1):
                for r in range(1,w-h-m+2):
                    states.append(shape(h,m,r))
        assert len(states)==len(set(states))
        gs=[states]
        d=0
        while gs:
            d+=1
            new=[]
            for g in gs:
                by=defaultdict(list)
                for s in g:
                    by[total(s,d)].append(s)
                new.extend(x for x in by.values() if len(x)>1)
            gs=new
            if d==w and w>=5:
                for g in gs:
                    for s,t in combinations(g,2):
                        assert reflect(s)==t or ((s&(s+1))==0 and (t&(t+1))==0),(w,s,t)
            assert d<=(3*w+1)//2, (w,d,gs)
        assert d==(3*w+1)//2
        ncases+=len(states)
        total.cache_clear()
        print('one-gap/staircase width',w,'states',len(states),'separation',d,flush=True)
    print('one-gap/staircase exact width sweep PASS',ncases)

if __name__=='__main__':
    exception_tables()
    analytic_exception_test()
    sweep()
