#!/usr/bin/env python3
"""Exact all-integer exclusion of four landmarks in 3L<=2B, B<=2g+1.
Requires Python 3 and libz3; no finite bound on L or B is imposed.
Run: python3 four-mark-certificate.py --jobs 4
"""
import argparse
import ctypes as C
import importlib.util
import itertools
import multiprocessing
import re
import time
from pathlib import Path

spec=importlib.util.spec_from_file_location('near_diagonal',Path(__file__).with_name('near-diagonal-certificate.py'))
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
z=base.z;AND=base.AND;OR=base.OR;eq=base.eq;le=base.le;lt=base.lt;ge=base.ge;sub=base.sub;add=base.add;decl=base.decl
M=4;VS=base.params(M)

class Solver:
    def __init__(self):
        cfg=z.Z3_mk_config();self.ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    def run(self,s):return z.Z3_eval_smtlib2_string(self.ctx,s.encode()).decode().strip()
    def close(self):
        if self.ctx:z.Z3_del_context(self.ctx);self.ctx=None
    def __del__(self):self.close()

def parse(s):
    st=[[]]
    for t in re.findall(r'\(|\)|[^\s()]+',s):
        if t=='(':st.append([])
        elif t==')':a=st.pop();st[-1].append(a)
        else:st[-1].append(t)
    assert len(st)==1
    return st[0]
def unparse(e):return '('+' '.join(map(unparse,e))+')' if isinstance(e,list) else str(e)
def num(e):return -int(e[1]) if isinstance(e,list) and e[0]=='-' else int(e)
def expand(e,env=None):
    if env is None:env={}
    if not isinstance(e,list):return env.get(e,e)
    if e[0]=='let':
        vals={k:expand(v,env) for k,v in e[1]};return expand(e[2],{**env,**vals})
    return [expand(x,env) for x in e]
def eval_ast(e,model):
    if not isinstance(e,list):
        if e=='true':return True
        if e=='false':return False
        if e in model:return model[e]
        return int(e)
    op,*args=e;a=[eval_ast(t,model) for t in args]
    if op=='+':return sum(a)
    if op=='-':return -a[0] if len(a)==1 else a[0]-a[1]
    if op=='*':return a[0]*a[1]
    if op=='div':return a[0]//a[1]
    if op=='mod':return a[0]%a[1]
    if op=='>=':return a[0]>=a[1]
    if op=='<=':return a[0]<=a[1]
    if op=='=':return a[0]==a[1]
    if op=='<':return a[0]<a[1]
    if op=='>':return a[0]>a[1]
    if op=='and':return all(a)
    if op=='or':return any(a)
    if op=='not':return not a[0]
    raise ValueError(e)

def simple_domain():
    cs=[ge('L',4),ge('B','L'),le('B','(+ (* 2 L) 1)'),ge('(* 2 B)','(* 3 L)')]
    for i in range(M):
        cs.extend([ge(f'a{i}',0),le(f'a{i}','B'),ge(f'b{i}',0),le(f'b{i}','L')])
        if i:cs.extend([le(f'a{i-1}',f'a{i}'),le(sub(f'a{i}',f'a{i-1}'),'L')])
    return AND(cs)

