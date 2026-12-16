#!/usr/bin/env python3
"""Necessary finite SAT relaxation for (2,3,3) absorbed squarefree labels.
UNSAT is a valid bounded exclusion; SAT is not a construction.
Uses the same libz3 wrapper and Boolean helpers as triangle_absorption108.py.
"""
from triangle_absorption108 import *

def encode_mixed(n):
    ts=[mask(t) for t in combinations(range(n),3)]
    ps=[mask(t) for t in combinations(range(n),2)]
    labels=[ps+ts,ts,ts]
    decl=''.join(f'(declare-const {vname(i,t)} Bool)\n' for i in range(3) for t in labels[i])
    out=[ASSERT(vname(0,3))]
    # Minimal generator sets and pair intersection >= 4.
    for t in ts:
        for P in ps:
            if P&t==P:
                for i in range(3):out.append(ASSERT(NOT(AND([vname(0,P),vname(i,t)]))))
        for i,j in combinations(range(3),2):out.append(ASSERT(NOT(AND([vname(i,t),vname(j,t)]))))
    # Absorption for every union of two minimal generators.
    for size in (3,4,5,6):
        for S in combinations(range(n),size):
            U=mask(S);hs=[f'h{i}_{U}' for i in range(3)]
            for i,h in enumerate(hs):
                out.append(f'(define-fun {h} () Bool {OR(vname(i,e) for e in labels[i] if e&U==e)})\n')
            for i,j in combinations(range(3),2):
                out.append(ASSERT(f'(=> {AND([hs[i],hs[j]])} {hs[3-i-j]})'))
    # Exact x/y swap derived from absorption and degree constraints.
    for P in ps:
        if P&3:continue
        out.append(ASSERT(f'(= {vname(1,P|1)} {vname(2,P|2)})'))
        out.append(ASSERT(f'(= {vname(1,P|2)} {vname(2,P|1)})'))
    for t in ts:
        if t&3:continue
        divs=[p for p in ps if p&t==p]
        for i in (1,2):
            out.append(ASSERT(OR([NOT(vname(i,t))]+[vname(1,p|x) for p in divs for x in (1,2)])))
    # reg<=3 implies degree <=4 first syzygies for every label.
    for i in range(3):
        for E,F in combinations(labels[i],2):
            U=E|F
            if pop(U)<=4:continue
            for a,b in [(E,F),(F,E)]:
                nbrs=[vname(i,g) for g in labels[i] if g&U==g and g!=a and pop(g|a)<=4]
                out.append(ASSERT(OR([NOT(vname(i,a)),NOT(vname(i,b))]+nbrs)))
    # Non-prime colons for all squarefree standard supports of degree <=2.
    for i in range(3):
        for P in [0]+[1<<a for a in range(n)]+ps:
            pv=[vname(i,e) for e in labels[i] if e&P==e]
            ns={a:f'n{i}_{P}_{a}' for a in range(n) if not P>>a&1}
            for a,h in ns.items():
                U=P|(1<<a)
                out.append(f'(define-fun {h} () Bool {OR(vname(i,e) for e in labels[i] if e&U==e)})\n')
            options=[]
            for E in labels[i]:
                if E&P==E:continue
                options.append(AND([vname(i,E)]+[NOT(ns[a]) for a in bits(E&~P)]))
            out.append(ASSERT(OR(pv+options)))
    # All union-support vertices active, including A's quadratic generators.
    for a in range(n):
        out.append(ASSERT(OR(vname(i,e) for i in range(3) for e in labels[i] if e>>a&1)))
    # Sort other vertices by their incidences with x,y.
    for v in range(2,n-1):
        def sig(v):return [vname(0,1|(1<<v)),vname(0,2|(1<<v))]+[vname(i,3|(1<<v)) for i in range(3)]
        pref=[]
        for x,y in zip(sig(v),sig(v+1)):
            out.append(ASSERT(OR([NOT(AND(pref)),NOT(x),y])));pref.append(f'(= {x} {y})')
    return decl,''.join(out),labels

def run(n,timeout):
    z=Z3(timeout*1000);decl,formula,labels=encode_mixed(n)
    print(f'n={n}, initial SMT bytes={len(decl+formula)}',flush=True)
    z.add(decl+formula);start=time.monotonic();r,s=z.check()
    print('UNSAT' if r==-1 else 'SAT' if r==1 else 'UNKNOWN '+s, f'{time.monotonic()-start:.3f}s',flush=True)
    if r==1: print(s)
    return r

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--timeout',type=int,default=180);a=p.parse_args();run(a.n,a.timeout)
