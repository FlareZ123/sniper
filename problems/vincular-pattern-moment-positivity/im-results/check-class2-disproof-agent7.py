#!/usr/bin/env python3
from fractions import Fraction as Q
import itertools

def counts(n):
    p=[0]*(n*(n-1)//2+1)
    for perm in itertools.permutations(range(n)):
        k=sum(1 for j in range(1,n-1) if perm[j]>perm[j+1]
              for i in range(j) if perm[i]<perm[j+1])
        p[k]+=1
    return p

def main():
    ps=[counts(n) for n in range(8)]
    checks=0
    for q in (Q(0),Q(1,10),Q(1,4),Q(1),Q(2)):
        moments=[sum(c*q**i for i,c in enumerate(p)) for p in ps]
        s=[Q(1)]
        for n in range(7):
            assert sum(c*moments[k] for k,c in enumerate(s))==moments[n+1]
            checks+=1
            k=n+1;ns=[Q(0)]*(len(s)+1)
            for i,c in enumerate(s):
                ns[i]+=(1-q**k)*c;ns[i+1]+=c
            ns[-1]+=q**k;s=ns
    assert Q(5,15876)-100*Q(1,10**7)>Q(1,4000)
    assert Q(24,10**7-2)<Q(1,256000)
    assert Q(3,128)*Q(1,6000)==Q(1,256000)
    assert Q(13,9)*Q(3,2)<3
    assert 1+Q(3,2)*Q(1,3)==Q(3,2)
    print("PASS:",checks,"exact rank identities and rational bounds")
if __name__=="__main__":main()
