"""Independent exact checks of shortest-witness deletion/branching lemma.
All decisions use integer or Fraction arithmetic; no statistical premise.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
import random


def require(c, label):
    if not c:
        raise RuntimeError(label)


def inspect(n, edges, ps):
    edges=sorted(set(edges),key=lambda e:(e.bit_count(),e))
    good=[s for s in range(1<<n) if all(s&e for e in edges)]
    images=set()
    count=0
    short={}
    weighted={}
    for probs in ps:
        weights=[]
        for s in range(1<<n):
            v=Q(1)
            for i,p in enumerate(probs):
                v*=p if s>>i&1 else 1-p
            weights.append(v)
        short[probs]=[[Q(0) for _ in range(n+1)] for _ in range(n+1)]
        weighted[probs]=[Q(0) for _ in range(n+1)]
        for s in good:
            witnesses={}
            for i in range(n):
                ds=[e.bit_count() for e in edges if e&s==1<<i]
                if ds:
                    witnesses[i]=min(ds)
            for K in range(1,n+1):
                x=sum(d<=K for d in witnesses.values())
                for t in range(x+1):
                    short[probs][K][t]+=weights[s]*comb(x,t)
            for t in range(len(witnesses)+1):
                for T in combinations(witnesses,t):
                    w=weights[s]
                    for i in T:
                        w*=(1-probs[i])/(probs[i]*witnesses[i])
                    weighted[probs][t]+=w
                    if probs!=ps[0]:
                        continue
                    base=s-sum(1<<i for i in T)
                    u=base
                    left=set(T)
                    advice=[]
                    for _ in range(t):
                        e=next(e for e in edges if not e&u)
                        candidates=[i for i in left if e>>i&1]
                        require(candidates,'no restore candidate')
                        i=min(candidates)
                        require(e.bit_count()<=witnesses[i],'shortest clause exceeds witness')
                        advice.append(i)
                        u|=1<<i
                        left.remove(i)
                    require(u==s and not left,'decoder')
                    key=(base,tuple(advice))
                    require(key not in images,'noninjective')
                    images.add(key)
                    count+=1
        require(all(v<=1 for v in weighted[probs]),'weighted factorial moment')
        if len(set(probs))==1:
            p=probs[0]
            for K in range(1,n+1):
                for t in range(n+1):
                    require(short[probs][K][t]<=(Q(K)*p/(1-p))**t,'short factorial moment')
    return len(good),count


def main():
    rng=random.Random(822026)
    total=nc=ni=0
    for n in range(2,8):
        families=[[],[1<<i for i in range(n)],[(1<<n)-1]]
        for k in range(1,n+1):
            layer=[s for s in range(1,1<<n) if s.bit_count()>=k]
            for _ in range(5):
                families.append(rng.sample(layer,min(len(layer),rng.randrange(1,2*n+1))))
        ps=[(Q(1,2),)*n,(Q(2,3),)*n,tuple(Q(i+1,i+3) for i in range(n))]
        for edges in families:
            good,images=inspect(n,edges,ps)
            total+=1;nc+=good;ni+=images
    print(f'PASS: {total} hypergraphs, {nc} good assignments, {ni} distinct deletion images; exact uniform/nonidentical-p factorial moments.')

if __name__=='__main__':
    main()
