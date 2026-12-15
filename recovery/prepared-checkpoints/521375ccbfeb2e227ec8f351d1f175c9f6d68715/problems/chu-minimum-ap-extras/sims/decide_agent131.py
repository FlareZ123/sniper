#!/usr/bin/env python3
"""Exact QF_LIA decision for AP plus three points, after residue reduction.
No coordinate or length bounds. See the manuscript for the reduction.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from pathlib import Path
import argparse, ctypes as C, time, subprocess, shutil

def representatives():
    out=[(F(0),)*(3-k)+(F(1,2),)*k for k in range(4)]
    bs=sorted({F(0),F(1,2)} | {F(m,2*q) for q in range(1,5) for m in range(1,q)})
    rs=sorted(set(bs[1:-1])|{(a+b)/2 for a,b in zip(bs,bs[1:])})
    for r in rs:
        out += [(r,1-r,F(0)),(r,1-r,F(1,2)),(r,r,1-r)]
    return out

def make_smt(f,timeout=60000,proof=False,solver="z3"):
    out=['(set-logic QF_LIA)']
    if solver=="z3":
        out += [f'(set-option :timeout {timeout})']
    if proof:
        out += ['(set-option :produce-proofs true)']
    def decl(name):
        out.append(f'(declare-const {name} Int)')
        return name
    def df(name,e,typ='Int'):
        out.append(f'(define-fun {name} () {typ} {e})')
        return name
    def ass(e):out.append(f'(assert {e})')
    def val(i):return str(i) if i>=0 else f'(- {-i})'
    def add(*a):return f'(+ {" ".join(map(str,a))})' if len(a)>1 else str(a[0])
    def sub(a,b):return f'(- {a} {b})'
    def neg(a):return f'(- {a})'
    def mul(a,b):return f'(* {a} {b})'
    def eq(a,b):return f'(= {a} {b})'
    def lt(a,b):return f'(< {a} {b})'
    def le(a,b):return f'(<= {a} {b})'
    def And(*a):return 'true' if not a else a[0] if len(a)==1 else f'(and {" ".join(a)})'
    def Or(*a):return 'false' if not a else a[0] if len(a)==1 else f'(or {" ".join(a)})'
    def Ite(c,a,b):return f'(ite {c} {a} {b})'
    def Max(a,b):return Ite(le(a,b),b,a)
    n=decl('n');ass(le(5,n));t=[decl(f't{i}') for i in range(3)]
    for i,r in enumerate(f):
        if r==0:ass(Or(lt(t[i],0),lt(n,t[i])))
        for j in range(i):
            if r==f[j]:ass(lt(t[j],t[i]))
    def interval(tag,l,frac,width):
        k=frac//1;r=frac-k
        L=df(tag+'L',add(l,val(k))) if k else df(tag+'L',str(l))
        U=df(tag+'U',add(L,width))
        return r,L,U
    S=[interval('S0',0,F(0),mul(2,n))]
    D=[interval('D0',neg(n),F(0),mul(2,n))]
    SP=[];DP=[]
    for i in range(3):
        S.append(interval(f'Sx{i}',t[i],f[i],n))
        D.append(interval(f'Dx{i}',sub(t[i],n),f[i],n))
        D.append(interval(f'Dy{i}',neg(t[i]),-f[i],n))
    for i,j in combinations_with_replacement(range(3),2):
        SP.append(interval(f'Sp{i}{j}',add(t[i],t[j]),f[i]+f[j],0))
        if i<j:
            DP.append(interval(f'Dp{i}{j}',sub(t[i],t[j]),f[i]-f[j],0))
            DP.append(interval(f'Dq{i}{j}',sub(t[j],t[i]),f[j]-f[i],0))
    def card(tag,intervals,points):
        cs=[]
        for i,(r,l,u) in enumerate(intervals):
            prev=df(f'{tag}end{i}_0',sub(l,1))
            for j,(rj,lj,uj) in enumerate(intervals):
                if i==j or r!=rj:continue
                earlier=le(lj,l) if j<i else lt(lj,l)
                prev=df(f'{tag}end{i}_{j+1}',Ite(And(earlier,lt(prev,uj)),uj,prev))
            cs.append(df(f'{tag}count{i}',Max(0,sub(u,prev))))
        for i,(r,l,u) in enumerate(points):
            excluded=[And(le(lj,l),le(l,uj)) for rj,lj,uj in intervals if rj==r]
            excluded += [eq(l,lj) for rj,lj,uj in points[:i] if rj==r]
            cs.append(df(f'{tag}pcount{i}',Ite(Or(*excluded),0,1)))
        return df(f'{tag}card',add(*cs))
    sc=card('s',S,SP);dc=card('d',D,DP)
    ass(lt(dc,sc));out.append('(check-sat)')
    if proof:out.append('(get-proof)')
    return '\n'.join(out)+'\n'

def solve(s,solver,timeout):
    exe=shutil.which(solver)
    if exe:
        args=[exe,'-in'] if solver=='z3' else [exe,'--lang=smt2','--produce-proofs','--check-proofs']
        result=subprocess.run(args,input=s,text=True,capture_output=True,check=True,timeout=timeout/1000+5)
        if result.stderr.strip():
            raise RuntimeError(result.stderr)
        return result.stdout.strip()
    if solver!='z3':
        raise RuntimeError('cvc5 executable not found')
    z=C.CDLL('libz3.so.4')
    z.Z3_mk_config.restype=C.c_void_p
    z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
    z.Z3_del_config.argtypes=[C.c_void_p];z.Z3_del_context.argtypes=[C.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    try:return z.Z3_eval_smtlib2_string(ctx,s.encode()).decode().strip()
    finally:z.Z3_del_context(ctx)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--solver',choices=['z3','cvc5'],default='z3')
    parser.add_argument('--timeout-ms',type=int,default=60000)
    parser.add_argument('--emit',type=Path)
    args=parser.parse_args()
    reps=representatives()
    assert len(reps)==37 and len(set(reps))==37
    if args.emit:args.emit.mkdir(parents=True,exist_ok=True)
    for i,f in enumerate(reps):
        now=time.monotonic()
        s=make_smt(f,args.timeout_ms,solver=args.solver)
        if args.emit:(args.emit/f'case-{i:02}.smt2').write_text(s)
        ans=solve(s,args.solver,args.timeout_ms)
        print(i,','.join(map(str,f)),ans,round(time.monotonic()-now,3),flush=True)
        if ans!='unsat':raise RuntimeError(f'Case {i} did not return UNSAT: {ans}')
    print(f'PASS: all {len(reps)} unbounded QF_LIA counterexample formulae UNSAT ({args.solver})')

if __name__=='__main__':main()
