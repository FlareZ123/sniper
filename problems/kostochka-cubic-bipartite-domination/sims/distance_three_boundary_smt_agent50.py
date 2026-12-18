#!/usr/bin/env python3
"""Exact finite boundary-skeleton search for distance-three two-C4 graphs.

This is an overapproximation: every genuine exterior H induces a model, but a
SAT local skeleton need not extend to a finite cubic graph. UNSAT for every
case proves existence of a mixed state with excess <=3; no SAT result alone
refutes the conjecture. The solver uses exact integer/Boolean SMT arithmetic.

Run: python3 distance_three_boundary_smt_agent50.py [--shard I --shards K]
Dependency: libz3 (system shared library; no Python binding required).
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
import argparse
import ctypes
import ctypes.util
import json
import time

# Two independent cross-terminal 2x2 matrices. Row and column permutations
# give these six types; K2,2 is forbidden by C4-freeness.
TYPES = ((), ((0,0),), ((0,0),(1,1)), ((0,0),(0,1)),
         ((0,0),(1,0)), ((0,0),(0,1),(1,0)))
BLOCKS = tuple(frozenset(c) for k in (3,2,1) for c in combinations(range(4),k))
TERMS = frozenset(range(8))
CYCLES = ((0,1,4,5),(2,3,6,7))
PARTNER = {0:1,1:0,2:3,3:2,4:5,5:4,6:7,7:6}

@lru_cache(None)
def patterns(deg):
    """All multisets of nonempty terminal-neighbour blocks with given degrees."""
    def visit(i, d, pairs, out):
        if i == len(BLOCKS):
            if not any(d):
                yield tuple(out)
            return
        b = BLOCKS[i]
        ps = set(combinations(sorted(b),2))
        nmax = min(d[v] for v in b)
        if len(b)>1:
            nmax = 0 if pairs & ps else min(nmax,1)
        for n in range(nmax+1):
            yield from visit(i+1, tuple(x-n*(j in b) for j,x in enumerate(d)),
                             pairs | (ps if n else set()), out+[b]*n)
    return tuple(visit(0,deg,set(),[]))

def summ(xs):
    xs = list(xs)
    return '0' if not xs else xs[0] if len(xs)==1 else '(+ '+' '.join(xs)+')'

def num(n):
    return str(n) if n>=0 else f'(- {-n})'

def penalty(d):
    return 0 if d<=1 else 2 if d==2 else 5

def penalty_expr(f, terms):
    if not terms:
        return str(penalty(f))
    loss = summ([str(f)]+terms)
    return f'(+ (ite (>= {loss} 2) 2 0) (ite (>= {loss} 3) 3 0))'

class Solver:
    def __init__(self):
        path = ctypes.util.find_library("z3")
        if not path:
            raise RuntimeError("libz3 not found")
        z = self.z = ctypes.CDLL(path)
        z.Z3_mk_config.restype = ctypes.c_void_p
        z.Z3_mk_context.argtypes = [ctypes.c_void_p]
        z.Z3_mk_context.restype = ctypes.c_void_p
        z.Z3_del_config.argtypes = [ctypes.c_void_p]
        z.Z3_del_context.argtypes = [ctypes.c_void_p]
        z.Z3_eval_smtlib2_string.argtypes = [ctypes.c_void_p,ctypes.c_char_p]
        z.Z3_eval_smtlib2_string.restype = ctypes.c_char_p
    def solve(self, text):
        z=self.z
        c=z.Z3_mk_config()
        ctx=z.Z3_mk_context(c)
        z.Z3_del_config(c)
        try:
            return z.Z3_eval_smtlib2_string(ctx,text.encode()).decode().strip()
        finally:
            z.Z3_del_context(ctx)

def build(k,l,pa,pb):
    """Return a fixed skeleton; pa lists B-inners, pb lists A-inners."""
    ia = tuple(range(8,8+len(pb)))
    ib = tuple(range(8+len(pb),8+len(pb)+len(pa)))
    a = tuple(range(4))+ia
    b = tuple(range(4,8))+ib
    fixed={v:set() for v in a+b}
    def add(u,v):
        fixed[u].add(v);fixed[v].add(u)
    for u,v in k:
        add(u,6+v)
    for u,v in l:
        add(2+u,4+v)
    for v,block in zip(ib,pa):
        for u in block: add(u,v)
    for v,block in zip(ia,pb):
        for u in block: add(4+u,v)
    assert all(len(fixed[v])==2 for v in TERMS)
    if any(len(fixed[u]&fixed[v])>1
           for side in (a,b) for u,v in combinations(side,2)):
        return None
    return a,b,ia,ib,fixed

def encode(k,l,pa,pb,threshold):
    built=build(k,l,pa,pb)
    if built is None:
        return 'fixed-c4',None
    a,b,ia,ib,fixed=built
    inner=ia+ib
    cap={v:3-len(fixed[v]) for v in inner}
    edges={(u,v):f'e_{u}_{v}' for u,v in product(ia,ib)
           if cap[u] and cap[v]}
    edge_at={v:{} for v in a+b}
    for (u,v),name in edges.items():
        edge_at[u][v]=name;edge_at[v][u]=name
    # A boundary vertex outside T union N(T) has no terminal neighbours.
    # Record only those with >=2 inner neighbours, using a pair/triple block.
    # A block cannot contain a pair already sharing a fixed neighbour.
    outer={}
    for side in (ia,ib):
        for size in (2,3):
            for block in combinations(side,size):
                if all(cap[v] for v in block) and all(
                    not (fixed[u]&fixed[v]) for u,v in combinations(block,2)):
                    outer[block]='o_'+'_'.join(map(str,block))
    states=[]
    for t1,t2 in product(*CYCLES):
        P={t1,PARTNER[t1],t2,PARTNER[t2]}|fixed[t1]|fixed[t2]
        base=24-len(P)-2*len(P&TERMS)-sum(len(fixed[v]&P) for v in P)
        # Terminal residual weights are fully determined by fixed edges.
        for v in TERMS-P:
            loss=len(fixed[v]&P)
            base += 0 if loss==0 else 2 if loss==1 else 5
        # Cheap sound per-state upper bound. Allocate selected-inner stubs
        # independently per side to residual inner losses or outer collisions.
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
            # Every outside vertex loses at most two edges: at most one
            # neighbour from each of the two selected terminals, by C4.
            # Allow collision pairs whenever feasible, even if they conflict.
            outer_possible=any(len(set(block)&P)>=2 for block in outer
                               if block[0] in selected_side)
            if outer_possible:
                upper+=max(dp[budget-2*j]+2*j for j in range(budget//2+1))
            else:
                upper+=dp[budget]
        if upper<threshold:
            return 'state-upper-bound',None
        states.append((P,base))
    names=list(edges.values())+list(outer.values())
    lines=['(set-option :timeout 20000)','(set-logic QF_LIA)']
    for name in names:
        lines += [f'(declare-const {name} Int)',f'(assert (and (>= {name} 0) (<= {name} 1)))']
    for v in inner:
        uses=list(edge_at[v].values())+[name for block,name in outer.items() if v in block]
        if uses: lines.append(f'(assert (<= {summ(uses)} {cap[v]}))')
    # Every pair of represented vertices on one side has at most one common
    # neighbour. Include represented common neighbours and outer blocks.
    for side,other in ((a,b),(b,a)):
        for u,v in combinations(side,2):
            common=[]
            for w in other:
                eu = '1' if w in fixed[u] else edge_at[u].get(w)
                ev = '1' if w in fixed[v] else edge_at[v].get(w)
                if eu is None or ev is None: continue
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

def cases():
    for ki,k in enumerate(TYPES):
        for li,l in enumerate(TYPES):
            if ki==li==0:continue
            da=tuple(2-sum(x==u for x,y in M) for M in (k,l) for u in range(2))
            db=tuple(2-sum(y==v for x,y in M) for M in (l,k) for v in range(2))
            for pa,pb in product(patterns(da),patterns(db)):
                yield ki,li,pa,pb

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--shard',type=int,default=0)
    parser.add_argument('--shards',type=int,default=1)
    parser.add_argument('--threshold',type=int,default=4)
    parser.add_argument('--limit',type=int,default=0)
    args=parser.parse_args()
    assert 0<=args.shard<args.shards
    all_cases=list(cases())
    assert len(all_cases)==9172
    solver=Solver()
    count=Counter()
    start=time.monotonic()
    for idx,(ki,li,pa,pb) in enumerate(all_cases):
        if idx%args.shards!=args.shard:continue
        reason,smt=encode(TYPES[ki],TYPES[li],pa,pb,args.threshold)
        if smt is None:
            count[reason]+=1
        else:
            result=solver.solve(smt)
            count[result]+=1
            if result!='unsat':
                print(json.dumps({'index':idx,'K':ki,'L':li,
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
                      'threshold':args.threshold,'counts':dict(count),
                      'elapsed_seconds':round(time.monotonic()-start,3)}),flush=True)

if __name__=='__main__':main()
