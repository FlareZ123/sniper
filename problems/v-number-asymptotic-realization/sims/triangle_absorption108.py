#!/usr/bin/env python3
"""Absorbed cubic-label search. Uses libz3 via ctypes.
Exact rational rank cuts (field=0) are valid over every field.
UNSAT only for the chosen n. See accompanying mathematical note.
"""
import ctypes as C
import ctypes.util
from itertools import combinations, permutations
import argparse, time
from fractions import Fraction
from functools import lru_cache

class Z3:
    def __init__(self, timeout_ms=0):
        L=self.L=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
        P=C.c_void_p; S=C.c_char_p; I=C.c_int
        def f(n,args,ret):
            x=getattr(L,n);x.argtypes=args;x.restype=ret;return x
        self.mk_config=f('Z3_mk_config',[],P);self.set_param=f('Z3_set_param_value',[P,S,S],None)
        self.mk_context=f('Z3_mk_context',[P],P);self.del_config=f('Z3_del_config',[P],None)
        self.mk_tactic=f('Z3_mk_tactic',[P,S],P);self.tactic_inc_ref=f('Z3_tactic_inc_ref',[P,P],None)
        self.mk_solver_from_tactic=f('Z3_mk_solver_from_tactic',[P,P],P);self.inc_ref=f('Z3_solver_inc_ref',[P,P],None)
        self.solver_from_string=f('Z3_solver_from_string',[P,P,S],None)
        self.solver_check=f('Z3_solver_check',[P,P],I);self.get_model=f('Z3_solver_get_model',[P,P],P)
        self.model_to_string=f('Z3_model_to_string',[P,P],S);self.reason_unknown=f('Z3_solver_get_reason_unknown',[P,P],S)
        cfg=self.mk_config();self.set_param(cfg,b'model',b'true')
        if timeout_ms:self.set_param(cfg,b'timeout',str(timeout_ms).encode())
        self.ctx=self.mk_context(cfg);self.del_config(cfg)
        self.tac=self.mk_tactic(self.ctx,b'sat');self.tactic_inc_ref(self.ctx,self.tac)
        self.sol=self.mk_solver_from_tactic(self.ctx,self.tac);self.inc_ref(self.ctx,self.sol)
    def add(self,text): self.solver_from_string(self.ctx,self.sol,text.encode())
    def check(self):
        r=self.solver_check(self.ctx,self.sol)
        if r==1:return r,self.model_to_string(self.ctx,self.get_model(self.ctx,self.sol)).decode()
        if r==0:return r,self.reason_unknown(self.ctx,self.sol).decode()
        return r,''

def mask(t):return sum(1<<i for i in t)
def bits(m):return [i for i in range(m.bit_length()) if m>>i&1]
def pop(m):return m.bit_count()
def vname(i,e):return f'x{i}_{e}'
def OR(xs):
    xs=list(xs);return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def AND(xs):
    xs=list(xs);return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def NOT(x):return '(not '+x+')'
def ASSERT(x):return '(assert '+x+')\n'

def encode(n):
    ts=[mask(t) for t in combinations(range(n),3)]
    ps=[mask(t) for t in combinations(range(n),2)]
    decl=''.join(f'(declare-const {vname(i,t)} Bool)\n' for i in range(3) for t in ts)
    out=[]
    # Rainbow core, justified by h=4 and absorption.
    for i,t in enumerate((mask([0,1,2]),mask([0,1,3]),mask([0,2,3]))):out.append(ASSERT(vname(i,t)))
    for t in ts:
        for i,j in combinations(range(3),2):out.append(ASSERT(NOT(AND([vname(i,t),vname(j,t)]))))
    # Every union of two cubic generators has size <=6.
    for size in (4,5,6):
        for S in combinations(range(n),size):
            E=[mask(t) for t in combinations(S,3)]
            hs=[f'h{i}_{mask(S)}' for i in range(3)]
            for i,h in enumerate(hs):
                out.append(f'(define-fun {h} () Bool {OR(vname(i,e) for e in E)})\n')
            for i,j in combinations(range(3),2):
                out.append(ASSERT(f'(=> {AND([hs[i],hs[j]])} {hs[3-i-j]})'))
    # Linear presentation requires a first step in each direction.
    for i in range(3):
        for E,F in combinations(ts,2):
            if pop(E&F)==2:continue
            U=E|F
            for a,b in [(E,F),(F,E)]:
                nbrs=[vname(i,g) for g in ts if g&U==g and pop(g&a)==2]
                out.append(ASSERT(OR([NOT(vname(i,a)),NOT(vname(i,b))]+nbrs)))
    # Pair colon must not be prime.
    for i in range(3):
        for P in ps:
            options=[]
            for E in ts:
                if E&P==P:continue
                options.append(AND([vname(i,E)]+[NOT(vname(i,P|(1<<a))) for a in bits(E&~P)]))
            out.append(ASSERT(OR(options)))
    for a in range(n):out.append(ASSERT(OR(vname(i,e) for i in range(3) for e in ts if e>>a&1)))
    # Core symmetry: fourth triple either uncolored or A.
    for i in [1,2]:out.append(ASSERT(NOT(vname(i,mask([1,2,3])))))
    # Sort outside vertices by the core signature.
    for v in range(4,n-1):
        a=[vname(i,mask([x,y,v])) for x,y in combinations(range(4),2) for i in range(3)]
        b=[vname(i,mask([x,y,v+1])) for x,y in combinations(range(4),2) for i in range(3)]
        pref=[]
        for x,y in zip(a,b):
            out.append(ASSERT(OR([NOT(AND(pref)),NOT(x),y])))
            pref.append(f'(= {x} {y})')
    return decl, ''.join(out),ts