def compact_projection(br):
    """Regenerate a small sufficient collision condition from an exact projection.
    No stored simplification or search-time solver output is trusted. The final
    UNSAT test certifies compact -> raw under simple_domain. Since every chosen
    condition is a conjunct of raw, equivalence holds there as well.
    """
    raw=base.projection(M,br)
    if raw in ('true','false'):return raw
    S=Solver();S.run(decl(VS));S.run('(assert '+simple_domain()+')')
    try:
        simplified=S.run('(simplify '+raw+' :arith-lhs true :som true)')
        if simplified in ('true','false'):
            S.run('(assert '+simplified+')');S.run('(assert (not '+raw+'))')
            assert S.run('(check-sat)')=='unsat'
            return simplified
        ast=expand(parse(simplified)[0]);forms=ast[1:] if ast[0]=='and' else [ast]
        strings=[unparse(e) for e in forms]
        S.run('(assert (not '+raw+'))');chosen=[];remaining=set(range(len(forms)))
        while True:
            status=S.run('(check-sat)')
            if status=='unsat':return AND([strings[i] for i in chosen])
            if status!='sat':raise RuntimeError('projection simplification: '+status)
            result=parse(S.run('(get-value ('+' '.join(VS)+'))'))[0]
            model={v:num(x) for v,x in result}
            bad=[i for i in remaining if not eval_ast(forms[i],model)]
            if not bad:raise RuntimeError('projection simplification model mismatch')
            k=min(bad,key=lambda i:(len(strings[i]),strings[i]));chosen.append(k);remaining.remove(k)
            S.run('(assert '+strings[k]+')')
    finally:S.close()

def mul(k,a):return f'(* {k} {a})'

def geometry():
    cs=[]
    # Equal-horizontal-distance midpoint with no third active mark.
    for i,j in itertools.combinations(range(M),2):
        x2=add(f'a{i}',f'a{j}');c=[eq(f'(mod {x2} 2)',0)]
        for k in range(M):
            if k not in (i,j):
                d=sub(mul(2,f'a{k}'),x2);c.append(OR([ge(d,mul(2,'L')),le(d,mul(-2,'L'))]))
        cs.append('(not '+AND(c)+')')
    # Horizontal reflection chooses the lexicographically smaller column vector.
    cases=[]
    for i in range(M):
        terms=[eq(f'a{k}',sub('B',f'a{M-1-k}')) for k in range(i)]+[lt(f'a{i}',sub('B',f'a{M-1-i}'))]
        cases.append(AND(terms))
    cases.append(AND([eq(f'a{k}',sub('B',f'a{M-1-k}')) for k in range(M)]))
    cs.append(OR(cases));return cs

def landmark_distinct():
    vs=[];cs=[]
    for i,j in itertools.combinations(range(M),2):
        name=f'd{i}{j}';vs.append(name)
        es=[sub(f'a{i}',f'a{j}'),sub(f'a{j}',f'a{i}'),sub(f'b{i}',f'b{j}'),sub(f'b{j}',f'b{i}')]
        cs.extend([ge(name,e) for e in es]+[OR([eq(name,e) for e in es])])
    def d(i,j):return f'd{min(i,j)}{max(i,j)}'
    for i,j in itertools.combinations(range(M),2):
        rest=[k for k in range(M) if k not in (i,j)]
        cs.append('(not '+OR([AND([eq(d(i,k),d(j,l)) for k,l in zip(rest,ps)]) for ps in itertools.permutations(rest)])+')')
    return vs,cs

def pairings(ids):
    if not ids:yield [];return
    a,*xs=ids
    for rest in pairings(xs):yield rest
    for b in xs:
        for rest in pairings([x for x in xs if x!=b]):yield [(a,b)]+rest

def swap_adj(vert):
    # Compare (x,y) and (x,y+1), interchanging axes if vert is false.
    a=[('a' if vert else 'b')+str(i) for i in range(M)]
    b=[('b' if vert else 'a')+str(i) for i in range(M)]
    H,W=('L','B') if vert else ('B','L')
    for prs in pairings(list(range(M))):
        if not prs:continue
        rem=[i for i in range(M) if all(i not in p for p in prs)]
        for dirs in itertools.product([0,1],repeat=len(prs)):
            pairs=[p if not d else p[::-1] for p,d in zip(prs,dirs)]
            i,j=pairs[0];Y=sub(add(b[i],b[j]),1)
            cs=[eq(f'(mod {Y} 2)',0),ge(Y,0),le(Y,sub(mul(2,H),2))]
            lo=['0'];hi=[mul(2,W)]
            for i,j in pairs:
                cs.extend([eq(sub(add(b[i],b[j]),1),Y),ge(b[j],add(b[i],1))]);R=sub(sub(b[j],b[i]),1)
                for k in [i,j]:lo.append(sub(mul(2,a[k]),R));hi.append(add(mul(2,a[k]),R))
            for sides in itertools.product([0,1],repeat=len(rem)):
                l=lo.copy();u=hi.copy()
                for k,side in zip(rem,sides):
                    M1=add(sub(Y,mul(2,b[k])),2);M2=sub(mul(2,b[k]),Y)
                    if side:l.extend([add(mul(2,a[k]),M1),add(mul(2,a[k]),M2)])
                    else:u.extend([sub(mul(2,a[k]),M1),sub(mul(2,a[k]),M2)])
                yield AND(cs+[le(x,y) for x in l for y in u])

