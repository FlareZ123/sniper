#!/usr/bin/env python3
"""Exact independent weighted Kruskal and uncolored twin kernel comparison."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
import random

def merge(state,i,j):
    return tuple(sorted(state[:i]+state[i+1:j]+state[j+1:]+(state[i]|state[j],)))

def moments(n,edges):
    focal=[(a,b,w) for a,b,w in edges if a<2<=b]
    dim=len(focal)
    pos={(a,b):j for j,(a,b,w) in enumerate(focal)}
    ee=[(1<<a,1<<b,w,pos.get((a,b),-1)) for a,b,w in edges]
    @lru_cache(None)
    def dp(state):
        if len(state)==1:return (Q(0),)*dim,(Q(0),)*(dim*dim)
        one=[Q(0)]*dim;two=[Q(0)]*(dim*dim);total=0
        for i,j in combinations(range(len(state)),2):
            A,B=state[i],state[j]
            cross=[(w,k) for a,b,w,k in ee if (a&A and b&B) or (a&B and b&A)]
            if not cross:continue
            r=sum(w for w,k in cross);total+=r
            p,q=dp(merge(state,i,j))
            for k in range(dim):one[k]+=r*p[k]
            for k in range(dim*dim):two[k]+=r*q[k]
            for w,k in cross:
                if k<0:continue
                one[k]+=w;two[k*dim+k]+=w
                for l in range(dim):
                    if l!=k:
                        two[k*dim+l]+=w*p[l];two[l*dim+k]+=w*p[l]
        assert total>0
        return tuple(v/total for v in one),tuple(v/total for v in two)
    p,q=dp(tuple(1<<i for i in range(n)))
    return focal,p,q

def uncolored(n,neighbors,rates,external,direct):
    s=len(neighbors);idx={v:i for i,v in enumerate(neighbors)}
    ext=[(1<<a,1<<b,w) for a,b,w in external]
    allzero=(Q(0),)*(s*s+1)
    @lru_cache(None)
    def dp(state):
        r=direct;out=list(allzero);out[-1]+=direct
        for i,(A,H) in enumerate(state):
            for b,rate in zip(neighbors,rates):
                if not A>>b&1:continue
                j=idx[b]
                if H:
                    r+=rate
                    for a in range(s):
                        if H>>a&1:out[a*s+j]+=rate
                else:
                    r+=2*rate
                    st=tuple(sorted(state[:i]+state[i+1:]+((A,1<<j),)))
                    sub=dp(st)
                    for k,x in enumerate(sub):out[k]+=2*rate*x
        for i,j in combinations(range(len(state)),2):
            A,H=state[i];B,K=state[j]
            rate=sum(w for a,b,w in ext if (a&A and b&B) or (a&B and b&A))
            if not rate:continue
            r+=rate
            st=tuple(sorted(state[:i]+state[i+1:j]+state[j+1:]+((A|B,H|K),)))
            fac=Q(rate,2 if H and K else 1)
            for k,x in enumerate(dp(st)):out[k]+=fac*x
        assert r>0
        return tuple(v/r for v in out)
    return dp(tuple((1<<v,0) for v in range(2,n)))

def check(n,neighbors,rates,external,direct):
    edges=[(u,v,w) for u in (0,1) for v,w in zip(neighbors,rates)]+external
    if direct:edges.append((0,1,direct))
    s=len(neighbors);f,p,q=moments(n,edges);dim=2*s
    assert len(f)==dim
    K=uncolored(n,neighbors,rates,external,direct)
    for i in range(s):
        assert p[i]==p[s+i]
        for j in range(s):
            E=q[i*dim+j]+q[(i+s)*dim+j+s]-q[i*dim+j+s]-q[(i+s)*dim+j]
            target=(p[i]+p[i+s] if i==j else 0)-K[i*s+j]-K[j*s+i]
            assert E==target,(n,neighbors,rates,external,direct,i,j,E,target)
            if i!=j:assert E<=0
    assert 0<sum(K)<=1
    return sum(K)

def main():
    rng=random.Random(242024);count=0
    for mask in range(64):
        ext=[(a,b,1+(i%3)) for i,(a,b) in enumerate(combinations(range(2,6),2)) if mask>>i&1]
        for direct in (0,2):check(6,[2,3,4,5],[1,2,3,4],ext,direct);count+=1
    for _ in range(40):
        n=6;neighbors=[v for v in range(2,n) if rng.random()<.7]
        if not neighbors:neighbors=[2]
        rates=[rng.randint(1,5) for v in neighbors]
        ext=[(a,b,rng.randint(1,5)) for a,b in combinations(range(2,n),2) if rng.random()<.6]
        reach={0,1,*neighbors}
        while True:
            more=reach|{b for a,b,w in ext if a in reach}|{a for a,b,w in ext if b in reach}
            if more==reach:break
            reach=more
        if len(reach)!=n:continue
        check(n,neighbors,rates,ext,rng.randrange(3));count+=1
    print('PASS',count,'exact weighted twin graphs: every signed matrix entry and payoff')
if __name__=='__main__':main()
