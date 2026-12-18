#!/usr/bin/env python3
"""Exact local skeleton search for two vertex-disjoint C4s at distance 1 or 2.

Every genuine graph maps to an enumerated core, terminal-neighbour pattern,
and 0/1 completion. SAT is a local candidate only. UNSAT for all cases gives
a conditional theorem by the CSS marked-subcubic inequality (unmarked case).
"""
from collections import Counter
from itertools import combinations, product
from functools import lru_cache
import argparse
import json
import time
from distance_three_boundary_smt_agent50 import Solver, summ, num, penalty, penalty_expr, patterns

Q = frozenset(range(100,108))
Q1 = frozenset(range(100,104))
Q2 = frozenset(range(104,108))
QA = frozenset((100,101,104,105))
QB = Q-QA
PAIRS = ((100,101),(102,103),(104,105),(106,107))
DIRECT_EDGES = tuple((u,v) for u in sorted(Q1) for v in sorted(Q2)
                     if (u in QA)!=(v in QA))
SHARED_EDGES = tuple((u,v) for u in sorted(Q1) for v in sorted(Q2)
                     if (u in QA)==(v in QA))

def matchings(edges, forbidden=frozenset()):
    def visit(i,used,out):
        if i==len(edges):
            yield tuple(out)
            return
        u,v=edges[i]
        yield from visit(i+1,used,out)
        if u not in used and v not in used:
            yield from visit(i+1,used|{u,v},out+[(u,v)])
    yield from visit(0,set(forbidden),[])

def canonical(direct,shared):
    keys=[]
    for swaps in product((False,True),repeat=4):
        perm={}
        for swap,(u,v) in zip(swaps,PAIRS):
            perm[u],perm[v]=(v,u) if swap else (u,v)
        keys.append(tuple(tuple(sorted((perm[u],perm[v]) for u,v in edges))
                          for edges in (direct,shared)))
    return min(keys)

def c4_count(adj,left):
    return sum(k*(k-1)//2 for u,v in combinations(left,2)
               for k in (len(adj[u]&adj[v]),))

def core(direct,shared):
    used=set().union(*(set(e) for e in direct)) if direct else set()
    attachments=[tuple(e) for e in shared]
    used.update(v for e in shared for v in e)
    attachments.extend((v,) for v in sorted(Q-used))
    attachments=tuple(sorted(attachments))
    terms=tuple(range(len(attachments)))
    ta=tuple(v for v in terms if attachments[v][0] in QB)
    tb=tuple(v for v in terms if attachments[v][0] in QA)
    deg={v:3-len(attachments[v]) for v in terms}
    adj={v:set() for v in sorted(Q)+list(terms)}
    def add(u,v):
        adj[u].add(v);adj[v].add(u)
    for cycle in (Q1,Q2):
        for u,v in product(sorted(cycle&QA),sorted(cycle&QB)):add(u,v)
    for u,v in direct:add(u,v)
    for t,qs in enumerate(attachments):
        for q in qs:add(t,q)
    assert all(len(adj[v])==3 for v in Q)
    if c4_count(adj,sorted(QA)+list(ta))!=2:return None
    return attachments,terms,ta,tb,deg,adj

def cores():
    seen=set()
    for direct in matchings(DIRECT_EDGES):
        used={v for e in direct for v in e}
        for shared in matchings(SHARED_EDGES,used):
            if not direct and not shared:continue
            key=canonical(direct,shared)
            if key in seen:continue
            seen.add(key)
            c=core(*key)
            if c is not None:yield key,c

def terminal_graphs(c):
    attachments,terms,ta,tb,deg,adj=c
    # A terminal shared by both cycles cannot meet any other terminal:
    # an edge between terminals attached to one cycle creates another C4.
    possible=[(u,v) for u,v in product(ta,tb)
              if not ({q in Q1 for q in attachments[u]} &
                      {q in Q1 for q in attachments[v]})]
    def visit(i,d,edges):
        if i==len(possible):
            yield tuple(edges),d
            return
        u,v=possible[i]
        yield from visit(i+1,d,edges)
        if d[u] and d[v]:
            nd=dict(d);nd[u]-=1;nd[v]-=1
            yield from visit(i+1,nd,edges+[(u,v)])
    yield from visit(0,dict(deg),[])