def zero_adj(vert):
    # No mark changes distance between two consecutive vertices.
    # Correct threshold: |x-a| >= max(y+1-b,b-y), for integer y,b.
    a=[('a' if vert else 'b')+str(i) for i in range(M)]
    b=[('b' if vert else 'a')+str(i) for i in range(M)]
    H,W=('L','B') if vert else ('B','L')
    for sides in itertools.product([0,1],repeat=M):
        lo=[(0,'0')];hi=[(0,W)]
        for i,s in enumerate(sides):
            if s:lo.extend([(1,add(sub(a[i],b[i]),1)),(-1,add(a[i],b[i]))])
            else:hi.extend([(-1,sub(add(a[i],b[i]),1)),(1,sub(a[i],b[i]))])
        yl=['0'];yu=[sub(H,1)];cs=[]
        for c,v in lo:
            for d,w in hi:
                coef=c-d;rhs=sub(w,v)
                if coef==0:cs.append(le(v,w))
                elif coef>0:yu.append(rhs if coef==1 else f'(div {rhs} {coef})')
                else:yl.append(f'(- {rhs})' if coef==-1 else f'(- (div {rhs} {-coef}))')
        yield AND(cs+[le(x,y) for x in yl for y in yu])

def adjacent():
    return ['(not '+q+')' for vert in [False,True] for q in itertools.chain(zero_adj(vert),swap_adj(vert))]

