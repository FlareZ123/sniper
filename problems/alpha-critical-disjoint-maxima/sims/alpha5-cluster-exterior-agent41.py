#!/usr/bin/env python3
"""Exact Boolean reduction for maximum independent core with cluster exterior.
Run with Python 3 and libz3; --emit writes ordinary SMT-LIB 2.
UNSAT is reproducible solver evidence, not an independently checked proof log.
"""
import argparse, ctypes, ctypes.util, itertools, time

def lor(v):
    v=list(v); return 'false' if not v else v[0] if len(v)==1 else '(or '+' '.join(v)+')'
def land(v):
    v=list(v); return 'true' if not v else v[0] if len(v)==1 else '(and '+' '.join(v)+')'
def neg(x): return f'(not {x})'
def imp(x,y): return f'(=> {x} {y})'
def x(j,s): return f'x{j}_{s}'
def a(j,t): return f'a{j}_{t}'
def tight(t): return f't{t}'
def unique(j,s,t): return f'u{j}_{s}_{t}'
def bits(t): return t.bit_count()
def subset(s,t): return s&t==s

def build(k,m,timeout=0):
    full=(1<<k)-1
    ts=list(range(full+1)); ss=[s for s in ts if 1<=bits(s)<=m]
    lines=['(set-logic QF_BV)', '(set-option :produce-models true)']
    if timeout: lines.append(f'(set-option :timeout {timeout})')
    def decl(n): lines.append(f'(declare-const {n} Bool)')
    def ass(f): lines.append('(assert '+f+')')
    def eq(n,formula):
        decl(n); ass(f'(= {n} {formula})')
    for j in range(m):
        for s in ss: decl(x(j,s))
        ass(lor(x(j,s) for s in ss))
        for s,r in itertools.combinations(ss,2):
            if subset(s,r) or subset(r,s): ass(neg(land([x(j,s),x(j,r)])))
        for t in ts: eq(a(j,t),lor(x(j,s) for s in ss if subset(s,t)))
    for c in range(k):
        ass(lor(x(j,s) for j in range(m) for s in ss if s&(1<<c)))
    # q(T)<=|T|, and tight(T) iff equality.
    for t in ts:
        terms=[a(j,t) for j in range(m)]; d=bits(t)
        for block in itertools.combinations(terms,d+1): ass(neg(land(block)))
        eq(tight(t),lor(land(block) for block in itertools.combinations(terms,d)))
    # Every spoke and every column edge must have a size k+1 witness.
    for j in range(m):
        for s in ss:
            for c in range(k):
                b=1<<c
                if s&b:
                    ass(imp(x(j,s),lor(land([tight(t),neg(a(j,t))]) for t in ts if not t&b and subset(s^b,t))))
        for s,r in itertools.combinations(ss,2):
            ass(imp(land([x(j,s),x(j,r)]),lor(tight(t) for t in ts if subset(s|r,t))))
    # Disjoint core complements fail to extend iff some common column
    # has exactly the same unique available type under both omissions.
    for j in range(m):
        for t in ts:
            if bits(t)>m: continue
            for s in ss:
                if subset(s,t):
                    eq(unique(j,s,t),land([x(j,s)]+[neg(x(j,r)) for r in ss if r!=s and subset(r,t)]))
    for t,u in itertools.combinations(ts,2):
        if t|u!=full or max(bits(t),bits(u))>m: continue
        bad=lor(land([unique(j,s,t),unique(j,s,u)]) for j in range(m) for s in ss if subset(s,t&u))
        ass(imp(land([tight(t),tight(u)]),bad))
    # Permuting the columns does not change any condition.
    for j in range(m-1):
        def code(j):
            v=[f'(ite {x(j,s)} #b1 #b0)' for s in reversed(ss)]
            return v[0] if len(v)==1 else '(concat '+' '.join(v)+')'
        ass(f'(bvule {code(j)} {code(j+1)})')
    return '\n'.join(lines)+'\n(check-sat)\n'

def solve(smt):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p]; z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_config.argtypes=[ctypes.c_void_p]; z.Z3_del_context.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]
    z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    cfg=z.Z3_mk_config(); ctx=z.Z3_mk_context(cfg); z.Z3_del_config(cfg)
    try:
        result=z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode()
        if result.strip()=='sat': result+=z.Z3_eval_smtlib2_string(ctx,b'(get-model)').decode()
        return result
    finally: z.Z3_del_context(ctx)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--k',type=int,default=5); p.add_argument('--m',type=int)
    p.add_argument('--emit',action='store_true'); p.add_argument('--timeout',type=int,default=120000)
    args=p.parse_args()
    for m in ([args.m] if args.m else range(1,args.k)):
        s=build(args.k,m,args.timeout)
        if args.emit: print(s); continue
        t=time.monotonic(); print(f'k={args.k} m={m}, SMT bytes={len(s)}',flush=True)
        print(solve(s),flush=True); print(f'elapsed {time.monotonic()-t:.3f}s',flush=True)
