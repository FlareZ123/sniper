#!/usr/bin/env python3
"""Exact Boolean/pseudo-Boolean boundary model with closed-skeleton residue test."""
import argparse,json,time
from collections import Counter
from itertools import combinations,product
from z3 import Bool, BoolVal, Not, And, Or, Implies, AtMost, AtLeast, PbGe, PbEq, SolverFor, is_true, sat, unsat
from separated_squares_smt_agent50 import core,cases,build,local_states

def atleast(xs,n):
    if n<=0:return BoolVal(True)
    if n>len(xs):return BoolVal(False)
    return AtLeast(*xs,n)

def atmost(xs,n):
    if n<0:return BoolVal(False)
    if n>=len(xs):return BoolVal(True)
    return AtMost(*xs,n)

def pbge(terms,n):
    if n<=0:return BoolVal(True)
    if n>sum(w for _,w in terms):return BoolVal(False)
    return PbGe(terms,n)

def pbeq(xs,n):
    if not xs:return BoolVal(n==0)
    return PbEq([(x,1) for x in xs],n)

def canonical_bits(bits):
    pairs=tuple(zip(bits[::2],bits[1::2]))
    a=tuple(sorted(pairs));b=tuple(sorted((y,x) for x,y in pairs))
    return pairs==min(a,b)

def encode(c,pa,pb,args):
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
    s=SolverFor('QF_FD');s.set(timeout=args.timeout*1000)
    s.set('random_seed',args.seed)
    usage={}
    for v in inner:
        uses=list(edge_at[v].values())+[x for block,x in outer.items() if v in block]
        usage[v]=uses;s.add(atmost(uses,cap[v]))
    for side,other in ((a,b),(b,a)):
        for u,v in combinations(side,2):
            common=[]
            for w in other:
                eu=BoolVal(True) if w in fixed[u] else edge_at[u].get(w)
                ev=BoolVal(True) if w in fixed[v] else edge_at[v].get(w)
                if eu is not None and ev is not None:common.append(And(eu,ev))
            common.extend(x for block,x in outer.items() if u in block and v in block)
            s.add(atmost(common,1))
    # If no inner capacity is unfilled and all outside blocks are triples,
    # these vertices already induce a closed cubic component.  Thus its order
    # is exactly 8k + number of inners + number of selected triples.
    nonclosed=Or(*([Not(atleast(usage[v],cap[v])) for v in inner]+
                   [x for block,x in outer.items() if len(block)==2]))
    triples=[x for block,x in outer.items() if len(block)==3]
    n0=2*len(terms)+len(inner)
    max_triples=sum(cap.values())//3
    r0=Or(*(pbeq(triples,q) for q in range(max_triples+1) if (n0+q)%3==0))
    r1=Or(*(pbeq(triples,q) for q in range(max_triples+1) if (n0+q)%3==1))
    if args.open_only:s.add(nonclosed)
    for cost,P in local_states(c,fixed,full,args.all_states,args.expanded):
        base=len(terms)-4*len(terms)+12*cost-len(P)-2*len(P&T)
        base-=sum(len(fixed[v]&P) for v in P)
        weighted=[]
        for (u,v),x in edges.items():
            if u in P and v in P:
                weighted.append((Not(x),2));base-=2
        for v in inner:
            if v not in P:
                f=len(fixed[v]&P)
                xs=[x for u,x in edge_at[v].items() if u in P]
                for n,w in ((2,2),(3,3)):
                    if f>=n:base+=w
                    elif f+len(xs)>=n:weighted.append((atleast(xs,n-f),w))
        # Residual terminals are degree two and lose no edges for these states.
        assert all(not(fixed[t]&P) for t in T-P)
        for block,x in outer.items():
            loss=len(set(block)&P)
            if loss>=2:weighted.append((x,2 if loss==2 else 5))
        s.add(pbge(weighted,args.threshold-base))
        if args.residue:
            s.add(Implies(And(Not(nonclosed),Or(r0,r1)),pbge(weighted,8-base)))
            s.add(Implies(And(Not(nonclosed),r0),pbge(weighted,12-base)))
    return s,edges,outer,nonclosed

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--k',type=int,default=3)
    p.add_argument('--distance',type=int,choices=(5,6),default=5)
    p.add_argument('--threshold',type=int,default=4)
    p.add_argument('--timeout',type=int,default=180)
    p.add_argument('--seed',type=int,default=0)
    p.add_argument('--residue',action='store_true')
    p.add_argument('--open-only',action='store_true')
    p.add_argument('--expanded',action='store_true')
    p.add_argument('--all-states',action='store_true')
    p.add_argument('--shard',type=int,default=0)
    p.add_argument('--shards',type=int,default=1)
    args=p.parse_args()
    c=core(args.k);count=Counter();start=time.monotonic()
    pats=[(bits,pa,pb) for bits,pa,pb in cases(args.k) if canonical_bits(bits)]
    print('canonical patterns',len(pats),flush=True)
    for j,(bits,pa,pb) in enumerate(pats):
        if j%args.shards!=args.shard:continue
        s,edges,outer,nc=encode(c,pa,pb,args)
        result=s.check();count[str(result)]+=1
        print(json.dumps({'index':j,'bits':bits,'result':str(result),'elapsed':round(time.monotonic()-start,2)}),flush=True)
        if result==sat:
            m=s.model()
            print(json.dumps({'edges':[e for e,x in edges.items() if is_true(m.eval(x,model_completion=True))],
                              'outer':[e for e,x in outer.items() if is_true(m.eval(x,model_completion=True))],
                              'nonclosed':is_true(m.eval(nc,model_completion=True))}),flush=True)
        if result!=sat and result!=unsat:
            print('reason',s.reason_unknown(),flush=True)
    print('summary',args,dict(count),flush=True)
    assert sum(count.values())==len(range(args.shard,len(pats),args.shards))
    assert set(count)<= {'unsat'},dict(count)
if __name__=='__main__':main()
