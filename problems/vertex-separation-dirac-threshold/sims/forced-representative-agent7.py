#!/usr/bin/env python3
"""Exhaustive NetworkX atlas test of forced-representative Dirac transversals."""
import networkx as nx
from collections import Counter

def pairs(xs):
    if not xs:
        yield ()
        return
    x = xs[0]
    for j in range(1, len(xs)):
        y = xs[j]
        for rest in pairs(xs[1:j]+xs[j+1:]):
            yield ((x,y),)+rest

def endpoint_dp(g):
    n=len(g)
    adj=[sum(1<<j for j in g[i]) for i in range(n)]
    dp=[0]*(1<<n)
    for i in range(n):
        dp[1<<i]=1<<i
    for s in range(1,1<<n):
        e=dp[s]
        while e:
            v=e&-e;e-=v
            t=adj[v.bit_length()-1]&~s
            while t:
                w=t&-t;t-=w
                dp[s|w]|=w
    return dp

def transversals(pm, initial=0):
    sets=[initial]
    for a,b in pm:
        sets=[s|(1<<v) for s in sets for v in (a,b)]
    return sets

def main():
    graphs, checks=Counter(),Counter()
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2 or min(dict(g.degree()).values())<n//2:
            continue
        assert set(g)==set(range(n))
        graphs[n]+=1
        dp=endpoint_dp(g)
        if n%2:
            for x in range(n):
                for pm in pairs(tuple(i for i in range(n) if i!=x)):
                    checks[n]+=1
                    assert any(dp[s] for s in transversals(pm,1<<x)), (n,x,pm)
        else:
            for pm in pairs(tuple(range(n))):
                union=0
                for s in transversals(pm):
                    if dp[s]: union|=s
                checks[n]+=n
                assert union==(1<<n)-1, (n,pm,union)
    print("graphs",dict(graphs))
    print("checks",dict(checks),"total",sum(checks.values()))
    assert sum(graphs.values())==186 and sum(checks.values())==17669
    print("PASS")
if __name__=="__main__":
    main()