def blocks_for(group,d):
    assert len(group)<=4
    ds=tuple(d[v] for v in group)+(0,)*(4-len(group))
    return tuple(tuple(frozenset(group[i] for i in block) for block in p)
                 for p in patterns(ds))

def cases():
    for ci,(key,c) in enumerate(cores()):
        for te,d in terminal_graphs(c):
            for pa,pb in product(blocks_for(c[2],d),blocks_for(c[3],d)):
                yield ci,key,c,te,pa,pb

def build(c,te,pa,pb):
    attachments,terms,ta,tb,deg,core_adj=c
    ia=tuple(range(8,8+len(pb)))
    ib=tuple(range(8+len(pb),8+len(pb)+len(pa)))
    a=ta+ia;b=tb+ib
    fixed={v:set() for v in a+b}
    def add(u,v):
        fixed[u].add(v);fixed[v].add(u)
    for u,v in te:add(u,v)
    for v,block in zip(ib,pa):
        for u in block:add(u,v)
    for v,block in zip(ia,pb):
        for u in block:add(u,v)
    assert all(len(fixed[v])==deg[v] for v in terms)
    if any(len(fixed[u]&fixed[v])>1
           for side in (a,b) for u,v in combinations(side,2)):return None
    full={v:set(ns) for v,ns in core_adj.items()}
    for v,ns in fixed.items():full.setdefault(v,set()).update(ns)
    if c4_count(full,sorted(QA)+list(a))!=2:return None
    return a,b,ia,ib,fixed,full

def local_states(terms,fixed,full,max_cost):
    vs=sorted(Q)+list(terms)
    # Enumerate sets only from cycle vertices and their exterior terminals.
    # Their complete closed neighbourhood in H is fixed by the skeleton.
    qcover={v:({v}|full[v])&Q for v in vs}
    hcover={v:({v}|full[v])&fixed.keys() for v in vs}
    best={}
    for s in range(1,max_cost+1):
        for D in combinations(vs,s):
            if set().union(*(qcover[v] for v in D))!=Q:continue
            P=frozenset().union(*(hcover[v] for v in D))
            best.setdefault(P,s)
    return sorted(((s,P) for P,s in best.items()),
                  key=lambda sp:(sp[0],-len(sp[1]),tuple(sorted(sp[1]))))

