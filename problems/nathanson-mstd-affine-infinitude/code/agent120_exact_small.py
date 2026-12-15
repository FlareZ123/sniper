#!/usr/bin/env python3
"""Exact QF_LRA + pseudo-Boolean existence model, no coordinate bound.

By default asks for a noncollinear rational planar MSTD set of cardinality n.
--line removes the noncollinearity conditions, hence asks for any integer MSTD
pattern (after rational scaling). --max-class q bounds UNORDERED sum reps,
including diagonal pairs. --control pins the independently found planar 11-set.
Local replay uses libz3 4.13.3.0; CI may install z3-solver==4.13.3.0.
"""
import argparse
import ctypes as C
import ctypes.util
from fractions import Fraction
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import time

def generate(n, timeout_ms, max_class=0, planar=True, control=False, parity_rank=1):
    S=list(combinations_with_replacement(range(n),2))
    D=list(combinations(range(n),2))
    rels={}
    def eq(p,q):
        p,q=sorted((tuple(sorted(p)),tuple(sorted(q))))
        if p==q: return 'true'
        i,j=p; k,l=q
        # Strict x order: distinct equal-sum pairs must be properly nested.
        if not (i<k and l<j): return 'false'
        key=(i,j,k,l)
        if key not in rels: rels[key]='e'+'_'.join(map(str,key))
        return rels[key]
    def Or(xs):
        xs=[x for x in xs if x!='false']
        return 'true' if 'true' in xs else ('(or '+' '.join(xs)+')' if xs else 'false')
    def Not(x):
        return {'false':'true','true':'false'}.get(x,f'(not {x})')
    L=[f'(set-option :timeout {timeout_ms})','(set-option :produce-models true)',
       '(set-option :smt.arith.solver 6)','(set-option :smt.random_seed 120)',
       '(set-option :sat.random_seed 120)','(set-logic QF_LRA)']
    for i in range(n):
        L.extend([f'(declare-const x{i} Real)',f'(declare-const y{i} Real)',
                  f'(declare-const b{i} Bool)'])
        if parity_rank==2: L.append(f'(declare-const c{i} Bool)')
    if planar:
        L.extend(['(assert (not b0))',f'(assert (not b{n-1}))',
                  '(assert '+Or([f'b{i}' for i in range(1,n-1)])+')'])
        if parity_rank==2:
            L.extend(['(assert (not c0))',
                      '(assert '+Or([f'c{i}' for i in range(1,n)])+')',
                      '(assert '+Or([f'(xor b{i} c{i})' for i in range(1,n)])+')'])
    L.extend(['(assert (= x0 0))',f'(assert (= x{n-1} 1))',
              '(assert (= y0 0))',f'(assert (= y{n-1} 0))',
              f'(assert (<= x1 (- 1 x{n-2})))'])
    L.extend(f'(assert (< x{i} x{i+1}))' for i in range(n-1))
    L.extend(f'(assert (and (<= -1 y{i}) (<= y{i} 1)))' for i in range(1,n-1))
    if planar: L.append('(assert '+Or([f'(= y{i} 1)' for i in range(1,n-1)])+')')
    sr=[]; dr=[]; clauses=[]
    for i,p in enumerate(S):
        rep=f's{i}'; sr.append(rep)
        clauses.append((rep,Not(Or([eq(p,q) for q in S[:i]]))))
    for i,(a,b) in enumerate(D):
        rep=f'd{i}'; dr.append(rep)
        clauses.append((rep,Not(Or([eq((b,c),(a,d)) for c,d in D[:i]]))))
    for (i,j,k,l),e in rels.items():
        L.append(f'(declare-const {e} Bool)')
        L.append(f'(assert (= {e} (= (+ x{i} x{j}) (+ x{k} x{l}))))')
        if planar:
            L.append(f'(assert (=> {e} (= (+ y{i} y{j}) (+ y{k} y{l}))))')
            L.append(f'(assert (=> {e} (= (xor b{i} b{j}) (xor b{k} b{l}))))')
            if parity_rank==2:
                L.append(f'(assert (=> {e} (= (xor c{i} c{j}) (xor c{k} c{l}))))')
    for v,cl in clauses:
        L.append(f'(declare-const {v} Bool)')
        L.append(f'(assert (= {v} {cl}))')
    # |S| >= 2*delta+2 iff |S|+2*(binom(n,2)-delta)>=2*binom(n,2)+2.
    L.append(f'(assert ((_ pbge {2*len(D)+2} '+('1 '*len(S))+
             ('2 '*len(D)).strip()+') '+' '.join(sr+list(map(Not,dr)))+'))')
    if max_class:
        for p in S:
            terms=[eq(p,q) for q in S if q!=p]; terms=[t for t in terms if t!='false']
            if len(terms)>=max_class:
                L.append(f'(assert ((_ at-most {max_class-1}) '+' '.join(terms)+'))')
    if control:
        assert n==11 and planar
        A={(sgn*x,sgn*y) for x,y in [(0,3),(2,-1),(2,1),(3,-2),(3,2)]
           for sgn in (-1,1)}|{(1,0)}
        P=sorted(x+14*y for x,y in A)
        assert len(set(P))==11
        P=[x-P[0] for x in P]
        if P[1]>P[-1]-P[-2]: P=[P[-1]-x for x in reversed(P)]
        for i,x in enumerate(P):
            f=Fraction(x,P[-1])
            L.append(f'(assert (= x{i} (/ {f.numerator} {f.denominator})))')
    L.extend(['(check-sat)','(get-info :all-statistics)'])
    return '\n'.join(L)+'\n'

