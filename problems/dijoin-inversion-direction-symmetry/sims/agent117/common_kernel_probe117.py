#!/usr/bin/env python3
"""Literal signed-order common-radical probe, independent of count recurrences."""
from itertools import permutations
from collections import defaultdict, Counter
from random import Random
import sys
sys.path.insert(0,'base')
from test_radical143 import rank, null_basis, dot, apply, restriction_rank, cycle_data

def parameters(pi,mask,even=False):
    N=len(pi); n=N//2
    pos=[0]*N
    for j,x in enumerate(pi):pos[x]=j
    D=[]
    for i in range(N):
        row=(((mask>>i)&1)<<i)
        for j in range(N):
            if i!=j and (((i<j)!=(pos[i]<pos[j])) ^ ((i^j)&1)):
                row|=1<<j
        D.append(row)
    O=[sum(1<<j for j in range(N) if ((i%2==0 and j%2==1 and i<j) or (i%2==1 and j%2==0 and j<i))) for i in range(N)]
    E=sum(1<<j for j in range(0,N,2))
    a=n-rank([sum((((D[2*i+1]>>(2*j))&1) ^ (i>=j))<<j for j in range(n)) for i in range(n)])
    K=null_basis(D,N); d=N-len(K)
    r=len(K)-restriction_rank(O,K)
    s0=N-rank(D+[(x&E)^o for x,o in zip(D,O)]+([(1<<N)-1] if even else []))
    starts=[2*i+((mask>>i)&1) for i in pi]
    B=[(starts[i]^1,starts[(i+1)%N]) for i in range(N)]
    A=[(2*i+1,2*((i+1)%N)) for i in range(N)]
    l,o,cat=cycle_data(A,B,N)
    C=sum(((x//2)^(y//2))&1 for x,y in B)
    return d,r,a,s0,l,o,cat,C

def common_components(pi,mask):
    N=len(pi); n=N//2
    starts=[2*i+((mask>>i)&1) for i in pi]
    B=[(starts[i]^1,starts[(i+1)%N]) for i in range(N)]
    A=[(2*i+1,2*((i+1)%N)) for i in range(N)]
    par=list(range(2*N))
    def find(i):
        while par[i]!=i:i=par[i]
        return i
    for x,y in A+B:par[find(x)]=find(y)
    cross_components={find(x) for x,y in B if ((x//2)^(y//2))&1}
    aa=find(A[-1][0]); bb=find(B[-1][0])
    solitary=sum(1 for x,y in B if find(x)==bb and ((x//2)^(y//2))&1)==1
    exceptional=(pi[0]%2==0 and pi[-1]%2==1)
    normal_extra=len({aa,bb}-cross_components)
    # S=0 predicted common dimension, with the single-cross exceptional wrap.
    free=len({find(x) for x,y in A})-len(cross_components)-normal_extra
    if exceptional and solitary and aa!=bb: free+=1
    return free,len(cross_components),aa in cross_components,bb in cross_components,solitary,exceptional

def run(N,samples=0):
    rng=Random(117+N); groups=defaultdict(Counter)
    cases=((tuple(rng.sample(range(N),N)),rng.randrange(1<<N)) for _ in range(samples)) if samples else ((pi,mask) for pi in permutations(range(N)) for mask in range(1<<N))
    for pi,mask in cases:
        d,r,a,s,l,o,cat,C=parameters(pi,mask)
        assert 0<=s<=min(a,r) and a-s<=(d-r)//2,(pi,mask,d,r,a,s)
        ss,*data=common_components(pi,mask)
        if N<=6:
            assert parameters(pi,mask,even=True)[3]==ss,('exact even common',pi,mask,ss)
        compatible=(o==0 and cat=='se') or (o==2 and cat=='oo')
        if not compatible or d==N-l+1:
            assert s==ss,('common predicted',pi,mask,d,r,a,s,l,o,cat,C,ss,data)
        else:
            assert ss<=s<=ss+1,('odd extension',pi,mask,d,r,a,s,l,o,cat,C,ss,data)
        groups[d,r,a,l,o,cat,C][s]+=1
    print('N',N,'cases',sum(sum(c.values()) for c in groups.values()),'groups',len(groups),'s0 histogram',dict(sum(groups.values(),Counter())),flush=True)
    violations=[];examples=[]
    for key,c in groups.items():
        d,r,a,l,o,cat,C=key
        if max(c)>0:examples.append((key,dict(c)))
        if max(c)>max(0,a-(d-r)//2):violations.append((key,dict(c)))
    print('above minimal common',len(violations),'examples',violations[:20],flush=True)
    return groups

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 6
    run(N,int(sys.argv[2]) if len(sys.argv)>2 else 0)