def encode(c,te,pa,pb,threshold,max_cost):
    built=build(c,te,pa,pb)
    if built is None:return 'fixed-c4',None
    a,b,ia,ib,fixed,full=built
    attachments,terms,ta,tb,deg,_=c
    T=set(terms);inner=ia+ib
    deficit={v:3-deg[v] for v in terms}
    Dtot=sum(deficit.values())
    cap={v:3-len(fixed[v]) for v in inner}
    edges={(u,v):f'e_{u}_{v}' for u,v in product(ia,ib) if cap[u] and cap[v]}
    edge_at={v:{} for v in a+b}
    for (u,v),name in edges.items():
        edge_at[u][v]=name;edge_at[v][u]=name
    outer={}
    for side in (ia,ib):
        for size in (2,3):
            for block in combinations(side,size):
                if all(cap[v] for v in block) and all(
                    not (fixed[u]&fixed[v]) for u,v in combinations(block,2)):
                    outer[block]='o_'+'_'.join(map(str,block))
    states=[]
    for s,P in local_states(terms,fixed,full,max_cost):
        # Weight excess over 4(N-3s), N=n+8, allowing terminal degree 1.
        base=Dtot-32+12*s-len(P)-2*sum(deficit[v] for v in P&T)
        base-=sum(len(fixed[v]&P) for v in P)
        for v in T-P:
            d=deg[v]-len(fixed[v]&P)
            base+=2 if d==1 else 5 if d==0 else 0
        upper=base
        for selected_side,residual_side in ((ia,ib),(ib,ia)):
            selected=[v for v in selected_side if v in P]
            budget=sum(cap[v] for v in selected)
            residual=[v for v in residual_side if v not in P]
            dp=[0]*(budget+1)
            for v in residual:
                f=len(fixed[v]&P)
                maxadd=min(cap[v],sum(u in edge_at[v] for u in selected))
                dp=[max(dp[q-j]+penalty(f+j) for j in range(min(q,maxadd)+1))
                    for q in range(budget+1)]
            # Outside pair/triple collision uses exactly 2 or 3 selected
            # stubs, profits 2 or 5; allow arbitrary copies as relaxation.
            maxloss=max((len(set(block)&P) for block in outer
                         if block[0] in selected_side),default=0)
            for q in range(budget+1):
                if maxloss>=2 and q>=2:dp[q]=max(dp[q],dp[q-2]+2)
                if maxloss>=3 and q>=3:dp[q]=max(dp[q],dp[q-3]+5)
            upper+=dp[budget]
        if upper<threshold:return 'state-upper-bound',None
        states.append((P,base))
    assert states
    names=list(edges.values())+list(outer.values())
    lines=['(set-option :timeout 20000)','(set-logic QF_LIA)']
    for name in names:
        lines += [f'(declare-const {name} Int)',f'(assert (and (>= {name} 0) (<= {name} 1)))']
    for v in inner:
        uses=list(edge_at[v].values())+[name for block,name in outer.items() if v in block]
        if uses:lines.append(f'(assert (<= {summ(uses)} {cap[v]}))')
    for side,other in ((a,b),(b,a)):
        for u,v in combinations(side,2):
            common=[]
            for w in other:
                eu='1' if w in fixed[u] else edge_at[u].get(w)
                ev='1' if w in fixed[v] else edge_at[v].get(w)
                if eu is None or ev is None:continue
                if eu=='1':common.append(ev)
                elif ev=='1':common.append(eu)
                else:common.append(f'(ite (and (= {eu} 1) (= {ev} 1)) 1 0)')
            common.extend(name for block,name in outer.items() if u in block and v in block)
            if len(common)>1:lines.append(f'(assert (<= {summ(common)} 1))')
    for P,base in states:
        terms=[num(base)]
        for (u,v),name in edges.items():
            if u in P and v in P:terms.append(f'(* (- 2) {name})')
        for v in inner:
            if v not in P:
                terms.append(penalty_expr(len(fixed[v]&P),
                                         [name for u,name in edge_at[v].items() if u in P]))
        for block,name in outer.items():
            loss=len(set(block)&P)
            if loss>=2:terms.append(f'(* {penalty(loss)} {name})')
        lines.append(f'(assert (>= {summ(terms)} {threshold}))')
    lines.append('(check-sat)')
    return 'solver','\n'.join(lines)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--shard',type=int,default=0)
    parser.add_argument('--shards',type=int,default=1)
    parser.add_argument('--threshold',type=int,default=4)
    parser.add_argument('--max-cost',type=int,default=4)
    parser.add_argument('--limit',type=int,default=0)
    args=parser.parse_args()
    assert 0<=args.shard<args.shards
    all_cases=list(cases())
    print('cores',len(list(cores())),'cases',len(all_cases),'core_counts',
          dict(Counter(x[0] for x in all_cases)),flush=True)
    solver=Solver()
    count=Counter();start=time.monotonic()
    for idx,(ci,key,c,te,pa,pb) in enumerate(all_cases):
        if idx%args.shards!=args.shard:continue
        reason,smt=encode(c,te,pa,pb,args.threshold,args.max_cost)
        if smt is None:count[reason]+=1
        else:
            result=solver.solve(smt);count[result]+=1
            if result!='unsat':
                print(json.dumps({'index':idx,'core':ci,'direct':key[0],'shared':key[1],
                                  'terminal_edges':te,
                                  'pa':[sorted(x) for x in pa],
                                  'pb':[sorted(x) for x in pb],
                                  'result':result}),flush=True)
                if result=='sat':
                    print(solver.solve(smt+'\n(get-model)'),flush=True)
                    raise SystemExit(2)
                raise SystemExit(3)
        if sum(count.values())%100==0:
            print(f'progress {sum(count.values())}: {dict(count)}',flush=True)
        if args.limit and sum(count.values())>=args.limit:break
    print(json.dumps({'shard':args.shard,'shards':args.shards,
                      'threshold':args.threshold,'max_cost':args.max_cost,
                      'counts':dict(count),'elapsed_seconds':round(time.monotonic()-start,3)}),
          flush=True)

if __name__=='__main__':main()
