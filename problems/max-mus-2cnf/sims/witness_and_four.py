from itertools import combinations, permutations, product
from collections import Counter
M=20
N=1<<M
FULL=(1<<N)-1
HI=[(FULL//((1<<(1<<i))+1))<<(1<<i) for i in range(M)]
W=[(0,3),(1,3),(0,5),(1,5),(1,6),(1,7),(0,8),(0,9),(2,5),(3,5),
   (2,7),(3,7),(2,8),(2,9),(4,6),(4,7),(4,8),(4,9),(6,8),(6,9)]
W10=[w for i,w in enumerate(W) if i not in (5,9,14)]+[(10,12),(14,16),(10,18)]

def direct(F,n):
    full=(1<<(1<<n))-1
    fals=[sum(1<<a for a in range(1<<n) if all(((a>>(l//2))&1)==(l%2) for l in c)) for c in F]
    N=1<<len(F);u=[0]*N;hist=Counter()
    for s in range(1,N):
        bit=s&-s;u[s]=u[s^bit]|fals[bit.bit_length()-1]
        if u[s]==full:
            t=s
            while t:
                b=t&-t;t^=b
                if u[s^b]==full:break
            else:hist[s.bit_count()]+=1
    return hist

def score(F,n):
    sat=0
    for a in range(1<<n):
        mask=sum(1<<i for i,c in enumerate(F) if any(((a>>(l//2))&1)!=(l%2) for l in c))
        sat|=1<<mask
    for i,hi in enumerate(HI):sat|=(sat&hi)>>(1<<i)
    u=FULL^sat;out=u
    for i,hi in enumerate(HI):out&=~((u<<(1<<i))&hi)
    return out.bit_count()

def four():
    C=[(a,b) for a,b in combinations(range(8),2) if a//2!=b//2]
    idx={c:i for i,c in enumerate(C)}
    actions=[]
    for p in permutations(range(4)):
        for s in product(range(2),repeat=4):
            t=[2*p[l//2]+((l%2)^s[l//2]) for l in range(8)]
            actions.append([idx[tuple(sorted((t[a],t[b])))] for a,b in C])
    remain=set(combinations(range(24),4));total=0;best=0;hist=Counter()
    while remain:
        r=min(remain);orbit={tuple(sorted(act[i] for i in r)) for act in actions}
        remain-=orbit;total+=1
        F=[w for i,w in enumerate(C) if i not in r];v=score(F,4)
        hist[v]+=len(orbit)
        if v>best:best=v;bestF=F
    assert (best,total,sum(hist.values()),hist[best])==(577,57,10626,24)
    assert sum(direct(bestF,4).values())==577
    print('four variable binary exact',best,'orbits',total,'maximizing labeled',hist[best])

if __name__=='__main__':
    a=direct(W,5);b=direct(W10,10)
    assert a=={4:7,5:47,6:212,7:442,8:30}
    assert b=={4:3,5:21,6:89,7:179}
    assert {l//2 for c in W10 for l in c}==set(range(10))
    assert score(W,5)==738 and score(W10,10)==292
    print('five variable witness',a,'ten variable witness',b)
    four()
