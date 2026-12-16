"""Exact diagnostics for the disjoint-bridge lemma. Proof is symbolic.
Construct a tied word for every bad shift and extend by shortest shift.
Enumerate connected marking sets and compare signed weight polynomial.
"""
from itertools import permutations
from collections import Counter
from math import comb


def standard(w):
    m = {v:i for i,v in enumerate(sorted(set(w)))}
    return tuple(m[v] for v in w)


def compatible(p,d):
    return standard(p[d:]) == standard(p[:-d])


def reach(p, starts):
    k = len(p); n=starts[-1]+k
    q = sorted(range(k),key=p.__getitem__)
    adj = [0]*n
    for a in starts:
        for i,j in zip(q,q[1:]): adj[a+i] |= 1<<(a+j)
    for j in range(n):
        for i in range(n):
            if adj[i]>>j&1: adj[i]|=adj[j]
    assert all(not(adj[i]>>i&1) for i in range(n))
    return adj


def incomparable_pairs(R):
    for i in range(len(R)):
        for j in range(i+1,len(R)):
            if not (R[i]>>j&1 or R[j]>>i&1): yield i,j


def tied_word(p, starts, pair):
    R = reach(p,starts); n=len(R); i,j=pair
    ids = list(range(n)); ids[j]=i
    adj={a:set() for a in ids}
    for u in range(n):
        for v in range(n):
            if R[u]>>v&1: adj[ids[u]].add(ids[v])
    rank={}
    while adj:
        v=min(set(adj)-set().union(*adj.values()))
        rank[v]=len(rank); adj.pop(v)
    w=tuple(rank[v] for v in ids)
    assert all(standard(w[a:a+len(p)])==p for a in starts)
    assert sorted(Counter(w).values()) == [1]*(n-2)+[2]
    return w


def occurrences(p,w):
    k=len(p)
    return [i for i in range(len(w)-k+1)
            if len(set(w[i:i+k]))==k and standard(w[i:i+k])==p]


def marking_polynomial(k,starts):
    # Sum (t-1)^#marks over connected markings with both endpoints.
    # Count by number of marks using a DAG recurrence; no subset explosion.
    dp=[Counter({1:1})]
    for j in range(1,len(starts)):
        c=Counter()
        for i in range(j):
            if starts[j]-starts[i]<k:
                for r,v in dp[i].items(): c[r+1]+=v
        dp.append(c)
    result=Counter()
    for r,v in dp[-1].items():
        for a in range(r+1): result[a]+=v*comb(r,a)*(-1)**(r-a)
    return tuple(result[i] for i in range(len(starts)+1))


def extended(p,d,pair):
    k=len(p); s=min(a for a in range(1,k) if compatible(p,a))
    starts=[0,d]
    while starts[-1]<k: starts.append(starts[-1]+s)
    w=tied_word(p,starts,pair)
    actual=occurrences(p,w); D=starts[-1]
    assert k<=D<=k+s-1
    assert actual[0]==0 and actual[-1]==D and len(actual)>=3
    assert all(a<k and D-a<k for a in actual[1:-1])
    poly=marking_polynomial(k,actual)
    assert poly[0]==-1
    return w,actual,poly


def main():
    tested=0; bad=0
    for k in range(3,8):
        for p in permutations(range(k)):
            for d in range(1,k):
                if not compatible(p,d): continue
                pairs=list(incomparable_pairs(reach(p,[0,d])))
                if not pairs: continue
                bad+=1
                for pair in pairs:
                    extended(p,d,pair); tested+=1
        print(k,bad,tested,flush=True)
    p=(0,4,10,1,6,12,2,8,14,3,9,15,5,11,16,7,13,17)
    d=6; pair=next(incomparable_pairs(reach(p,[0,d])))
    short=tied_word(p,[0,d],pair)
    w,actual,poly=extended(p,d,pair)
    print('forced-interior example:',p,'bad pair',pair,'short starts',occurrences(p,short))
    print('extended word',w,'starts',actual,'polynomial coefficients',poly)
    print('PASS',tested,'bad-shift/incomparable-pair constructions')


if __name__=='__main__': main()
