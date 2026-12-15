#!/usr/bin/env python3
"""Finite diagnostics for the analytic second-strip theorem (Agent 26).
Every tested low tiling and all literal tail candidates; exact Boolean cut.
The theorem is analytic, not inferred from this scan. Requires system libz3.
"""
from itertools import combinations
import ctypes as C
import ctypes.util
import sys
import time

def tilings(m):
    def walk(s,A,B):
        if s==m:
            sums=[a+b for a in A for b in B]
            if len(sums)==len(set(sums)) and len(B)>1:
                yield tuple(A),tuple(B)
            return
        k=sum(a+b==s for a in A for b in B)
        if k==1:
            yield from walk(s+1,A,B)
        elif k==0:
            yield from walk(s+1,A+[s],B)
            if s!=1:
                yield from walk(s+1,A,B+[s])
    yield from walk(1,[0],[0])

def solve(text):
    z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=C.c_void_p
    z.Z3_mk_context.argtypes=[C.c_void_p]
    z.Z3_mk_context.restype=C.c_void_p
    z.Z3_del_context.argtypes=[C.c_void_p]
    z.Z3_del_config.argtypes=[C.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]
    z.Z3_eval_smtlib2_string.restype=C.c_char_p
    cfg=z.Z3_mk_config()
    ctx=z.Z3_mk_context(cfg)
    z.Z3_del_config(cfg)
    try:
        return z.Z3_eval_smtlib2_string(ctx,text.encode()).decode().strip()
    finally:
        z.Z3_del_context(ctx)

def check(m,A,B,L,K,timeout):
    V=m+L
    d=B[1]
    rep={a+b for a in A for b in B}
    low=[(a,b) for a in A for b in B if a+b<m]
    assert len(low)==m
    fixed={0:False}
    for X,val in [(A,False),(B,True)]:
        for a,b in combinations(X,2):
            k=abs(a-b)
            assert k not in fixed or fixed[k]==val
            fixed[k]=val
    def clause(p,q):
        a,b=abs(p[0]-q[0]),abs(p[1]-q[1])
        if a==b and a>0:
            return None
        terms=[]
        if a:
            if a in fixed:
                if not fixed[a]: return None
            else: terms.append(f'(not s{a})')
        if b:
            if b in fixed:
                if fixed[b]: return None
            else: terms.append(f's{b}')
        return terms
    points=[]; constraints=[]
    for n in range(m+1,V+1):
        for i in range(n+1):
            p=(i,n-i)
            c=[clause(p,q) for q in low]
            if [] in c:
                continue
            if p[0]>=m and p[0] not in rep and p[1]>=d:
                assert p[0]+d not in rep,(m,A,B,L,p)
            if p[0] in rep and p[1] in rep:
                a,u=next((a,u) for a in A for u in B if a+u==p[0])
                v,b=next((v,b) for v in A for b in B if v+b==p[1])
                assert a+b>=m,(m,A,B,L,p)
            points.append(p)
            constraints.append([c1 for c1 in c if c1 is not None])
    if len(points)<K:
        return 'unsat'
    txt=[f'(set-option :timeout {timeout})']
    txt.extend(f'(declare-const s{k} Bool)' for k in range(1,V+1) if k not in fixed)
    txt.extend(f'(declare-const p{k} Bool)' for k in range(len(points)))
    def emit(*ls):
        txt.append('(assert (or '+' '.join(ls)+'))')
    for i,clauses in enumerate(constraints):
        for c in clauses:
            emit(f'(not p{i})',*c)
    for i,j in combinations(range(len(points)),2):
        c=clause(points[i],points[j])
        if c is not None:
            emit(f'(not p{i})',f'(not p{j})',*c)
    txt.append(f'(assert ((_ at-least {K}) '+' '.join(f'p{i}' for i in range(len(points)))+'))')
    txt.append('(check-sat)')
    return solve('\n'.join(txt))

def main(max_m=9,timeout=15000):
    tic=time.monotonic();tests=0;shapes={}
    for m in range(3,max_m+1):
        for A,B in tilings(m):
            d=B[1];r=m%d;Q=m-r
            partial=r>0 and Q in A
            for L in range(d,min(2*d,m)):
                result=check(m,A,B,L,L+2,timeout)
                if result!='unsat':
                    raise RuntimeError((m,A,B,L,result))
                tests+=1
                tag='boundary' if r==0 else 'partial-A' if partial else 'full-A'
                shapes[tag]=shapes.get(tag,0)+1
        print('m',m,'tests',tests,'elapsed',round(time.monotonic()-tic,2),flush=True)
    print('PASS',tests,'UNSAT',shapes)
    if max_m==9:
        assert tests==95 and shapes=={'full-A':52,'boundary':25,'partial-A':18}

if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 9,
         int(sys.argv[2]) if len(sys.argv)>2 else 15000)
