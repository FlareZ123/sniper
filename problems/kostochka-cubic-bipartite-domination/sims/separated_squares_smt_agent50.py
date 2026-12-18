#!/usr/bin/env python3
"""Finite local skeletons for k disjoint squares at pairwise distance >=5.
SAT means only a locally consistent obstruction to the specified state family.
UNSAT for every terminal-block pattern proves a conditional weight bound.
"""
from collections import Counter
from itertools import combinations,product
import argparse,json,time
from distance_three_boundary_smt_agent50 import Solver,summ,num,penalty,penalty_expr

def core_vertices(c):
    return tuple(range(100,100+len(c[1])))

def core(k):
    terms=tuple(range(4*k))
    ta=tuple(t for t in terms if t%4<2)
    tb=tuple(t for t in terms if t%4>=2)
    attachments=tuple((100+t,) for t in terms)
    adj={v:set() for v in terms+tuple(range(100,100+4*k))}
    def add(u,v):
        adj[u].add(v);adj[v].add(u)
    for t in terms:
        add(t,100+t)
    for i in range(k):
        for u,v in product((100+4*i,101+4*i),(102+4*i,103+4*i)):
            add(u,v)
    return attachments,terms,ta,tb,{v:2 for v in terms},adj

def cases(k):
    for bits in product((0,1),repeat=2*k):
        patterns=[[],[]]
        for i in range(k):
            for side in range(2):
                u=4*i+2*side;v=u+1
                patterns[side].extend((frozenset((u,)),frozenset((v,)),frozenset((u,v))) if bits[2*i+side] else
                    (frozenset((u,)),frozenset((u,)),frozenset((v,)),frozenset((v,))))
        yield bits,tuple(patterns[0]),tuple(patterns[1])

def build(c,pa,pb,minimum_distance):
    attachments,terms,ta,tb,deg,core_adj=c
    start=len(terms)
    ia=tuple(range(start,start+len(pb)))
    ib=tuple(range(start+len(pb),start+len(pb)+len(pa)))
    a=ta+ia;b=tb+ib
    fixed={v:set() for v in a+b}
    for v,block in list(zip(ib,pa))+list(zip(ia,pb)):
        for t in block:
            fixed[v].add(t);fixed[t].add(v)
    assert all(len(fixed[t])==2 for t in terms)
    assert all(len(fixed[u]&fixed[v])<=1 for side in (a,b) for u,v in combinations(side,2))
    full={v:set(ns) for v,ns in core_adj.items()}
    for v,ns in fixed.items():full.setdefault(v,set()).update(ns)
    return a,b,ia,ib,fixed,full

def local_states(c,fixed,full,all_states,expanded):
    k=len(c[1])//4
    local=[]
    for j in range(k):
        ts=tuple(range(4*j,4*j+4))
        qs=tuple(100+t for t in ts)
        states={}
        if all_states:
            choices=[D for D in combinations(ts+qs,2)
                     if set(qs)<=set().union(*(({v}|full[v]) for v in D))]
        else:
            choices=[(t,100+(t^1)) for t in ts]
        if expanded:
            choices.append(ts)
        for D in choices:
            P=frozenset().union(*(({v}|full[v])&fixed.keys() for v in D))
            states[P]=min(states.get(P,len(D)),len(D))
        local.append(sorted(states.items(),key=lambda item:(item[1],-len(item[0]),tuple(sorted(item[0])))))
    return ((sum(s for P,s in Ps),frozenset().union(*(P for P,s in Ps))) for Ps in product(*local))

def encode(c,pa,pb,threshold,minimum_distance,all_states,expanded):
    built=build(c,pa,pb,minimum_distance)
    if built is None:return 'fixed-c4',None
    a,b,ia,ib,fixed,full=built
    attachments,terms,ta,tb,deg,_=c
    T=set(terms);inner=ia+ib
    deficit={v:3-deg[v] for v in terms}
    Dtot=sum(deficit.values())
    cap={v:3-len(fixed[v]) for v in inner}
    inner_group={v:next(iter(fixed[v]))//4 for v in inner}
    edges={(u,v):f'e_{u}_{v}' for u,v in product(ia,ib) if cap[u] and cap[v] and (minimum_distance==5 or inner_group[u]==inner_group[v])}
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
    for s,P in local_states(c,fixed,full,all_states,expanded):
        # Weight excess over 4(N-3s), N=n+8, allowing terminal degree 1.
        base=Dtot-4*len(core_vertices(c))+12*s-len(P)-2*sum(deficit[v] for v in P&T)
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
    parser.add_argument('--k',type=int,default=3)
    parser.add_argument('--distance',type=int,choices=(5,6),default=5)
    parser.add_argument('--threshold',type=int,default=4)
    parser.add_argument('--all-states',action='store_true')
    parser.add_argument('--expanded',action='store_true')
    parser.add_argument('--shards',type=int,default=1)
    parser.add_argument('--shard',type=int,default=0)
    args=parser.parse_args()
    c=core(args.k);solver=Solver();count=Counter();start=time.monotonic()
    for i,(bits,pa,pb) in enumerate(cases(args.k)):
        if i%args.shards!=args.shard:continue
        reason,smt=encode(c,pa,pb,args.threshold,args.distance,args.all_states,args.expanded)
        if smt is None:
            count[reason]+=1;continue
        result=solver.solve(smt);count[result]+=1
        print(json.dumps({'index':i,'bits':bits,'result':result,'elapsed':round(time.monotonic()-start,2)}),flush=True)
        if result=='sat':
            model=solver.solve(smt+'\n(get-model)')
            import re
            print('SAT selected variables',re.findall(r'\(define-fun (\w+) \(\) Int\s+1\)',model),flush=True)
            print('SAT complete model',model,flush=True)
        elif result!='unsat':
            print('INCONCLUSIVE',result,flush=True)
    print('summary',args,dict(count),flush=True)
    assert sum(count.values())==len(range(args.shard,4**args.k,args.shards))
    assert set(count)<= {'unsat','state-upper-bound'},dict(count)

if __name__=='__main__':main()