COVER4=[
    [[0, 0, 0, 1], [0, 0, 0, 1], [0, 1, 2, 3], 1],
    [[0, 0, 0, 3], [0, 0, 2, 0], [0, 1, 3, 2], 1],
    [[0, 0, 0, 3], [0, 0, 2, 1], [0, 1, 3, 2], 1],
    [[0, 0, 0, 3], [0, 2, 0, 0], [0, 2, 3, 1], 1],
    [[0, 0, 1, 1], [0, 0, 1, 1], [0, 1, 2, 3], 1],
    [[0, 0, 2, 1], [0, 0, 2, 1], [3, 2, 1, 0], 0],
    [[0, 0, 2, 3], [0, 0, 2, 3], [0, 1, 3, 2], 1],
    [[0, 0, 3, 1], [0, 0, 3, 1], [1, 3, 0, 2], 0],
    [[0, 0, 3, 1], [0, 0, 3, 1], [2, 3, 0, 1], 0],
    [[0, 0, 3, 1], [0, 0, 3, 1], [3, 2, 1, 0], 0],
    [[0, 0, 3, 1], [2, 0, 3, 1], [1, 2, 0, 3], 1],
    [[0, 0, 3, 1], [2, 2, 3, 1], [1, 2, 0, 3], 1],
    [[0, 0, 3, 2], [0, 0, 3, 2], [0, 1, 3, 2], 1],
    [[0, 1, 1, 1], [0, 1, 1, 1], [0, 1, 2, 3], 1],
    [[0, 1, 1, 1], [0, 1, 3, 1], [1, 0, 3, 2], 0],
    [[0, 1, 1, 1], [0, 2, 3, 1], [1, 2, 3, 0], 0],
    [[0, 1, 1, 1], [0, 2, 3, 2], [2, 1, 3, 0], 0],
    [[0, 1, 1, 1], [0, 2, 3, 2], [2, 3, 1, 0], 0],
    [[0, 1, 2, 1], [0, 3, 2, 1], [3, 1, 0, 2], 0],
    [[0, 1, 3, 1], [0, 2, 3, 1], [3, 1, 0, 2], 0],
    [[0, 1, 3, 1], [0, 2, 3, 1], [3, 1, 2, 0], 0],
    [[0, 1, 3, 1], [0, 2, 3, 2], [3, 1, 2, 0], 0],
    [[0, 1, 3, 1], [2, 1, 1, 1], [2, 1, 3, 0], 1],
    [[0, 1, 3, 1], [2, 2, 3, 2], [0, 2, 3, 1], 1],
    [[0, 1, 3, 3], [0, 1, 3, 3], [1, 0, 2, 3], 0],
    [[0, 2, 1, 1], [0, 0, 1, 3], [2, 1, 0, 3], 0],
    [[0, 2, 1, 1], [0, 2, 1, 1], [2, 3, 0, 1], 0],
    [[0, 2, 1, 1], [0, 2, 1, 1], [3, 2, 1, 0], 0],
    [[0, 2, 1, 1], [0, 2, 1, 3], [2, 1, 0, 3], 0],
    [[0, 2, 1, 1], [0, 2, 2, 1], [3, 1, 2, 0], 0],
    [[0, 2, 1, 1], [0, 2, 3, 1], [1, 2, 3, 0], 0],
    [[0, 2, 1, 3], [0, 2, 1, 3], [2, 1, 0, 3], 0],
    [[0, 2, 2, 1], [0, 2, 2, 1], [3, 1, 2, 0], 0],
    [[0, 2, 2, 1], [0, 3, 0, 3], [1, 2, 0, 3], 0],
    [[0, 2, 3, 1], [0, 2, 3, 1], [0, 2, 1, 3], 1],
    [[0, 3, 1, 1], [0, 0, 2, 1], [3, 1, 2, 0], 0],
    [[0, 3, 1, 1], [0, 3, 1, 1], [2, 0, 3, 1], 0],
    [[0, 3, 1, 1], [0, 3, 1, 1], [2, 3, 0, 1], 0],
    [[0, 3, 1, 1], [0, 3, 1, 1], [3, 2, 1, 0], 0],
    [[0, 3, 1, 1], [0, 3, 1, 3], [2, 1, 0, 3], 0],
    [[0, 3, 1, 1], [0, 3, 1, 3], [2, 3, 0, 1], 0],
    [[0, 3, 1, 1], [0, 3, 2, 1], [1, 2, 3, 0], 0],
    [[0, 3, 1, 1], [0, 3, 2, 1], [2, 3, 1, 0], 0],
    [[0, 3, 1, 1], [0, 3, 2, 2], [0, 3, 1, 2], 1],
    [[0, 3, 1, 1], [2, 1, 1, 1], [1, 0, 2, 3], 1],
    [[0, 3, 1, 3], [0, 0, 2, 1], [2, 0, 1, 3], 1],
    [[0, 3, 1, 3], [0, 3, 1, 3], [2, 1, 0, 3], 0],
    [[0, 3, 1, 3], [0, 3, 1, 3], [2, 3, 0, 1], 0],
    [[0, 3, 2, 1], [0, 3, 2, 1], [0, 2, 1, 3], 1],
    [[0, 3, 3, 1], [0, 0, 3, 1], [3, 2, 0, 1], 0],
    [[0, 3, 3, 1], [0, 0, 3, 1], [3, 2, 1, 0], 0],
    [[0, 3, 3, 1], [0, 3, 3, 1], [3, 1, 2, 0], 0],
    [[0, 3, 3, 1], [2, 2, 0, 2], [1, 2, 3, 0], 0],
    [[2, 0, 2, 1], [0, 0, 2, 1], [0, 3, 2, 1], 0],
    [[2, 0, 2, 1], [0, 0, 2, 1], [2, 3, 0, 1], 0],
    [[2, 0, 2, 1], [2, 0, 2, 1], [0, 3, 2, 1], 0],
    [[2, 0, 3, 1], [2, 0, 3, 1], [1, 2, 0, 3], 1],
    [[2, 1, 1, 1], [0, 0, 2, 2], [1, 2, 3, 0], 0],
    [[2, 1, 2, 1], [0, 3, 2, 1], [3, 1, 0, 2], 0],
    [[2, 1, 2, 2], [2, 0, 2, 2], [0, 1, 2, 3], 0],
    [[2, 1, 3, 1], [0, 2, 3, 2], [2, 3, 1, 0], 0],
    [[2, 1, 3, 1], [2, 1, 1, 1], [2, 1, 0, 3], 1],
    [[2, 2, 1, 1], [0, 0, 0, 2], [1, 2, 3, 0], 0],
    [[2, 2, 2, 1], [0, 0, 2, 1], [1, 3, 2, 0], 0],
    [[2, 2, 2, 1], [0, 2, 0, 3], [0, 1, 3, 2], 0],
    [[2, 2, 2, 1], [0, 2, 2, 1], [3, 1, 2, 0], 0],
    [[2, 2, 2, 1], [0, 3, 3, 3], [0, 2, 1, 3], 0],
    [[2, 2, 3, 1], [0, 2, 3, 2], [2, 1, 3, 0], 0],
    [[2, 2, 3, 2], [0, 2, 3, 2], [0, 1, 2, 3], 0],
    [[2, 3, 1, 1], [2, 3, 1, 1], [1, 0, 2, 3], 1],
    [[2, 3, 3, 1], [2, 0, 3, 1], [2, 1, 0, 3], 1],
    [[3, 1, 1, 1], [0, 2, 1, 1], [1, 0, 2, 3], 1],
    [[3, 3, 1, 3], [0, 0, 2, 1], [0, 2, 1, 3], 1],
]

