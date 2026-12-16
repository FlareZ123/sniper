#!/usr/bin/env python3
from collections import defaultdict
from itertools import combinations
from random import Random
from test_sieve143 import matchings,connected,odd_cycles
from paired143 import joint,ham,onecolor_ratio,partial
from sieve143 import connected_pairs

def comps(A,B,N):
    p=list(range(N))
    def r(x):
        while p[x]!=x:x=p[x]
        return x
    for x,y in A+B:p[r(x)]=r(y)
    c=defaultdict(int)
    for x in range(N):c[r(x)]+=1
    return tuple(sorted(s//2 for s in c.values()))

def check_joint(n):
    N=2*n;A=tuple((2*i,2*i+1) for i in range(n));M=list(matchings(list(range(N))));Vs=[V for V in M if comps(A,V,N)==(n,)];D={}
    for B in M:
        t=comps(A,B,N)
        if t not in D:
            D[t]=sum(comps(B,V,N)==(n,) for V in Vs)
            assert D[t]==joint(t),(n,t,D[t],joint(t))
    print(n,len(D),len(Vs),'all cycle types PASS',flush=True)

def check_colored(n,samples):
    N=2*n;A=tuple((i,N+i) for i in range(N));Ms=list(matchings(list(range(N))))
    Vs=[M+tuple((x+N,y+N) for x,y in K) for M in Ms for K in Ms]
    ha=[connected(A,V,N) for V in Vs]
    assert sum(ha)==connected_pairs(n,N)
    rng=Random(n+143)
    for k in range(samples):
        a=list(range(2*N));rng.shuffle(a);B=tuple(zip(a[::2],a[1::2]));C=sum((x<N)!=(y<N) for x,y in B)
        hb=[connected(B,V,N) for V in Vs]
        assert sum(hb)==connected_pairs(n,C),(n,B,C,sum(hb),connected_pairs(n,C))
        both=sum(x and y for x,y in zip(ha,hb));q=onecolor_ratio(n,C)
        assert both*q.denominator<=sum(ha)*q.numerator,(n,B,C,both,q)
    print(n,samples,len(Vs),'literal one-color cap PASS',flush=True)

if __name__=='__main__':
    for n in range(1,7):check_joint(n)
    for n,s in ((1,20),(2,200),(3,150),(4,100)):check_colored(n,s)
