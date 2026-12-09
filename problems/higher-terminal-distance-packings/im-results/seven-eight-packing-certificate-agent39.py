#!/usr/bin/env python3
"""Exact QF_LIA certificates for seven-label floor-packing theorem.

Python 3; Z3 command-line executable or shared libz3 (tested 4.13.3.0).
No finite upper bound on the packing number or distance entries is assumed.
See seven-eight-packing-agent39.md for the mathematical reduction.
Run: python seven-eight-packing-certificate-agent39.py
Emit one independent SMT-LIB instance: --emit 0 (or 1, 2).
"""
import argparse
import ctypes
import ctypes.util
import itertools as it
import shutil
import subprocess

CASES = [(1,)*7, (2,1,1,1,1,1), (1,1,2,1,1,1)]

def add(*terms):
    terms = [str(x) for x in terms if str(x) != '0']
    return '0' if not terms else terms[0] if len(terms) == 1 else '(+ '+' '.join(terms)+')'
def sub(x,y): return f'(- {x} {y})'
def mul(k,x): return str(x) if k == 1 else f'(* {k} {x})'
def le(x,y): return f'(<= {x} {y})'
def lt(x,y): return f'(< {x} {y})'
def ge(x,y): return f'(>= {x} {y})'
def eq(x,y): return f'(= {x} {y})'
def OR(xs):
    xs = list(xs)
    return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def AND(xs):
    xs = list(xs)
    return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def neg(x): return f'(not {x})'
def q(i,j): return '0' if i==j else f'q{min(i,j)}{max(i,j)}'

def instance(weights, timeout=120000):
    n=len(weights); V=tuple(range(n)); edges=list(it.combinations(V,2))
    labels=tuple(i for i in V for _ in range(weights[i]))
    assert len(labels)==7
    out=['(set-logic QF_LIA)',f'(set-option :timeout {timeout})']
    def ass(x): out.append('(assert '+x+')')
    def dec(x): out.append('(declare-const '+x+' Int)'); return x
    M=dec('M'); c=dec('c')
    ass(ge(M,1)); ass(ge(c,1)); ass(ge(sub(M,c),1))
    for i,j in edges:
        x=dec(q(i,j)); ass(ge(x,1)); ass(le(x,sub(M,c)))
    ass(eq(q(0,1),sub(M,c)))
    # Relabel a largest-distance pair to 0,1. Sort remaining unit-weight vertices.
    doubled=next((i for i in V if weights[i]==2),-1)
    rest=[i for i in V if i not in (0,1,doubled)]
    for i,j in zip(rest,rest[1:]):
        ass(OR([lt(q(0,i),q(0,j)),AND([eq(q(0,i),q(0,j)),le(q(1,i),q(1,j))])]))
    if doubled not in (0,1):
        ass(le(add(*(q(0,i) for i in V if i>1)),add(*(q(1,i) for i in V if i>1))))
    # Triple packing bound and weak triangle inequalities.
    for i,j,k in it.combinations(V,3):
        xs=[q(i,j),q(i,k),q(j,k)]; ass(le(add(*xs),mul(2,M)))
        for t in range(3): ass(le(xs[t],add(1,*(xs[s] for s in range(3) if s!=t))))
    # Hypothetical violation.
    F=add(*(mul(weights[i]*weights[j],q(i,j)) for i,j in edges))
    ass(ge(F,add(mul(12,M),1)))
    # The five-label equality theorem, with repetitions; no q=M is present.
    for I in it.combinations(range(7),5):
        S=[labels[i] for i in I]; W=add(*(q(i,j) for i,j in it.combinations(S,2)))
        ass(le(W,sub(mul(6,M),1)))
    # Averaging the six five-label subsets of any six labels gives <=9M-2.
    for I in it.combinations(range(7),6):
        S=[labels[i] for i in I]; W=add(*(q(i,j) for i,j in it.combinations(S,2)))
        ass(le(W,sub(mul(9,M),2)))
    # Each two-label deletion must contribute >=6M+2, by the five-label bound.
    for a,b in it.combinations(range(7),2):
        i,j=labels[a],labels[b]; S=[labels[t] for t in range(7) if t not in (a,b)]
        ass(ge(add(q(i,j),*(q(i,k) for k in S),*(q(j,k) for k in S)),add(mul(6,M),2)))
    # Two-root geodesic capacity constraint. p_v=max(0,floor(E_v/2)).
    for i,j in edges:
        d=sub(M,q(i,j)); R=[v for v in V if v not in (i,j)]; caps={}
        for v in R:
            E=sub(add(q(i,v),q(j,v)),q(i,j)); p=dec(f'p{i}{j}_{v}'); caps[v]=p
            ass(ge(p,0)); ass(le(p,d))
            ass(OR([AND([eq(p,0),le(E,1)]),AND([ge(p,1),le(mul(2,p),E),le(E,add(mul(2,p),1))])]))
        for v,w in it.combinations(R,2):
            ass(OR([le(add(caps[v],caps[w]),d),lt(q(v,w),d)]))
    # Rectangle bounds plus the residue-sensitive strictness of at least one diagonal.
    for a,b,c0,d0 in it.combinations(V,4):
        for (i,v),(j,w) in [((a,b),(c0,d0)),((a,c0),(b,d0)),((a,d0),(b,c0))]:
            left=add(q(i,v),q(j,w))
            D1=sub(mul(2,M),add(q(v,j),q(i,w)))
            D2=sub(mul(2,M),add(q(i,j),q(v,w)))
            C1=ge(add(q(i,j),q(v,w)),M)
            C2=ge(add(q(v,j),q(i,w)),M)
            ass(OR([neg(C1),le(left,add(D1,2))]))
            ass(OR([neg(C2),le(left,add(D2,2))]))
            ass(OR([neg(C1),neg(C2),le(left,add(D1,1)),le(left,add(D2,1))]))
    out.append('(check-sat)')
    return '\n'.join(out)+'\n'

def solve(smt):
    executable=shutil.which('z3')
    if executable:
        result=subprocess.run([executable,'-in','-smt2'],input=smt,text=True,capture_output=True,check=True)
        return result.stdout.strip()
    name=ctypes.util.find_library('z3')
    if not name: raise RuntimeError('Install Z3 command line or shared library libz3')
    z=ctypes.CDLL(name); ptr=ctypes.c_void_p
    z.Z3_mk_config.restype=ptr
    z.Z3_del_config.argtypes=[ptr]
    z.Z3_mk_context.argtypes=[ptr]; z.Z3_mk_context.restype=ptr
    z.Z3_del_context.argtypes=[ptr]
    z.Z3_eval_smtlib2_string.argtypes=[ptr,ctypes.c_char_p]; z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    cfg=z.Z3_mk_config(); ctx=z.Z3_mk_context(cfg); z.Z3_del_config(cfg)
    try: return z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode().strip()
    finally: z.Z3_del_context(ctx)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--emit',type=int,choices=range(3)); p.add_argument('--timeout',type=int,default=120000)
    a=p.parse_args()
    if a.emit is not None:
        print(instance(CASES[a.emit],a.timeout),end=''); return
    for k,w in enumerate(CASES):
        status=solve(instance(w,a.timeout))
        print('case',k,'weights',w,'status',status,flush=True)
        if status!='unsat': raise SystemExit('NOT CERTIFIED: '+status)
    print('All three unbounded integer instances infeasible.')
if __name__=='__main__': main()
