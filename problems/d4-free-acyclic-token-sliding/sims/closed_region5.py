#!/usr/bin/env python3
"""Linear-in-q strong connectivity criterion, with literal digraph oracle.
For an odd cyclic quotient of transitive blocks of positive sizes c, and k>=0.
Infeasible k returns False (empty graph convention). No dependencies.
"""
from itertools import combinations
from random import Random
import argparse


def strong_closed(c,k):
    q=len(c); r=q//2
    assert q>=3 and q%2 and min(c)>0 and k>=0
    # W[i] = sum c[i+1],...,c[i+r]. All sums in linear time.
    cc=c+c; W=[sum(cc[1:r+1])]
    for i in range(1,q): W.append(W[-1]-cc[i]+cc[i+r])
    if k>max(c[i]+W[i] for i in range(q)): return False
    if k<=1: return True
    J=[i for i in range(q) if W[i]+1<=k<=W[i]+c[i]]
    if not J: return True
    m=len(J)
    if m>1 and any(k!=W[i]+1 for i in J): return False
    for a,i in enumerate(J):
        prev=J[a-1] if a else J[-1]-q
        j=prev+1
        while W[j%q]+c[j%q]<k: j+=1
        assert j<=i
        # Sole region consists of precisely one packed state.
        if m==1 and j==i and k==W[i]+c[i]: return True
        if c[j%q]!=1 or c[(i+r)%q]!=1: return False
        if any(W[h%q]-c[(h+r)%q]<k-2 for h in range(j+1,i)): return False
    return True


def compositions(n,q):
    for cuts in combinations(range(1,n),q-1):
        p=(0,)+cuts+(n,); c=tuple(b-a for a,b in zip(p,p[1:]))
        if c==min(c[i:]+c[:i] for i in range(q)): yield c


def literal(c,k):
    n=sum(c); q=len(c); r=q//2
    bs=[i for i,v in enumerate(c) for _ in range(v)]
    adj=[sum(1<<j for j in range(n) if 0<(bs[j]-bs[i])%q<=r or (bs[j]==bs[i] and i<j)) for i in range(n)]
    # A tournament is transitive iff its outdegrees are all distinct.
    states=set()
    for a in combinations(range(n),k):
        mask=sum(1<<i for i in a)
        if len({(adj[i]&mask).bit_count() for i in a})==k: states.add(mask)
    if len(states)<2: return bool(states),len(states)
    for reverse in [False,True]:
        st=next(iter(states)); seen={st}; queue=[st]
        for x in queue:
            for i in range(n):
                if not x>>i&1: continue
                for j in range(n):
                    if x>>j&1: continue
                    if (adj[j]>>i&1 if reverse else adj[i]>>j&1):
                        y=x^(1<<i)^(1<<j)
                        if y in states and y not in seen: seen.add(y);queue.append(y)
        if len(seen)!=len(states): return False,len(states)
    return True,len(states)


def main():
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=13)
    p.add_argument('--random',type=int,default=10000);p.add_argument('--seed',type=int,default=6928311)
    args=p.parse_args();count=states=yes=comps=0
    for n in range(3,args.maxn+1):
        for q in range(3,n+1,2):
            for c in compositions(n,q):
                comps+=1;r=q//2
                alpha=max(sum(c[(i+h)%q] for h in range(r+1)) for i in range(q))
                for k in range(alpha+2):
                    a,b=literal(c,k);v=strong_closed(c,k)
                    assert a==v,(c,k,a,v)
                    count+=1;states+=b;yes+=a
        print('literal n',n,'compositions',comps,'instances',count,'states',states,'yes',yes,flush=True)
    # Differential check against Agent107's independently written general reachability algorithm.
    if args.random:
        from region_algorithm import Cyclic
        rng=Random(args.seed)
        for it in range(args.random):
            q=rng.randrange(3,24,2);c=tuple(rng.randrange(1,rng.choice([2,3,5,8])) for _ in range(q));r=q//2
            s=[sum(c[(i+h)%q] for h in range(1,r+1)) for i in range(q)];a=max(s[i]+c[i] for i in range(q))
            k=max(0,min(k0:=rng.choice([0,1,min(s)+1,min(s)+2,rng.randint(2,a),rng.choice(s)+1,a,a+1]),a+1))
            f=strong_closed(c,k);v=Cyclic(c,k).strong()
            assert f==v,(c,k,f,v)
        print('regional differential PASS',args.random,'seed',args.seed,flush=True)
    print('PASS',count,states,yes,flush=True)

if __name__=='__main__':main()
