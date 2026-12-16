#!/usr/bin/env python3
"""Seeded search for co-chordal nonshellable graphs. Only positive certificates count."""
import random, json, time, sys
from itertools import combinations
import networkx as nx
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"cochordal-cactus-vertex-decomposability"/"sims"))
from modular_connected_ideals_agent3 import graph, connected, bits, maskset, generators, lq, gapfree, antineighborhood_has_r
from search_shelling_agent3 import Sheller, adj_from_nx


def prime(adj):
    n=len(adj); allv=(1<<n)-1
    # The minimal module containing u,v is its closure under distinguishers.
    for u,v in combinations(range(n),2):
        M=(1<<u)|(1<<v)
        while True:
            add=0
            for x in bits(allv^M):
                k=adj[x]&M
                if k and k!=M: add|=1<<x
            if not add: break
            M|=add
            if M==allv: break
        if M!=allv: return False
    return True


def greedy_shell(s,rng,tries=3,reverse=False):
    for t in range(tries):
        order=[]; rem=list(range(s.m)); S=s.full if reverse else 0
        while rem:
            rng.shuffle(rem)
            for k,i in enumerate(rem):
                if s.appendable(i,S^(1<<i) if reverse else S):
                    break
            else: break
            rem[k]=rem[-1];rem.pop();S^=1<<i;order.append(s.gs[i])
        if not rem:
            if reverse:order.reverse()
            assert lq(order,s.n)
            return order
    return None


def elimination(adj,r,rng,tries=2):
    n=len(adj); full=(1<<n)-1
    D=[maskset(c) for c in combinations(range(n),r) if not connected(adj,maskset(c))]
    # Precompute all current neighborhoods; update ext after deletion.
    ext0={}
    for a in D:
        for v in bits(a):
            e=a^(1<<v)
            ext0[e]=ext0.get(e,0)|(1<<v)
    for trial in range(tries):
        ext=ext0.copy(); remain=set(D); sequence=[]
        while remain:
            # Neighborhood of size r is always simplicial. Prioritize a small neighborhood.
            small=[e for e,N in ext.items() if N.bit_count()==1]
            if small: e=rng.choice(small)
            else:
                es=list(ext);rng.shuffle(es)
                for e in es:
                    N=e|ext[e]
                    if all(maskset(c) in remain for c in combinations(bits(N),r)): break
                else:break
            sequence.append(e)
            for x in list(bits(ext[e])):
                a=e|(1<<x)
                remain.remove(a)
                for y in bits(a):
                    f=a^(1<<y)
                    ext[f]^=1<<y
                    if not ext[f]: del ext[f]
        if not remain:return sequence
    return None


def sample_graph(rng, trial):
    # Mix sparse near-regular, chordal-bipartite-like and random graphs.
    n=rng.randrange(8,15)
    mode=trial%5
    if mode==0:
        n=2*(n//2)
        G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32))
    elif mode==1:
        n=2*(n//2)
        G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32))
        G.remove_edges_from([e for e in G.edges() if rng.random()<.17])
    elif mode==2:
        G=nx.gnp_random_graph(n,rng.uniform(.15,.55),seed=rng.randrange(1<<32))
    elif mode==3:
        G=nx.bipartite.random_graph(n//2,n-n//2,rng.uniform(.2,.8),seed=rng.randrange(1<<32))
    else:
        G=nx.gnp_random_graph(n,rng.uniform(.55,.85),seed=rng.randrange(1<<32))
    return G


def main(N=1000):
    rng=random.Random(3692)
    counters={k:0 for k in ['graphs','connected','prime','candidate_degrees','gap_free','greedy_lower','cochordal','cochordal_shellable','heuristic_fail','dfs_unsat','dfs_capped']}
    start=time.monotonic()
    for trial in range(N):
        G=sample_graph(rng,trial);counters['graphs']+=1
        if not nx.is_connected(G):continue
        counters['connected']+=1
        a=adj_from_nx(G); n=len(a)
        if not prime(a):continue
        counters['prime']+=1
        for r in range(3,n-max(x.bit_count() for x in a)):
            if n-r<4:continue
            if not all(antineighborhood_has_r(a,v,r) for v in range(n)):continue
            counters['candidate_degrees']+=1
            gs=generators(a,r)
            if not gapfree(a,gs):continue
            counters['gap_free']+=1
            s=Sheller(a,r)
            o=greedy_shell(s,rng,tries=2)
            if o is not None:
                counters['greedy_lower']+=1;break
            E=elimination(a,r,rng,tries=3)
            if E is None:continue
            counters['cochordal']+=1
            o=greedy_shell(s,rng,tries=25) or greedy_shell(s,rng,tries=10,reverse=True)
            if o is not None:
                counters['cochordal_shellable']+=1;break
            counters['heuristic_fail']+=1
            record={'n':n,'r':r,'m':s.m,'edges':list(G.edges()),'elimination':E,'trial':trial}
            print('HEURISTIC FAIL',json.dumps(record),flush=True)
            if s.m<=80:
                order,states,depth,complete=s.dfs(rng,maxstates=200000)
                if order is not None:
                    assert lq(order,n);print('DFS SHELLABLE',states,flush=True);break
                elif complete:
                    counters['dfs_unsat']+=1; print('CERTIFIED NONSHELLABLE',states,flush=True);return
                else:counters['dfs_capped']+=1;print('DFS CAPPED',states,depth,flush=True)
            with open('search_prime_candidates.jsonl','a') as f:f.write(json.dumps(record)+'\n')
            break
        if trial%50==0:print(trial,round(time.monotonic()-start,1),json.dumps(counters),flush=True)
    print('FINAL',json.dumps(counters),round(time.monotonic()-start,2),flush=True)


if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 1000)