def rank2(cols):
    piv={}
    for x in cols:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return len(piv)

def rankq(cols):
    piv={}
    for x in cols:
        x={k:Fraction(v) for k,v in x.items() if v}
        while x:
            i=max(x);a=x[i]
            if i not in piv:
                piv[i]={k:v/a for k,v in x.items()};break
            for k,v in piv[i].items():
                u=x.get(k,0)-a*v
                if u:x[k]=u
                else:x.pop(k,None)
    return len(piv)

def rankp(cols,p):
    piv={}
    for x in cols:
        x={k:v%p for k,v in x.items() if v%p}
        while x:
            i=max(x);a=x[i]
            if i not in piv:
                inv=pow(a,-1,p);piv[i]={k:v*inv%p for k,v in x.items()};break
            for k,v in piv[i].items():
                u=(x.get(k,0)-a*v)%p
                if u:x[k]=u
                else:x.pop(k,None)
    return len(piv)

def bad_homology(n,gens,p):
    for size in range(4,n+1):
        for ws in combinations(range(n),size):
            W=mask(ws);missing=[g for g in gens if g&W==g]
            if not missing:continue
            if size in (5,6) and len(missing)>1:
                todo=[missing[0]];seen={todo[0]}
                while todo:
                    e=todo.pop()
                    for g in missing:
                        if g not in seen and pop(g&e)==2:seen.add(g);todo.append(g)
                if len(seen)!=len(missing):return W,'linear-presentation',seen
            fs=[[] for _ in range(size+1)]
            for k in range(1,size+1):
                for t in combinations(ws,k):
                    e=mask(t)
                    if not any(e&g==g for g in missing):fs[k].append(e)
            ranks=[0]*(size+2)
            for k in range(3,size+1):
                if not fs[k]:continue
                inds={e:j for j,e in enumerate(fs[k-1])}
                if p==2:
                    cols=[sum(1<<inds[e^(1<<a)] for a in bits(e)) for e in fs[k]]
                    ranks[k]=rank2(cols)
                else:
                    cols=[{inds[e^(1<<a)]: (-1)**j for j,a in enumerate(bits(e))} for e in fs[k]]
                    ranks[k]=rankq(cols) if p==0 else rankp(cols,p)
            for k in range(3,size+1):
                b=len(fs[k])-ranks[k]-ranks[k+1]
                if b:return W,k-1,b
    return None

@lru_cache(maxsize=None)
def tight7_patterns(W):
    vs=bits(W)
    if len(vs)!=7:return set()
    return {frozenset(mask([a[j],a[(j+1)%7],a[(j+2)%7]]) for j in range(7)) for rest in permutations(vs[1:]) for a in [(vs[0],)+rest] if a[1]<a[-1]}

def is_tight7(W,gens):
    return frozenset(e for e in gens if e&W==e) in tight7_patterns(W)

def parse_model(s,ts):
    import re
    result=[set() for _ in range(3)]
    for i in range(3):
        for t in ts:
            nm=vname(i,t)
            if re.search(r'\b'+nm+r'\s*->\s*true\b',s) or re.search(r'\(define-fun\s+'+nm+r'\s*\(\)\s*Bool\s+true\b',s):result[i].add(t)
    if not all(result):raise RuntimeError('model parse failed: '+s[:1000])
    return result

def run(n,p,timeout,iters):
    z=Z3(timeout*1000);decl,formula,ts=encode(n)
    print(f'n={n}, field={p}, initial SMT bytes={len(decl+formula)}',flush=True)
    z.add(decl+formula);start=time.monotonic();bad=0;counts={}
    for iteration in range(1,iters+1):
        r,s=z.check()
        if r!=1:
            print('UNSAT' if r==-1 else 'UNKNOWN '+s, f'after {iteration-1} candidates, {bad} cuts, {time.monotonic()-start:.3f}s',counts,flush=True);return r
        labels=parse_model(s,ts)
        cuts=[]
        for i,gens in enumerate(labels):
            h=bad_homology(n,gens,p)
            if h:
                W,q,b=h;key='tight7' if q==3 and is_tight7(W,gens) else str(q);counts[key]=counts.get(key,0)+1
                if iteration==1: print('first defect',i,bits(W),q,b,'induced gens',[bits(e) for e in sorted(gens) if e&W==e],flush=True)
                if q=='linear-presentation':
                    e=min(b);f=min(g for g in gens if g&W==g and g not in b)
                    boundary=[g for g in ts if g&W==g and g not in b and any(pop(g&a)==2 for a in b)]
                    assert not any(g in gens for g in boundary)
                    lits=[NOT(vname(i,e)),NOT(vname(i,f))]+[vname(i,g) for g in boundary]
                else:
                    lits=[NOT(vname(i,e)) if e in gens else vname(i,e) for e in ts if e&W==e]
                cuts.append(ASSERT(OR(lits)))
        if not cuts:
            print('CANDIDATE FOUND', [[bits(e) for e in sorted(gens)] for gens in labels],flush=True);return 1
        z.add(''.join(cuts));bad+=len(cuts)
        if iteration%100==0:print(f'iteration={iteration}, cuts={bad}, elapsed={time.monotonic()-start:.3f}s',counts,flush=True)
    print(f'ITERATION LIMIT {iters}, {bad} cuts, {time.monotonic()-start:.3f}s',counts,flush=True);return 0

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--field',type=int,default=0);p.add_argument('--timeout',type=int,default=180);p.add_argument('--iters',type=int,default=1000);a=p.parse_args();run(a.n,a.field,a.timeout,a.iters)
