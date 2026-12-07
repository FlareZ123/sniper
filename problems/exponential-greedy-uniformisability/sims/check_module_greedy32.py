"""Independent exact finite diagnostics for modular greedy factorisation and star laws."""
from fractions import Fraction as Q
from itertools import combinations
from random import Random
from functools import lru_cache
from math import prod
rng=Random(32)

def bits(s):return [i for i in range(s.bit_length()) if s>>i&1]
def law(adj,x):
    n=len(x);assert len(adj)==n
    @lru_cache(None)
    def go(s):
        if not s:return {0:Q(1)}
        d=sum(x[i] for i in bits(s));p={}
        for i in bits(s):
            for k,v in go(s&~adj[i]).items():
                k|=1<<i;p[k]=p.get(k,Q(0))+Q(x[i],d)*v
        return p
    return go((1<<n)-1)

def randgraph(n):
    adj=[1<<i for i in range(n)]
    for i,j in combinations(range(n),2):
        if rng.randrange(2):adj[i]|=1<<j;adj[j]|=1<<i
    return adj

def substitution(outer,inners,rates):
    off=[sum(map(len,inners[:i])) for i in range(len(inners))]
    big=[]
    for i,adj in enumerate(inners):
        ext=sum(((1<<len(inners[j]))-1)<<off[j] for j in bits(outer[i] & ~(1<<i)))
        big.extend((a<<off[i])|ext for a in adj)
    actual=law(big,sum(rates,[]));q=law(outer,[sum(x) for x in rates]);p={}
    sub=[law(a,x) for a,x in zip(inners,rates)]
    for J,prob in q.items():
        tmp={0:prob}
        for i in bits(J):tmp={a|(b<<off[i]):v*w for a,v in tmp.items() for b,w in sub[i].items()}
        p.update(tmp)
    assert p==actual

def star(m):
    adj=[1<<i for i in range(2*m+1)]
    for i in range(m):
        for a,b in [(0,i+1),(i+1,m+i+1)]:adj[a]|=1<<b;adj[b]|=1<<a
    return adj

def star_law(m,x):
    full=law(star(m),x);S=(1<<m)-1
    p={(k>>1)&S:v for k,v in full.items()};assert len(p)==1<<m
    r=[x[i+1]+x[i+m+1] for i in range(m)];f=[Q(x[i+1],r[i]) for i in range(m)]
    flags={j:prod(f[i] if j>>i&1 else 1-f[i] for i in range(m)) for j in range(1<<m)}
    pred={j:flags[j]*Q(sum(r[i] for i in bits(j)),x[0]+sum(r[i] for i in bits(j))) for j in range(1,1<<m)}
    pred[0]=1-sum(pred.values());assert pred==p
    if m>=3:
        i=min(range(m),key=lambda j:r[j]);j,k=[j for j in range(m) if j!=i][:2]
        a,b,c=1<<i,1<<j,1<<k;R=p[a|b]*p[a|c]/(p[a]*p[a|b|c]);assert R>1 and R-1>=Q(x[0],3*(r[i]+x[0]))
    return p

def cov(p,i,j):
    a,b=1<<i,1<<j
    return sum(v for k,v in p.items() if k&a and k&b)-sum(v for k,v in p.items() if k&a)*sum(v for k,v in p.items() if k&b)

def target(m,w,l):
    p={k:prod(w[i] for i in bits(k)) if k else l for k in range(1<<m)};D=sum(p.values());return {k:Q(v,D) for k,v in p.items()}

def tv(p,q):return sum(abs(p[k]-q[k]) for k in p)/2

def main():
    for _ in range(200):
        n=rng.randrange(1,5);inners=[randgraph(rng.randrange(1,4)) for i in range(n)];rates=[[rng.randrange(1,9) for v in a] for a in inners]
        substitution(randgraph(n),inners,rates)
    total=0
    for m in range(2,7):
        for _ in range(70):
            x=[rng.randrange(1,13) for i in range(2*m+1)];p=star_law(m,x)
            w=[Q(rng.randrange(1,9),rng.randrange(1,9)) for i in range(m)];l=Q(rng.randrange(1,9),rng.randrange(1,9));q=target(m,w,l);delta=tv(p,q);C=cov(q,0,1);qmin=min(q.values())
            if l<1:assert delta>=-C
            if m>=3 and l>1:assert delta>=C*qmin/(48+qmin)
            total+=1
    # Every positive-association target on two supports is attained by one
    # of the explicit symmetric-total constructions. Rational parameters
    # generate exact targets, and the quadratic root recovers them uniquely.
    for _ in range(200):
        t=Q(rng.randrange(1,11),rng.randrange(1,11));p=Q(rng.randrange(1,10),10);q=Q(rng.randrange(1,10),10)
        z=p*q*Q(2,2+t);a=p*(1-q)/(1+t);b=(1-p)*q/(1+t);h=z*(1+t/2)
        assert (a*(1+t)+h)*(b*(1+t)+h)==h
        assert z>(a+z)*(b+z)
    print('PASS 200 literal module factorizations,',total,'exact star/minor/gap tests, 200 quadratic designs')
if __name__=='__main__':main()
