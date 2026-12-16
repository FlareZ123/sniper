#!/usr/bin/env python3
"""Exact witness and deficit-identity replay; Python standard library only."""
from collections import Counter
import random

N = 102
A = (0,1,4,43,54,71,74,85,98,100)
B = (0,2,10,22,34,40,47,55,66,89)
SETS = [frozenset((v+s)%N for v in T) for T in (A,B) for s in range(N)]
WITNESS = [201,134,151,20,199,98,64,130,10,77,203,171,39,86,57,76,31,72,106,172,125]
NEAR20 = [12,24,73,5,23,100,14,58,67,39,92,101,82,48,42,32,91,57,80,33]
NEAR19 = [30,20,180,149,43,92,134,158,129,52,117,88,67,55,76,138,132,175,8]
ENERGY97 = [169,146,142,166,38,22,60,17,149,39,163,72,147,121,55,96,125,152,32]

def signatures(ids):
    assert len(set(ids)) == len(ids)
    return [sum(1<<j for j,s in enumerate(ids) if v in SETS[s]) for v in range(N)]

def stats(ids):
    sig = signatures(ids)
    c = Counter(sig)
    sigma = 11*len(ids) + c[0] - (len(c)-(0 in c and c[0]>0)) - N
    E = sum(max(0,s.bit_count()-2)*n for s,n in c.items())
    D = sum(n-1 for s,n in c.items() if s.bit_count()>=2)
    M = len(ids)-sum(s.bit_count()==1 for s in c)
    assert sigma == E+D+M
    return sigma,c,sig

def pairs(c):
    return sum(n*(n-1)//2 for n in c.values())

def main():
    s,c,_ = stats(WITNESS)
    assert len(c)==102 and pairs(c)==0
    assert Counter(z.bit_count() for z in c)=={0:1,1:19,2:61,3:16,4:4,5:1}
    assert s==29
    assert pairs(stats(NEAR20)[1])==1
    assert pairs(stats(NEAR19)[1])==4
    _,_,sig=stats(ENERGY97)
    w=[x.bit_count() for x in sig]
    assert max(w)==3 and sum(x*(x-1)//2 for x in w)==97
    assert min(sum(w[v]-1 for v in SETS[s]) for s in ENERGY97)>=9
    rng=random.Random(437789)
    for _ in range(10000):
        ids=rng.sample(range(204),rng.randrange(2,20))
        j=rng.randrange(1,len(ids))
        assert stats(ids)[0]>=stats(ids[:j])[0]+stats(ids[j:])[0]
        q,c,sig=stats(ids[:-1])
        S=SETS[ids[-1]]
        h=sum(sig[v]==0 for v in S)
        hit=Counter(sig[v] for v in S if sig[v])
        b=sum(n<c[z] for z,n in hit.items())
        assert stats(ids)[0]-q==11-h-b-int(h>0)
    print("21-translate witness, near witnesses, overlap 97 and 10000 exact invariant checks PASS")
if __name__=="__main__":
    main()
