#!/usr/bin/env python3
"""Strong-domination mixed stability FPT in treewidth alone.

Reference: accepts an elimination order; the optional min-fill order is a
heuristic, not a guarantee of optimal width. Standard-library only.
"""
from collections import defaultdict
from itertools import combinations
from math import comb
import argparse, json, random

U,D,P=range(3)


def insert(t,i,x): return t[:i]+(x,)+t[i:]
def remove(t,i): return t[:i]+t[i+1:]


def min_fill(adj):
    work=[set(a) for a in adj]; order=[]; live=set(range(len(adj)))
    while live:
        u=min(live,key=lambda v:(sum(y not in work[x] for x,y in combinations(work[v],2)),len(work[v]),v))
        for x,y in combinations(work[u],2):work[x].add(y);work[y].add(x)
        for v in work[u]:work[v].remove(u)
        work[u].clear();live.remove(u);order.append(u)
    return order


def nice(adj,order):
    """Elimination-bag tree, then explicit introduce/forget/edge/join nodes.
    Construction follows the credited Agent 17 reference convention.
    """
    n=len(adj);assert sorted(order)==list(range(n));rank={u:i for i,u in enumerate(order)}
    work=[set(a) for a in adj];bags=[set() for _ in range(n+1)];kids=[[] for _ in bags];edges=[[] for _ in bags]
    for u in order:
        later=set(work[u]);bags[u]=later|{u};kids[min(later,key=rank.get) if later else n].append(u)
        for x,y in combinations(later,2):work[x].add(y);work[y].add(x)
        for v in later:work[v].remove(u)
        work[u].clear()
    for u in range(n):
        for v in adj[u]:
            if u<v:edges[min((u,v),key=rank.get)].append((u,v))
    nodes=[]
    def add(kind,bag,children=(),arg=None):
        bag=tuple(sorted(bag))
        if kind=='leaf':counts={}
        elif kind=='join':
            l,r=(nodes[x] for x in children);counts={u:l[4][i]+r[4][i] for i,u in enumerate(bag)}
        else:
            ch=nodes[children[0]];counts=dict(zip(ch[1],ch[4]))
            if kind=='intro':counts[arg]=0
            elif kind=='forget':assert counts.pop(arg)==len(adj[arg])
            elif kind=='edge':
                for u in arg:counts[u]+=1
        nodes.append((kind,bag,children,arg,tuple(counts[u] for u in bag)))
        return len(nodes)-1
    def lift(t,bag):
        cur=set(nodes[t][1])
        for u in sorted(cur-bag):cur.remove(u);t=add('forget',cur,(t,),u)
        for u in sorted(bag-cur):cur.add(u);t=add('intro',cur,(t,),u)
        return t
    top={}
    for u in list(order)+[n]:
        ch=[lift(top[v],bags[u]) for v in kids[u]]
        t=ch[0] if ch else lift(add('leaf',()),bags[u])
        for v in ch[1:]:t=add('join',bags[u],(t,v))
        for e in edges[u]:t=add('edge',bags[u],(t,),e)
        top[u]=t
    assert top[n]==len(nodes)-1 and not nodes[-1][1]
    return nodes


