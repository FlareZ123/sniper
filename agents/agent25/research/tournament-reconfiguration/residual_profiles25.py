#!/usr/bin/env python3
"""Escape-only persistent-region enumeration and exact rank-eight test.

Uses the direct graph oracle in test_escape_rigidity25.py only for reference,
not for constructing the persistent-region search. In particular it generates
only count vectors that already have three tokens on each proposed escape.
"""
from test_escape_rigidity25 import *


def residual_profiles(a,k,alpha):
    n=len(a); ans=set(); regions=states=edges=0
    for m in range(2,min(k//3,n)+1):
        # Every actual escape max is <= k-3(m-1)-1 (source-port lemma).
        upper=k-3*(m-1)-1
        for E0 in combinations(range(n),m):
            mask=sum(1<<i for i in E0)
            if not transitive(a,mask): continue
            E=tuple(sorted(E0,key=lambda i: -((a[i]&mask).bit_count())))
            # In a transitive set, this sorts in its unique forward order.
            for b in product(*(range(3,min(alpha[i]-1,upper)+1) for i in E)):
                caps=list(alpha)
                for i,h in zip(E,b): caps[i]=h
                outside=tuple(i for i in range(n) if i not in E)
                cs=[]
                for ec in product(*(range(3,h+1) for h in b)):
                    r=k-sum(ec)
                    if r<0: continue
                    # Suffix-deficit necessary inequality, proved by repeated
                    # transfers to later persistent escapes within cap.
                    if any(ec[t]<3+sum(b[u]-ec[u] for u in range(t+1,m)) for t in range(m)): continue
                    for rc in count_vectors(r,tuple(alpha[i] for i in outside)):
                        c=[0]*n
                        for i,x in zip(E,ec): c[i]=x
                        for i,x in zip(outside,rc): c[i]=x
                        if transitive(a,support(c)): cs.append(tuple(c))
                idx={c:i for i,c in enumerate(cs)}; adj=[[] for _ in cs]
                violation=[False]*len(cs); exits=[set() for _ in cs]
                for v,c in enumerate(cs):
                    for i in vertices(support(c)):
                        for j in vertices(a[i]):
                            if c[j]>=alpha[j]: continue
                            d=list(c); d[i]-=1; d[j]+=1; d=tuple(d)
                            if not transitive(a,support(d)): continue
                            if d[j]>caps[j]:
                                # Only cap exceedances, not discarded persistent
                                # inequalities, are legal exits from this region.
                                assert j in E
                                exits[v].add(j); continue
                            w=idx.get(d)
                            if w is None: violation[v]=True
                            else: adj[v].append(w)
                regions+=1; states+=len(cs); edges+=sum(map(len,adj))
                for S in sink_sccs(adj):
                    if any(violation[v] for v in S): continue
                    if set.union(*(exits[v] for v in S))!=set(E): continue
                    # Each escape exits at its max, so all caps are normalized.
                    assert all(max(cs[v][i] for v in S)==h for i,h in zip(E,b))
                    key=tuple(sorted(zip(E,b)))
                    ans.add((key,frozenset(cs[v] for v in S)))
    return ans,(regions,states,edges)


def reference(a,k,alpha):
    cs,idx,arcs=count_graph(a,k,alpha)
    prof,regions=reference_profiles(a,k,alpha,cs,arcs)
    return {(tuple(zip(E,b)),frozenset(cs[v] for v in S)) for E,b,S in prof},(len(cs),sum(map(len,arcs)),regions)


def hybrid_flag(T,lo,hi):
    # Exact local band reachability from maximum anchors to any extendible
    # maximum-rank state. Tested only for hi-lo in {0,1} at rank eight.
    ls=local_sets(T); S=[m for t in range(lo,hi+1) for m in ls[t]]
    idx={m:i for i,m in enumerate(S)}; adj=[[] for _ in S]
    for i,m in enumerate(S):
        adj[i]=[idx[t] for t in internal_moves(T,m)]
        if m.bit_count()>lo: adj[i].extend(idx[m^(1<<v)] for v in vertices(m))
        if m.bit_count()<hi: adj[i].extend(idx[m|(1<<v)] for v in range(len(T)) if not m>>v&1 and m|(1<<v) in idx)
    ext={i for i,m in enumerate(S) if m.bit_count()==hi and any(m&t==m for t in ls[hi+1])}
    rev=[[] for _ in S]
    for i,row in enumerate(adj):
        for j in row: rev[j].append(i)
    reached=set(ext); todo=list(ext)
    while todo:
        for j in rev[todo.pop()]:
            if j not in reached: reached.add(j); todo.append(j)
    return any(m.bit_count()==hi and i not in reached for i,m in enumerate(S))


def exact_eight(Q,children):
    k=8; alpha=tuple(max(i for i,S in enumerate(local_sets(T)) if S) for T in children)
    cs,idx,arcs=count_graph(Q,k,alpha)
    if not strong([[v for v,_,_ in row] for row in arcs]): return False
    if not all(strong(fiber_graph(children,cs,arcs,i)[1]) for i in range(len(Q))): return False
    for direction in (False,True):
        a=tuple(sum(1<<j for j in range(len(Q)) if arc(Q,j,i)) for i in range(len(Q))) if direction else Q
        Ts=[tuple(sum(1<<j for j in range(len(T)) if arc(T,j,i)) for i in range(len(T))) for T in children] if direction else children
        profiles,_=residual_profiles(a,k,alpha)
        memo={}
        for caps,S in profiles:
            assert len(caps)==2 and all(b in (3,4) for i,b in caps)
            flags=[]
            for i,b in caps:
                l=min(c[i] for c in S); key=(i,l,b)
                assert l in (3,4) and b-l<=1
                if key not in memo: memo[key]=hybrid_flag(Ts[i],l,b)
                flags.append(memo[key])
            if all(flags): return False
    return True


def check_profiles(samples):
    rng=Random(825); tot=Counter()
    def test(Q,k,alpha):
        ref,stats=reference(Q,k,alpha); fast,rs=residual_profiles(Q,k,alpha)
        assert ref==fast,(Q,k,alpha,ref-fast,fast-ref)
        tot.update(dict(instances=1,full_states=stats[0],full_edges=stats[1],reference_regions=stats[2],persistent_regions=rs[0],persistent_states=rs[1],persistent_edges=rs[2],profiles=len(fast)))
    for q in range(3,5):
        for code in range(1<<(q*(q-1)//2)):
            Q=tournament(q,code)
            for k in range(6,11):
                test(Q,k,(k,)*q); test(Q,k,tuple(rng.randint(1,k) for _ in range(q)))
    for _ in range(samples):
        q=rng.randrange(5,8); k=rng.randrange(6,11)
        Q=cyclic(q) if q%2 and rng.randrange(2)==0 else tournament(q,rng.getrandbits(q*(q-1)//2))
        test(Q,k,tuple(rng.randint(1,k) for _ in range(q)))
    return dict(tot)


def check_literal(samples):
    rng=Random(88825); tot=Counter()
    def test(Q,Ts):
        a,_=substitute(Q,Ts); ls,adj=literal_graph(a,8)
        lit=strong(adj); fast=exact_eight(Q,Ts)
        assert lit==fast,(Q,Ts,lit,fast)
        tot.update(dict(instances=1,literal_states=len(ls),literal_edges=sum(map(len,adj)),strong=lit,nonempty=bool(ls)))
    B,_=substitute(cyclic(3),[(0,),ordered(2),ordered(3)])
    for _ in range(samples):
        q=rng.randrange(3,6); Q=tournament(q,rng.getrandbits(q*(q-1)//2))
        sizes=[1]*q
        for _ in range(rng.randrange(4,10)): sizes[rng.randrange(q)]+=1
        Ts=[tournament(n,rng.getrandbits(n*(n-1)//2)) for n in sizes]
        test(Q,Ts)
    test((6,12,8,1),[(0,),B,B,(0,)])
    test(cyclic(5),[(0,),B,B,(0,),(0,)])
    return dict(tot)

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--profiles',type=int,default=80); p.add_argument('--literal',type=int,default=100); args=p.parse_args()
    print('Residual profile comparison:',json.dumps(check_profiles(args.profiles),sort_keys=True),flush=True)
    print('Literal rank-eight comparison:',json.dumps(check_literal(args.literal),sort_keys=True),flush=True)
