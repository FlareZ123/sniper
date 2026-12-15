#!/usr/bin/env python3
"""Independent endpoint-boundary formula for AP + at most 3 points.
Unbounded QF_LRA relaxation (or QF_LIA); no coordinate cutoff."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
import argparse, ctypes as C, shutil, subprocess, time

def representatives():
    cuts=sorted({F(0),F(1,2)}|{F(m,2*a) for a in range(1,5) for m in range(1,a)})
    samples=sorted(set(cuts[1:-1])|{(a+b)/2 for a,b in zip(cuts,cuts[1:])})
    for k in range(1,4):
        for h in range(k+1): yield (F(0),)*(k-h)+(F(1,2),)*h
        if k==2:
            for r in samples: yield (r,1-r)
        if k==3:
            for r in samples:
                yield (r,1-r,F(0)); yield (r,1-r,F(1,2)); yield (r,r,1-r)

def smt(f,logic='QF_LRA',timeout=120000,solver='z3'):
    lines=[f'(set-logic {logic})']
    if solver=='z3': lines.append(f'(set-option :timeout {timeout})')
    typ='Real' if logic=='QF_LRA' else 'Int'
    def app(op,*xs): return '('+op+' '+' '.join(map(str,xs))+')'
    def add(*xs): return app('+',*xs) if len(xs)>1 else str(xs[0]) if xs else '0'
    def sub(x,y): return app('-',x,y)
    def conj(xs): return app('and',*xs) if xs else 'true'
    def disj(xs): return app('or',*xs) if xs else 'false'
    def literal(k): return str(k) if k>=0 else app('-',-k)
    def declare(name): lines.append(f'(declare-const {name} {typ})'); return name
    def define(name,expr): lines.append(f'(define-fun {name} () {typ} {expr})'); return name
    def require(expr): lines.append(app('assert',expr))
    n=declare('n'); ts=[declare(f'x{i}') for i in range(len(f))]
    require(app('>=',n,5))
    for i,fi in enumerate(f):
        if fi==0: require(disj([app('<=',ts[i],literal(-1)),app('>=',ts[i],add(n,1))]))
        for j in range(i):
            if fi==f[j]: require(app('>=',ts[i],add(ts[j],1)))
    groups={'S':defaultdict(list),'D':defaultdict(list)}
    def interval(tag,lo,hi,offset):
        shift=offset//1; res=offset-shift
        i=sum(map(len,groups[tag].values()))
        l=define(f'{tag}{i}l',add(lo,literal(shift)))
        u=define(f'{tag}{i}u',add(hi,literal(shift)))
        groups[tag][res].append((l,u))
    interval('S',0,add(n,n,1),F(0))
    interval('D',app('-',n),add(n,1),F(0))
    for i,fi in enumerate(f):
        x=ts[i]
        interval('S',x,add(x,n,1),fi)
        interval('D',sub(x,n),add(x,1),fi)
        interval('D',app('-',x),add(sub(n,x),1),-fi)
    for i,j in combinations_with_replacement(range(len(f)),2):
        x=add(ts[i],ts[j]); interval('S',x,add(x,1),f[i]+f[j])
    for i,j in combinations(range(len(f)),2):
        for a,b in [(i,j),(j,i)]:
            x=sub(ts[a],ts[b]); interval('D',x,add(x,1),f[a]-f[b])
    def union_size(tag):
        # True left/right boundaries have uncovered immediate left/right.
        # Equal endpoints are charged once, regardless of interval order.
        terms=[]
        for g,ints in enumerate(groups[tag].values()):
            for i,(l,u) in enumerate(ints):
                left=[conj([app('<',p,l),app('<=',l,q)]) for p,q in ints]
                left += [app('=',p,l) for p,q in ints[:i]]
                right=[conj([app('<=',p,u),app('<',u,q)]) for p,q in ints]
                right += [app('=',q,u) for p,q in ints[:i]]
                terms.append(define(f'{tag}c{g}_{i}',sub(app('ite',disj(right),0,u),app('ite',disj(left),0,l))))
        return define(tag+'len',add(*terms))
    s=union_size('S'); d=union_size('D')
    require(app('<',d,s)); lines.append('(check-sat)')
    return '\n'.join(lines)+'\n'

def solve(source,solver,timeout):
    exe=shutil.which(solver)
    if exe:
        args=[exe,'-in'] if solver=='z3' else [exe,'--lang=smt2','--produce-proofs','--check-proofs',f'--tlimit-per={timeout}']
        p=subprocess.run(args,input=source,text=True,capture_output=True,timeout=timeout/1000+15,check=True)
        if p.stderr.strip(): raise RuntimeError(p.stderr)
        return p.stdout.strip()
    if solver!='z3': raise RuntimeError('solver not installed')
    lib=C.CDLL('libz3.so.4')
    lib.Z3_mk_config.restype=C.c_void_p
    lib.Z3_mk_context.argtypes=[C.c_void_p]; lib.Z3_mk_context.restype=C.c_void_p
    lib.Z3_del_config.argtypes=[C.c_void_p]; lib.Z3_del_context.argtypes=[C.c_void_p]
    lib.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]; lib.Z3_eval_smtlib2_string.restype=C.c_char_p
    cfg=lib.Z3_mk_config(); ctx=lib.Z3_mk_context(cfg); lib.Z3_del_config(cfg)
    try: return lib.Z3_eval_smtlib2_string(ctx,source.encode()).decode().strip()
    finally: lib.Z3_del_context(ctx)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--solver',choices=['z3','cvc5'],default='z3')
    p.add_argument('--logic',choices=['QF_LRA','QF_LIA'],default='QF_LRA')
    p.add_argument('--timeout-ms',type=int,default=120000)
    p.add_argument('--case',type=int,action='append')
    args=p.parse_args()
    reps=list(representatives()); assert len(reps)==len(set(reps))==53
    H={0,2,3,4,7,11,12,14}
    assert not any(all(a+i*d in H for i in range(5)) for a in H for d in range(1,4))
    A={0,1,3,24}|set(range(7,18))
    assert (len({x+y for x in A for y in A}),len({x-y for x in A for y in A}))==(42,41)
    selected=range(len(reps)) if args.case is None else args.case
    count=0
    for i in selected:
        start=time.monotonic(); f=reps[i]
        ans=solve(smt(f,args.logic,args.timeout_ms,args.solver),args.solver,args.timeout_ms)
        print(i,','.join(map(str,f)),ans,round(time.monotonic()-start,3),flush=True)
        if ans!='unsat': raise RuntimeError(f'case {i}: expected unsat, got {ans}')
        count+=1
    print(f'PASS: {count} unbounded {args.logic} endpoint obligations ({args.solver})',flush=True)

if __name__=='__main__': main()
