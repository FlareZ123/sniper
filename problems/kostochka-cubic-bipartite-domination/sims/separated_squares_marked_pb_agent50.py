#!/usr/bin/env python3
"""Marked-residual PB proof search with exact lazy state refinement."""
import argparse,json,time
from collections import Counter
from itertools import combinations,product
from z3 import Bool,BoolVal,Not,And,Or,Implies,SolverFor,is_true,sat,unsat
from separated_squares_pb_agent50 import atleast,atmost,pbge,pbeq,canonical_bits
from separated_squares_smt_agent50 import core,cases,build,local_states

def setup(c,pa,pb,args):
    a,b,ia,ib,fixed,full=build(c,pa,pb,args.distance)
    terms=c[1];T=set(terms);inner=ia+ib
    cap={v:3-len(fixed[v]) for v in inner}
    group={v:next(iter(fixed[v]))//4 for v in inner}
    edges={(u,v):Bool(f'e_{u}_{v}') for u,v in product(ia,ib) if cap[u] and cap[v]
           and (args.distance==5 or group[u]==group[v])}
    edge_at={v:{} for v in a+b}
    for (u,v),x in edges.items():
        edge_at[u][v]=x;edge_at[v][u]=x
    outer={}
    for side in (ia,ib):
        for size in (2,3):
            for block in combinations(side,size):
                if all(cap[v] for v in block) and all(not (fixed[u]&fixed[v]) for u,v in combinations(block,2)):
                    outer[block]=Bool('o_'+'_'.join(map(str,block)))
    solver=SolverFor('QF_FD');solver.set(timeout=args.timeout*1000)
    solver.set('random_seed',args.seed)
    usage={}
    for v in inner:
        uses=list(edge_at[v].values())+[x for block,x in outer.items() if v in block]
        usage[v]=uses;solver.add(atmost(uses,cap[v]))
    for side,other in ((a,b),(b,a)):
        for u,v in combinations(side,2):
            common=[]
            for w in other:
                eu=BoolVal(True) if w in fixed[u] else edge_at[u].get(w)
                ev=BoolVal(True) if w in fixed[v] else edge_at[v].get(w)
                if eu is not None and ev is not None:common.append(And(eu,ev))
            common.extend(x for block,x in outer.items() if u in block and v in block)
            solver.add(atmost(common,1))
    nonclosed=Or(*([Not(atleast(usage[v],cap[v])) for v in inner]+
                   [x for block,x in outer.items() if len(block)==2]))
    triples=[x for block,x in outer.items() if len(block)==3]
    n0=2*len(terms)+len(inner)
    max_triples=sum(cap.values())//3
    r0=Or(*(pbeq(triples,q) for q in range(max_triples+1) if (n0+q)%3==0))
    r1=Or(*(pbeq(triples,q) for q in range(max_triples+1) if (n0+q)%3==1))
    need8=And(Not(nonclosed),Or(r0,r1));need12=And(Not(nonclosed),r0)
    if args.open_only:solver.add(nonclosed)
    if args.symmetry:
        # Every orbit has a lexicographic minimum under the full automorphism
        # group. Impose only a generator subset: this preserves existence.
        variables={**edges,**outer}
        keys=sorted(variables)
        permutations=[]
        for t in sorted(T):
            twins=sorted(v for v in fixed[t] if fixed[v]=={t})
            if len(twins)==2:
                u,v=twins
                permutations.append({u:v,v:u})
        for t in sorted(T):
            u=t^1
            if t>u:continue
            aa=sorted(fixed[t]-fixed[u])
            bb=sorted(fixed[u]-fixed[t])
            assert len(aa)==len(bb)
            perm={t:u,u:t}
            for v,w in zip(aa,bb):perm[v]=w;perm[w]=v
            permutations.append(perm)
        for perm in permutations:
            # The edge key is sorted because ia precedes ib in vertex IDs.
            suffix=BoolVal(True)
            for key in reversed(keys):
                mapped=tuple(sorted(perm.get(v,v) for v in key))
                assert mapped in variables,(key,mapped)
                x,y=variables[key],variables[mapped]
                if key!=mapped:
                    suffix=Or(And(Not(x),y),And(x==y,suffix))
            solver.add(suffix)
    return solver, fixed, full, T, inner, edges, edge_at, outer, nonclosed, need8, need12, n0

def state_constraint(data,cost,P,M):
    solver,fixed,full,T,inner,edges,edge_at,outer,nc,need8,need12,n0=data
    D=P-M
    base=-3*len(T)+12*cost-len(D)-2*len(D&T)-len(M&T)
    base-=sum(len(fixed[v]&D) for v in D)+sum(len(fixed[v]&D) for v in M)
    weighted=[];min2=[]
    for (u,v),x in edges.items():
        w=2 if u in D and v in D else 1 if (u in D and v in M) or (v in D and u in M) else 0
        if w:weighted.append((Not(x),w));base-=w
    for v in fixed:
        if v in D:continue
        f=len(fixed[v]&D);xs=[x for u,x in edge_at[v].items() if u in D]
        degree=2 if v in T else 3
        min2.append(atmost(xs,degree-2-f))
        if v in M:continue
        for n,w in ((degree-1,2),(degree,3)):
            if f>=n:base+=w
            elif f+len(xs)>=n:weighted.append((atleast(xs,n-f),w))
    for block,x in outer.items():
        loss=len(set(block)&D)
        if loss>=2:
            weighted.append((x,2 if loss==2 else 5))
            min2.append(Not(x))
    good=And(*min2)
    for condition,threshold in ((BoolVal(True),4),(need8,8),(need12,12)):
        solver.add(Implies(condition,pbge(weighted,threshold-base)))
        if M:
            discount=1 if len(M)==3 else 2
            solver.add(Implies(And(condition,good),pbge(weighted,threshold+discount-base)))

def concrete(data,model):
    _,fixed,_,T,inner,edges,_,outer,nc,_,_,n0=data
    adj={v:set(ns) for v,ns in fixed.items()}
    active_edges=[e for e,x in edges.items() if is_true(model.eval(x,model_completion=True))]
    active_outer=[e for e,x in outer.items() if is_true(model.eval(x,model_completion=True))]
    for u,v in active_edges:adj[u].add(v);adj[v].add(u)
    for i,block in enumerate(active_outer):
        z=max(fixed)+1+i;adj[z]=set(block)
        for v in block:adj[v].add(z)
    # Model may omit edges to single-incidence outside vertices. They never
    # create a multiple loss; compute residual degrees from original 2/3.
    nonclosed=is_true(model.eval(nc,model_completion=True))
    threshold=4 if nonclosed else 12-4*((n0+len(active_outer))%3)
    return adj,threshold,active_edges,active_outer,nonclosed

def evaluate(adj,T,cost,P,M):
    D=P-M
    deficit=2*len(D&T)+len(M&T)
    internal=sum(len(adj[v]&D) for v in D)
    cross=sum(len(adj[v]&D) for v in M)
    delta=-3*len(T)+12*cost-len(D)-deficit-internal-cross
    good=True
    # Only neighbours of deleted vertices need be checked. Others start at
    # degree >=2; omitted outside singleton vertices lose at most one edge.
    boundary=set().union(*(adj[v] for v in D))-D
    for v in boundary:
        deg=(2 if v in T else 3)-len(adj[v]&D)
        if deg<2:good=False
        if v not in M:delta+=2 if deg==1 else 5 if deg==0 else 0
    if M and good:delta-=1 if len(M)==3 else 2
    return delta

def mixed_states(c,fixed,full,max_marks):
    k=len(c[1])//4
    for ts in product(*(range(4*j,4*j+4) for j in range(k))):
        S=set(ts)|{100+(t^1) for t in ts}
        P=frozenset().union(*(({v}|full[v])&fixed.keys() for v in S))
        R=sorted(P-set(ts))
        for m in range(1,min(max_marks,len(R))+1):
            for marks in combinations(R,m):yield 2*k,P,frozenset(marks)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--distance',type=int,choices=(5,6),default=5)
    p.add_argument('--timeout',type=int,default=300)
    p.add_argument('--seed',type=int,default=0)
    p.add_argument('--max-marks',type=int,default=3)
    p.add_argument('--iterations',type=int,default=80)
    p.add_argument('--open-only',action='store_true')
    p.add_argument('--symmetry',action='store_true')
    p.add_argument('--eager',action='store_true')
    p.add_argument('--shard',type=int,default=0)
    p.add_argument('--shards',type=int,default=1)
    args=p.parse_args()
    c=core(3);count=Counter();start=time.monotonic()
    pats=[(bits,pa,pb) for bits,pa,pb in cases(3) if canonical_bits(bits)]
    for j,(bits,pa,pb) in enumerate(pats):
        if j%args.shards!=args.shard:continue
        data=setup(c,pa,pb,args);solver,fixed,full,T,*_=data
        for cost,P in local_states(c,fixed,full,False,True):state_constraint(data,cost,P,frozenset())
        candidates=list(mixed_states(c,fixed,full,args.max_marks))
        added=set()
        if args.eager:
            # Eagerly test the inexpensive one-mark states and the terminal-only
            # marked subsets. They are necessary in every counterexample.
            for cost,P,M in candidates:
                if len(M)==1 or M<=T:
                    state_constraint(data,cost,P,M);added.add((cost,P,M))
        print('start',j,bits,'marked_candidates',len(candidates),flush=True)
        for it in range(args.iterations):
            result=solver.check()
            print(json.dumps({'index':j,'iteration':it,'result':str(result),'elapsed':round(time.monotonic()-start,2)}),flush=True)
            if result!=sat:
                count[str(result)]+=1
                if result!=unsat:print('reason',solver.reason_unknown(),flush=True)
                break
            adj,threshold,edges,outer,nc=concrete(data,solver.model())
            repairs=[]
            for cost,P,M in candidates:
                delta=evaluate(adj,T,cost,P,M)
                if delta<threshold:
                    assert (cost,P,M) not in added,'concrete/encoded discrepancy'
                    repairs.append((delta,cost,P,M))
            if not repairs:
                print(json.dumps({'edges':edges,'outer':outer,'nonclosed':nc,'threshold':threshold}),flush=True)
                count['unrepaired-sat']+=1;break
            # Add several of the strongest distinct repairs to exclude the
            # current model and similar ones without thousands of eager states.
            repairs.sort(key=lambda x:x[0])
            selected=repairs[:min(24,len(repairs))]
            for delta,cost,P,M in selected:
                state_constraint(data,cost,P,M);added.add((cost,P,M))
            print('repairs',len(repairs),'best',repairs[0][0],'added_total',len(added),flush=True)
        else:count['iteration-limit']+=1
    print('summary',args,dict(count),flush=True)
    assert sum(count.values())==len(range(args.shard,len(pats),args.shards))
    assert set(count)<= {'unsat'},dict(count)
if __name__=='__main__':main()
