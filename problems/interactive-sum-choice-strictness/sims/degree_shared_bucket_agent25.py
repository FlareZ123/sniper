#!/usr/bin/env python3
"""Exact shared-bucket paired charges. Python 3.10+, standard library only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb,lcm
from degree_paired_agent25 import patterns

def evaluate(d, masks, a, b):
    """Two independent within-bucket orders; each color uses shared prefix probability a/(a+b)."""
    groups = [(masks[0],1)] + sorted(Counter(masks[1:]).items())
    k=len(groups); n=len(masks)
    support=[m for m,N in groups]*2
    L=lcm(*range(1,n+1)); den=L**d
    lpow=[L**i for i in range(d+1)]
    total=0
    for prefix in product(*(range(N+1) for m,N in groups)):
        count=prefix+tuple(N-i for (m,N),i in zip(groups,prefix))
        marker=0 if prefix[0] else k
        tails=[0]*(d+1); incl=[0]*(2*k)
        mass=0
        def visit(rem,used,size,w):
            nonlocal mass
            if not rem:
                w*=lpow[d-size]; mass+=w
                if used>>marker&1:
                    for j in range(1,size+1): tails[j]+=w
                    for j in range(2*k):
                        if used>>j&1: incl[j]+=w
                return
            elig=[i for i in range(k) if count[i] and rem&support[i]]
            if not elig:
                elig=[i for i in range(k,2*k) if count[i] and rem&support[i]]
            sizeE=sum(count[i] for i in elig)
            assert sizeE and L%sizeE==0
            for i in elig:
                visit(rem&~support[i],used|1<<i,size+1,w*count[i]*(L//sizeE))
        visit((1<<d)-1,0,0,1)
        assert mass==den
        # pair intersection conditional on separate selected-type sets:
        # for each type i, selected label is uniform among count[i] labels.
        numer=2*L*den*sum(tails)-L*sum(x*x for x in tails)
        numer+=sum((L//N)*p*p for N,p in zip(count,incl) if N)
        assert numer>=0
        mult=1
        for (m,N),i in zip(groups,prefix):mult*=comb(N,i)
        s=sum(prefix)
        total+=numer*mult*a**s*b**(n-s)
    return F(total,2*L*den**2*(a+b)**n)

if __name__=='__main__':
    expected={5:[(1,F(1,5)),(15,F(794310391636999,1781208836997120)),(711,F(237235593231916425330149,331538791608357381734400))],6:[(1,F(1,6)),(18,F(3550869639929,9442079539200)),(1284,F(3448718902074727,5673640683110400))]}
    for t,a,b in [(5,9,7),(6,1,1)]:
        for d in (1,2,3):
            ps=list(patterns(d,t)); mx,pat=max((evaluate(d,m,a,b),m) for m in ps)
            assert (len(ps),mx)==expected[t][d-1]
            print(t,a,b,d,len(ps),mx,float(mx),pat,flush=True)
    assert expected[5][2][1]<F(43,60)
    assert expected[6][2][1]<F(61,100)
    assert F(17,60)*25*24>7*25-6
    assert 2*F(17,60)*25>7
    print('PASS: all exact maxima and biregular threshold checks')
