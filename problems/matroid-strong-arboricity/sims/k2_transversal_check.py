#!/usr/bin/env python3
"""Random reproducible diagnostic for the k=2 pair-reassignment/rank-sum proof.
Requires Python 3 and networkx; no search is used in the theorem's proof.
"""
import argparse, itertools, random
from collections import Counter
import networkx as nx


def trial(rng, n, pool):
    marked = {v for v in range(n) if rng.random() < .6}
    cap = [2-int(v in marked) for v in range(n)]
    tails = [v for v in range(n) for _ in range(cap[v]) if rng.random()<.93]
    supports=[]
    for v in tails:
        opts=[w for w in range(n) if w!=v]
        sz=rng.choices(range(1,n),weights=[4]+[1]*(n-2))[0]
        supports.append({v,*rng.sample(opts,sz)})
    # Four elements supported on two rows give a forbidden U(2,4).
    for u,v in itertools.combinations(range(n),2):
        if sum(s<={u,v} for s in supports)+int(u in marked)+int(v in marked)>=4:
            return None
    heads=[rng.choice(sorted(s-{v})) for s,v in zip(supports,tails)]
    def key(i):return tuple(sorted((tails[i],heads[i])))
    def bad():
        c=Counter(key(i) for i in range(len(tails)))
        return {uv for uv,a in c.items() if a==sum(cap[v] for v in uv)}
    repairs=0
    while old:=bad():
        u,v=min(old)
        ii=[i for i in range(len(tails)) if key(i)==(u,v)]
        x=next(i for i in ii if supports[i]-{u,v})
        a,b=tails[x],heads[x]
        w=min(supports[x]-{a,b})
        if cap[a]==1 and cap[b]==2:
            y=next(i for i in ii if tails[i]==b)
            tails[x],heads[x]=b,a
            tails[y],heads[y]=a,b
            a,b=b,a
        heads[x]=w
        if cap[a]==cap[b]==1 and tuple(sorted((a,w))) in bad():
            y=next(i for i in ii if i!=x)
            tails[x],heads[x]=b,w
            tails[y],heads[y]=a,b
        repairs+=1
        assert bad()<old
        assert all(t in s and h in s and t!=h for t,h,s in zip(tails,heads,supports))
        assert all(tails.count(v)<=cap[v] for v in range(n))
    vm={v:set(rng.sample(range(pool),3)) for v in marked}
    el=[set(rng.sample(range(pool),3)) for _ in tails]
    G=nx.Graph();G.add_nodes_from(marked)
    edge_idx={}
    for i,(u,v) in enumerate(zip(tails,heads)):
        if u in marked and v in marked:
            G.add_edge(u,v); edge_idx[key(i)]=i
    markcolor={}
    cycles=0
    for cyc in nx.cycle_basis(G):
        cycles+=1
        miss=None
        for i,v in enumerate(cyc):
            w=cyc[(i+1)%len(cyc)]
            edge_list=el[edge_idx[tuple(sorted((v,w)))]]
            for z in (v,w):
                if vm[z]-edge_list:
                    miss=(z,min(vm[z]-edge_list));break
            if miss:break
        if miss:
            pos=cyc.index(miss[0]);cyc=cyc[pos:]+cyc[:pos]
            markcolor[cyc[0]]=miss[1]
            start=1
        else:
            for i,v in enumerate(cyc[:3]):
                markcolor[v]=min(vm[v]-{markcolor[w] for w in cyc[:i]})
            start=3
        for i in range(start,len(cyc)):
            v=cyc[i];used={markcolor[cyc[i-1]]}
            if i==len(cyc)-1:used.add(markcolor[cyc[0]])
            markcolor[v]=min(vm[v]-used)
        als=[]
        for i,v in enumerate(cyc):
            w=cyc[(i+1)%len(cyc)]
            als.append(el[edge_idx[tuple(sorted((v,w)))]]-{markcolor[v],markcolor[w]})
        assert any(len(s)>1 for s in als) or len({next(iter(s)) for s in als})>1
    for comp in nx.connected_components(G):
        stack=[v for v in comp if v in markcolor]
        if not stack:
            v=min(comp);markcolor[v]=min(vm[v]);stack=[v]
        while stack:
            v=stack.pop()
            for w in G[v]:
                if w not in markcolor:
                    markcolor[w]=min(vm[w]-{markcolor[v]});stack.append(w)
    assert all(markcolor[v]!=markcolor[w] for v,w in G.edges())
    allowed=[L-{markcolor[v] for v in (t,h) if v in marked} for L,t,h in zip(el,tails,heads)]
    ranktests=0
    for mask in range(1<<len(tails)):
        rr=0
        for c in range(pool):
            parent=list(range(n))
            def find(x):
                while parent[x]!=x:
                    x=parent[x]
                return x
            for i,(t,h) in enumerate(zip(tails,heads)):
                if (mask>>i)&1 and c in allowed[i]:
                    a,b=find(t),find(h)
                    if a!=b:parent[a]=b;rr+=1
        assert rr>=mask.bit_count(),(n,marked,supports,tails,heads,vm,el,markcolor,allowed,mask,rr)
        ranktests+=1
    return repairs,cycles,ranktests


def main():
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=2000);p.add_argument('--seed',type=int,default=611210);a=p.parse_args()
    rng=random.Random(a.seed);counts=[0]*4
    for j in range(a.trials):
        result=trial(rng,rng.randint(2,6),rng.randint(3,7))
        if result is None:continue
        counts[0]+=1
        for i,x in enumerate(result,1):counts[i]+=x
    print(dict(seed=a.seed,attempted=a.trials,eligible=counts[0],repairs=counts[1],cycles=counts[2],rank_tests=counts[3],status='PASS'))


if __name__=='__main__':main()