def joint(adj,nodes,k):
    """Min over all joint deletion/selected-set runs, retain tight arcs only.

    State: (forgotten deletions, bag deletion bits, guessed neighbor losses,
    processed neighbor losses, domination states). Values count selected
    forgotten vertices. Each node stores a forward relation from child-state
    tuple(s) to parent states for tight transitions.
    """
    degree=list(map(len,adj));costs=[];witnesses=[];arcs=[]
    peak=0
    for kind,bag,children,arg,processed in nodes:
        best={};wit={};pred=defaultdict(set)
        def put(key,cost,previous,w):
            j,z,a,c,q=key
            if j+sum(z)>k:return
            if any(not c[i]<=a[i]<=c[i]+degree[u]-processed[i] for i,u in enumerate(bag)):return
            old=best.get(key)
            if old is None or cost<old:
                best[key]=cost;wit[key]=w;pred[key]={previous}
            elif cost==old:pred[key].add(previous)
        if kind=='leaf':put((0,(),(),(),()),0,(),frozenset())
        elif kind=='intro':
            ch=children[0];u=arg;i=bag.index(u)
            for key,mu in costs[ch].items():
                j,z,a,c,q=key
                for d in (0,1):
                    if j+sum(z)+d>k:continue
                    for t in range(min(degree[u],k-d)+1):
                        for state in ((U,) if d else (U,P)):
                            put((j,insert(z,i,d),insert(a,i,t),insert(c,i,0),insert(q,i,state)),mu,(key,),witnesses[ch][key])
        elif kind=='edge':
            ch=children[0];u,v=arg;i,h=bag.index(u),bag.index(v)
            for key,mu in costs[ch].items():
                j,z,a,c,q=key;cc=list(c);cc[i]+=z[h];cc[h]+=z[i];qq=list(q)
                if not z[i] and not z[h]:
                    du,dv=degree[u]-a[i],degree[v]-a[h]
                    if q[i]==P and q[h]!=P and du>=dv:qq[h]=D
                    if q[h]==P and q[i]!=P and dv>=du:qq[i]=D
                put((j,z,a,tuple(cc),tuple(qq)),mu,(key,),witnesses[ch][key])
        elif kind=='forget':
            ch=children[0];u=arg;i=nodes[ch][1].index(u)
            for key,mu in costs[ch].items():
                j,z,a,c,q=key
                if c[i]!=a[i] or (not z[i] and q[i]==U) or (z[i] and q[i]==P):continue
                w=witnesses[ch][key]|({u} if z[i] else set())
                put((j+z[i],remove(z,i),remove(a,i),remove(c,i),remove(q,i)),mu+int(not z[i] and q[i]==P),(key,),frozenset(w))
        elif kind=='join':
            l,r=children;groups=defaultdict(list)
            for key,mu in costs[r].items():groups[(key[1],key[2])].append((key,mu))
            for kl,ml in costs[l].items():
                jl,z,a,cl,ql=kl
                for kr,mr in groups[(z,a)]:
                    jr,_,_,cr,qr=kr
                    if jl+jr+sum(z)>k or any((x==P)!=(y==P) for x,y in zip(ql,qr)):continue
                    cc=tuple(x+y for x,y in zip(cl,cr));qq=tuple(max(x,y) for x,y in zip(ql,qr))
                    put((jl+jr,z,a,cc,qq),ml+mr,(kl,kr),witnesses[l][kl]|witnesses[r][kr])
        else:raise AssertionError(kind)
        fwd=defaultdict(set)
        for dest,ps in pred.items():
            for previous in ps:fwd[previous].add(dest)
        costs.append(best);witnesses.append(wit);arcs.append(fwd);peak=max(peak,len(best))
    return costs,witnesses,arcs,peak


def project(nodes,k,arcs,accept):
    """All deletion-input patterns modulo their reachable tight-state subset.
    Empty reachable subsets MUST be kept. The outer z,j survive even when no
    tight-state assignment is reachable.
    """
    tables=[];peak=0
    for t,(kind,bag,children,arg,processed) in enumerate(nodes):
        result={};arc=arcs[t]
        def put(j,z,reach,w,count):
            if j+sum(z)>k:return
            key=(j,z,frozenset(reach))
            if key in result:result[key]=(result[key][0],result[key][1]+count)
            else:result[key]=(w,count)
        if kind=='leaf':put(0,(),arc[()],frozenset(),1)
        elif kind=='intro':
            ch=children[0];i=bag.index(arg)
            for (j,z,R),(w,count) in tables[ch].items():
                for d in (0,1):
                    zz=insert(z,i,d)
                    if j+sum(zz)>k:continue
                    put(j,zz,{s for q in R for s in arc.get((q,),()) if s[1]==zz},w,count)
        elif kind in ('edge','forget'):
            ch=children[0]
            for (j,z,R),(w,count) in tables[ch].items():
                RR={s for q in R for s in arc.get((q,),())}
                if kind=='edge':put(j,z,RR,w,count)
                else:
                    i=nodes[ch][1].index(arg)
                    put(j+z[i],remove(z,i),RR,w|({arg} if z[i] else set()),count)
        elif kind=='join':
            l,r=children;groups=defaultdict(list)
            for (j,z,R),(w,count) in tables[r].items():groups[z].append((j,R,w,count))
            for (jl,z,L),(wl,cl) in tables[l].items():
                for jr,R,wr,cr in groups[z]:
                    if jl+jr+sum(z)>k:continue
                    RR={s for q in L for p in R for s in arc.get((q,p),())}
                    put(jl+jr,z,RR,wl|wr,cl*cr)
        else:raise AssertionError(kind)
        # Every projected state has the correct outer deletion signature.
        assert all(all(s[0]==j and s[1]==z for s in R) for j,z,R in result)
        tables.append(result);peak=max(peak,len(result))
    bad=[];total=[0]*(k+1);rejected=[0]*(k+1);minimizers=[0]*(k+1)
    for (j,z,R),(w,count) in tables[-1].items():
        total[j]+=count
        if R.isdisjoint(accept):bad.append((j,sorted(w)));rejected[j]+=count
        if R:minimizers[j]+=count
    n=sum(kind=='forget' for kind,_,_,_,_ in nodes)
    assert total==[comb(n,j) for j in range(k+1)]
    return min(bad) if bad else None,peak,rejected,minimizers


