#!/usr/bin/env python3
"""Exact QF_NRA formulation of the remaining ellipse metric-ear cases.
Generate SMT-LIB; optionally ask an installed libz3 via ctypes (no pip required).
A SAT result requires checking the exact model; UNKNOWN is not a verdict.
"""
import argparse
import ctypes
import ctypes.util
from itertools import combinations


def smt(n, weak=False, timeout=10000, model=False):
    if n not in (5, 6, 7, 8):
        raise ValueError('only the four remaining cardinalities')
    def and_(*xs): return '(and '+ ' '.join(xs)+')'
    def or_(*xs): return '(or '+ ' '.join(xs)+')'
    def sq(x): return f'(* {x} {x})'
    def sub(a,b): return f'(- {a} {b})'
    def d(i,j): return f'd{min(i,j)}_{max(i,j)}'
    def short(i): return f'(< {d(i,(i+1)%n)} delta)'
    def half(i): return or_(f'(> y{i} 0)', and_(f'(= y{i} 0)', f'(> x{i} 0)'))
    def polar(i,j):
        # [0,pi) before [pi,2pi), then strictly positive cross product
        return or_(and_(half(i),f'(not {half(j)})'),
                   and_(f'(= {half(i)} {half(j)})',
                        f'(> (- (* x{i} y{j}) (* y{i} x{j})) 0)'))
    def lex(i,j): return or_(f'(< x{i} x{j})',and_(f'(= x{i} x{j})',f'(< y{i} y{j})'))
    def precedes(i,j,k):
        # nonneighbor j comes before adjacent k in distance/lex ranking from i
        if weak: return f'(<= {d(i,j)} {d(i,k)})'
        return or_(f'(< {d(i,j)} {d(i,k)})',and_(f'(= {d(i,j)} {d(i,k)})',lex(j,k)))
    def diag(i,j): return i!=j and (i-j)%n not in (1,n-1)
    def cap(i):
        return f'(<= (* x{i} x{i} (- R 1) (+ R 1) (+ R 1) (+ R 1)) (* R (- R 2) (- R 2) (- R 2)))'
    lines=['(set-logic QF_NRA)',f'(set-option :timeout {timeout})',
           '(declare-const R Real)','(declare-const delta Real)',
           '(assert (> R (/ 21 10)))','(assert (<= R 3))']
    for i in range(n):
        lines += [f'(declare-const x{i} Real)',f'(declare-const y{i} Real)',
                  f'(assert (= (+ {sq(f"x{i}")} {sq(f"y{i}")}) 1))']
    for i,j in combinations(range(n),2):
        lines += [f'(define-fun {d(i,j)} () Real (+ (* R {sq(sub(f"x{i}",f"x{j}"))}) {sq(sub(f"y{i}",f"y{j}"))}))']
        # Pairwise strict cyclic order, including all distinctness obligations.
        lines += [f'(assert {polar(i,j)})']
    diags=[(i,j) for i,j in combinations(range(n),2) if diag(i,j)]
    lines += ['(assert (> delta 0))',
              '(assert (>= (* delta (+ R 1) (+ R 1) (+ R 1)) (* 27 R R)))',
              '(assert '+or_(*(f'(= delta {d(i,j)})' for i,j in diags))+')']
    for i,j in diags:
        lines += [f'(assert (>= {d(i,j)} delta))',
                  f'(assert (=> (= {d(i,j)} delta) (< (* y{i} y{j}) 0)))',
                  f'(assert (=> (= {d(i,j)} delta) '+
                  (or_(cap(i),cap(j)) if (j-i) in (2,n-2) else and_(cap(i),cap(j)))+'))']
    for i in range(n):
        lines += ['(assert '+or_(*(precedes(i,j,k) for j in range(n) if diag(i,j)
                                    for k in ((i-1)%n,(i+1)%n)))+')',
                  f'(assert (not {and_(short((i-1)%n),short(i))}))']
    # At most four singletons/doublets after joining the short edges.
    lines += ['(assert '+or_(*(and_(*(short(i) for i in ids))
                               for ids in combinations(range(n),n-4)))+')',
              '(check-sat)']
    if model: lines += ['(get-model)']
    return '\n'.join(lines)+'\n'


def solve(src):
    name=ctypes.util.find_library('z3')
    if not name: raise RuntimeError('libz3 not available; pipe SMT-LIB to an external solver')
    z=ctypes.CDLL(name)
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p]
    z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_config.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]
    z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    z.Z3_del_context.argtypes=[ctypes.c_void_p]
    conf=z.Z3_mk_config();ctx=z.Z3_mk_context(conf);z.Z3_del_config(conf)
    try: return z.Z3_eval_smtlib2_string(ctx,src.encode()).decode()
    finally: z.Z3_del_context(ctx)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int,choices=(5,6,7,8));p.add_argument('--weak',action='store_true',help='search for no strict ear, ignoring lex tie wins')
    p.add_argument('--timeout',type=int,default=10000);p.add_argument('--model',action='store_true');p.add_argument('--solve',action='store_true')
    a=p.parse_args();src=smt(a.n,a.weak,a.timeout,a.model)
    print(solve(src) if a.solve else src,end='')
