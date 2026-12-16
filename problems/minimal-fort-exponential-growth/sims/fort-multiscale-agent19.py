#!/usr/bin/env python3
"""Exact rational row-policy certificate and finite decoder diagnostic."""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb
import random

WEIGHTED = (Q(551,1000), Q(976,1000), Q(976,1000))
GRAPH = (Q(555,1000), Q(9714,10000), Q(968,1000))


def quality(b, d):
    p, a = 1-b, b/d
    q1 = p+a*p/(p+b/(d+1))
    low = p+a*2*p/(2*p+a)
    q2 = p+a-a*a/(p+a+low)
    assert p <= q1 <= q2 and q2*q2 <= p*p+2*p*a
    return min(Q(1),q1/b), min(Q(1),q2/b)


@lru_cache(None)
def policy(params, graph, k, t, l, center_free):
    """Return skip and per-candidate probabilities keyed by type."""
    b, lf, lb = params
    if k < t:
        return Q(1), {}
    u1,u2 = quality(b,k-t+1)
    ratio = lf/lb
    lam = lf if not graph or center_free else lb
    if graph:
        if t==2:
            if center_free:
                types=[('good',comb(k-1,2),u2*u2,k-3),('bad',k-1,u1,k-2)]
            else:
                types=[('good',comb(k,2),u2*u2,k-2)]
        elif center_free:
            types=[('neighbor',k-1,u2,k-2),('center',1,u2,k-1)]
        else:
            types=[('single',k,u2,k-1)]
    elif t==2:
        types=[('good',comb(l,2),u2*u2,0),('bad',l*(k-l),u1,0)]
    else:
        types=[('single',k,u2,0)]
    types=[(tag,L,u,b**k*ratio**e) for tag,L,u,e in types if L]
    opts=[lam,Q(1)]+[lam/u for tag,L,u,W in types if lam<=lam/u<=1]
    def mass(s):
        return s+sum(L*W*max(0,lam-s*u) for tag,L,u,W in types)
    sig=min(opts,key=mass)
    assert mass(sig)<=1,(params,graph,k,t,l,center_free,mass(sig))
    reveal={tag:W*max(0,lam-sig*u) for tag,L,u,W in types}
    skip=1-sum(L*reveal[tag] for tag,L,u,W in types)
    assert skip>=sig>=lam
    assert all(skip*u+reveal[tag]/W>=lam for tag,L,u,W in types)
    return skip,reveal


def certificate():
    count=0
    for k in range(1,21):
        policy(WEIGHTED,False,k,1,k,False);count+=1
        if k>=2:
            for l in range(k+1):
                policy(WEIGHTED,False,k,2,l,False);count+=1
        for t in (1,2):
            if k<t:continue
            for cf in (False,True):
                policy(GRAPH,True,k,t,k-int(cf),cf);count+=1
    for params,target in [(WEIGHTED,Q(186,100)),(GRAPH,Q(1855,1000))]:
        b,lf,lb=params
        beta=b*lf/lb
        assert 0<lb<=lf<=1 and 0<b<1
        assert beta*Q(22,20)<=1 and beta*Q(22,21)<=1
        assert max(comb(21,2)*beta**21,21*beta**21)<=1/lf-1
        C=1/(b*lf)
        assert Q(18,10)<C<target
        print('base %.15f, exact finite/tail certificate PASS'%float(C))
    print('row types',count)


def minimal_supports(n,rows):
    def valid(S):
        return all(sum(w for v,w in row if S>>v&1)!=1 for row in rows)
    mins=[]
    for S in sorted(range(1,1<<n),key=lambda x:(x.bit_count(),x)):
        if valid(S) and not any(S&T==T for T in mins):mins.append(S)
    return [S for S in mins if S.bit_count()>=2]


def diagnostic(n,rows,params,graph):
    b,lf,lb=params;p=1-b
    masks=[sum(1<<v for v,w in row) for row in rows]
    weights=[dict(row) for row in rows]
    stats=[0,0,0,0,0] # targets, single, good pair, bad pair, terminals
    for F in minimal_supports(n,rows):
        @lru_cache(None)
        def finish(S,B):
            if not S:return Q(0)
            if S==F:return Q(1)
            bad=[M&~(S|B) for M,row in zip(masks,rows)
                 if sum(w for v,w in row if S>>v&1)==1]
            assert bad
            C=min(bad,key=int.bit_count)
            if not C:return Q(0)
            return sum((finish(S|1<<v,B) for v in range(n) if C&F&(1<<v)),Q(0))/C.bit_count()

        @lru_cache(None)
        def scan(i,K,B):
            if i==len(rows):
                stats[4]+=1
                H=F&~K;N=n-(K|B).bit_count();S=H;prob=Q(0)
                while True:
                    j=S.bit_count();prob+=p**j*b**(N-j)*finish(K|S,B)
                    if not S:break
                    S=(S-1)&H
                return prob
            row=rows[i];free=masks[i]&~(K|B)
            k=free.bit_count();s=sum(w for v,w in row if K>>v&1)
            t=2 if s==0 else (1 if s==1 else 0)
            if not t or k<t:return scan(i+1,K,B)
            cf=graph and bool(free&(1<<i))
            l=sum(w==1 for v,w in row if free>>v&1)
            skip,reveal=policy(params,graph,k,t,l,cf)
            prob=skip*scan(i+1,K,B)
            T=free&F
            if T.bit_count()!=t:return prob
            ids=[v for v in range(n) if T>>v&1]
            if t==2:
                w=[weights[i][v] for v in ids]
                if min(w)!=1:return prob
                tag='good' if max(w)==1 else 'bad';idx=2 if tag=='good' else 3
            else:
                tag=('center' if ids[0]==i else 'neighbor') if cf else 'single';idx=1
            r=reveal.get(tag,Q(0))
            if r:
                stats[idx]+=1
                prob+=r*scan(i+1,K|T,B|(free^T))
            return prob
        value=scan(0,0,0)
        assert value>=b**n*lf**len(rows),(n,F,graph,value)
        stats[0]+=1
    return stats


def main():
    certificate()
    rng=random.Random(1901855);stats=[0]*5
    for j in range(140):
        n=rng.randrange(5,11)
        rows=[tuple((v,rng.choice((1,1,1,2,3))) for v in range(n)
                    if rng.random()<rng.choice((0.3,0.65,0.95))) for _ in range(n)]
        out=diagnostic(n,rows,WEIGHTED,False);stats=[a+b for a,b in zip(stats,out)]
        E={(u,v) for u in range(n) for v in range(u+1,n) if rng.random()<rng.choice((0.3,0.6,0.9))}
        rows=[tuple((v,2 if v==u else 1) for v in range(n)
                    if v==u or (min(u,v),max(u,v)) in E) for u in range(n)]
        out=diagnostic(n,rows,GRAPH,True);stats=[a+b for a,b in zip(stats,out)]
    # One shared variable; pair revelation can create s=1 at still-large width.
    rows=[tuple((v,1) for v in range(9)),tuple((v,1) for v in range(8,17))]
    out=diagnostic(17,rows,WEIGHTED,False);stats=[a+b for a,b in zip(stats,out)]
    assert all(stats)
    print('targets=%d singleton=%d good-pair=%d bad-pair=%d terminals=%d PASS'%tuple(stats))

if __name__=='__main__':main()