def analyze(adjacency,order=None):
    adj=[set(row) for row in adjacency];n=len(adj)
    assert all(v in range(n) and u!=v and u in adj[v] for u,row in enumerate(adj) for v in row)
    if n==0:return {'gamma':0,'stability':None,'witness':[],'gamma_after':None}
    order=min_fill(adj) if order is None else list(order);nodes=nice(adj,order)
    c,_,_,peak=joint(adj,nodes,0);g=min(c[-1].values());stats=[]
    for k in range(1,min(map(len,adj))+2):
        c,w,arc,pk=joint(adj,nodes,k);gmin=min(c[-1].values());assert gmin<=g
        if gmin<g:
            dest=min(c[-1],key=c[-1].get);T=sorted(w[-1][dest]);stats.append((k,gmin,pk,None,None,None))
            assert len(T)==k
            return {'gamma':g,'stability':k,'witness':T,'gamma_after':gmin,'direction':'down','width':max(len(x[1]) for x in nodes)-1,'stats':stats}
        accept={q for q,mu in c[-1].items() if mu==g}
        bad,pp,rejected,minimizers=project(nodes,k,arc,accept);stats.append((k,gmin,pk,pp,rejected,minimizers))
        if bad is not None:
            j,T=bad;assert j==k
            live=[u for u in range(n) if u not in T];rank={u:i for i,u in enumerate(live)}
            H=[{rank[v] for v in adj[u] if v in rank} for u in live];o=[rank[u] for u in order if u in rank]
            rc,_,_,_=joint(H,nice(H,o),0);after=min(rc[-1].values());assert after>g
            return {'gamma':g,'stability':k,'witness':T,'gamma_after':after,'direction':'up','width':max(len(x[1]) for x in nodes)-1,'stats':stats}
    raise AssertionError('minimum-degree deletion bound failed')


def brute_gamma(adj,T):
    n=len(adj);S=set(T);live=[u for u in range(n) if u not in S];degree=[len(a-S) for a in adj];full=sum(1<<u for u in live)
    cov={u:(1<<u)|sum(1<<v for v in adj[u]-S if degree[u]>=degree[v]) for u in live}
    for j in range(len(live)+1):
        for Dset in combinations(live,j):
            c=0
            for u in Dset:c|=cov[u]
            if c==full:return j
    raise AssertionError('no cover')


def brute(adj):
    g=brute_gamma(adj,())
    for k in range(1,len(adj)+1):
        for T in combinations(range(len(adj)),k):
            if brute_gamma(adj,T)!=g:return g,k
    raise AssertionError('no critical set')


def self_test():
    cases=up=down=stable_tests=0;peak_state=peak_projection=0
    def check(adj,order=None):
        nonlocal cases,up,down,stable_tests,peak_state,peak_projection
        res=analyze(adj,order);true=brute(adj)
        assert (res['gamma'],res['stability'])==true,(adj,res,true)
        assert res['gamma_after']==brute_gamma(adj,res['witness'])
        cases+=1;up+=res['direction']=='up';down+=res['direction']=='down';stable_tests+=res['stability']-1
        for k,m,p,q,rejected,minimizers in res['stats']:
            peak_state=max(peak_state,p);peak_projection=max(peak_projection,q or 0)
            profiles=[[brute_gamma(adj,T) for T in combinations(range(len(adj)),j)] for j in range(k+1)]
            assert m==min(map(min,profiles))
            if rejected is not None:
                assert rejected==[sum(v>res['gamma'] for v in a) for a in profiles]
                assert minimizers==[sum(v==min(a) for v in a) for a in profiles]
    for n in range(1,5):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            a=[set() for _ in range(n)]
            for i,(u,v) in enumerate(E):
                if mask>>i&1:a[u].add(v);a[v].add(u)
            check(a)
    print('exhaustive',cases,flush=True)
    rng=random.Random(29112026)
    # Random partial 2-trees: add vertices to an existing edge in a 2-tree,
    # then independently remove edges. Known reverse construction order.
    for _ in range(100):
        n=rng.randrange(3,10);a=[set() for _ in range(n)];E=[(0,1)];a[0].add(1);a[1].add(0)
        for u in range(2,n):
            x,y=rng.choice(E)
            for v in (x,y):a[u].add(v);a[v].add(u);E.append((v,u))
        for u,v in E:
            if rng.random()<.30:a[u].discard(v);a[v].discard(u)
        check(a,list(reversed(range(n))))
    for n in range(2,11):
        a=[set() for _ in range(n)]
        for u in range(n-1):a[u].add(u+1);a[u+1].add(u)
        check(a)
        if n>=3:a[0].add(n-1);a[n-1].add(0);check(a)
    for n in (3,7,10):check([set(range(1,n))]+[{0} for _ in range(1,n)])
    print('all cases',cases,'up',up,'down',down,'preserving smaller-budget checks',stable_tests,'peak joint states',peak_state,'peak projected classes',peak_projection,flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--adjacency');p.add_argument('--order');p.add_argument('--self-test',action='store_true');a=p.parse_args()
    if a.self_test:self_test()
    else:print(json.dumps(analyze(json.loads(a.adjacency),json.loads(a.order) if a.order else None),indent=2))