def solve(s):
    try:
        import z3
        lib=str(Path(z3.__file__).parent/'lib'/'libz3.so')
        if not Path(lib).is_file(): raise ImportError
    except ImportError:
        lib=ctypes.util.find_library('z3') or 'libz3.so.4'
    z=C.CDLL(lib)
    z.Z3_get_full_version.restype=C.c_char_p
    print('Z3',z.Z3_get_full_version().decode(),flush=True)
    z.Z3_mk_config.restype=C.c_void_p
    z.Z3_mk_context.argtypes=[C.c_void_p]; z.Z3_mk_context.restype=C.c_void_p
    z.Z3_del_config.argtypes=[C.c_void_p]
    z.Z3_del_context.argtypes=[C.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]
    z.Z3_eval_smtlib2_string.restype=C.c_char_p
    cfg=z.Z3_mk_config(); ctx=z.Z3_mk_context(cfg); z.Z3_del_config(cfg)
    t=time.monotonic()
    out=z.Z3_eval_smtlib2_string(ctx,s.encode()).decode()
    print(out,flush=True)
    print('elapsed_seconds',time.monotonic()-t,flush=True)
    status=out.splitlines()[0].strip()
    if status=='sat':
        print(z.Z3_eval_smtlib2_string(ctx,b'(get-model)').decode(),flush=True)
    z.Z3_del_context(ctx)
    return status

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--n',type=int,required=True)
    p.add_argument('--timeout-ms',type=int,default=900000)
    p.add_argument('--max-class',type=int,default=0)
    p.add_argument('--line',action='store_true')
    p.add_argument('--control',action='store_true')
    p.add_argument('--parity-rank',type=int,choices=(1,2),default=1)
    p.add_argument('--emit',type=Path)
    p.add_argument('--emit-only',action='store_true')
    p.add_argument('--expect',choices=('sat','unsat','unknown'))
    a=p.parse_args()
    s=generate(a.n,a.timeout_ms,a.max_class,not a.line,a.control,a.parity_rank)
    if a.emit: a.emit.write_text(s)
    if a.emit_only: return
    status=solve(s)
    if a.expect and status!=a.expect: raise SystemExit(f'expected {a.expect}, got {status}')
    if status=='unknown' and a.expect is None: raise SystemExit(2)

if __name__=='__main__': main()