def build_base(projections):
    dv,dc=landmark_distinct();adj=adjacent();assert len(adj)==152
    cs=[base.domain(M)]+geometry()+dc+adj+['(not '+p+')' for p in projections]
    return decl(VS+dv)+'\n'+'\n'.join('(assert '+c+')' for c in cs)

def check_case(job):
    parity,order,query=job
    cs=[eq('(mod L 2)',parity)]+[le(f'b{i}',f'b{j}') for i,j in zip(order,order[1:])]
    if parity==0:cs.append(le('B','(- (* 2 L) 1)'))
    full=query+'\n'+'\n'.join('(assert '+c+')' for c in cs)
    t=time.time();base.unsat(full)
    return parity,order,round(time.time()-t,3)

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--jobs',type=int,default=1);ap.add_argument('--raw',action='store_true');ap.add_argument('--emit',type=Path);args=ap.parse_args()
    t=time.time();projections=[]
    for br in COVER4:projections.append(base.projection(M,br) if args.raw else compact_projection(br))
    print('Exact projected collision branches:',len(projections),'seconds',round(time.time()-t,2),flush=True)
    query=build_base(projections)
    jobs=[(p,o,query) for p in (0,1) for o in itertools.permutations(range(4))]
    if args.emit:
        args.emit.mkdir(parents=True,exist_ok=True)
        for p,o,q in jobs:
            cs=[eq('(mod L 2)',p)]+[le(f'b{i}',f'b{j}') for i,j in zip(o,o[1:])]
            if p==0:cs.append(le('B','(- (* 2 L) 1)'))
            (args.emit/(f'case-{p}-'+''.join(map(str,o))+'.smt2')).write_text(q+'\n'+'\n'.join('(assert '+c+')' for c in cs)+'\n(check-sat)\n')
    with multiprocessing.Pool(args.jobs) as pool:
        for p,o,sec in pool.imap_unordered(check_case,jobs):print('UNSAT',p,''.join(map(str,o)),sec,'s',flush=True)
    print('All 48 integer chambers UNSAT; four landmarks impossible in the stated band.',flush=True)
if __name__=='__main__':main()
