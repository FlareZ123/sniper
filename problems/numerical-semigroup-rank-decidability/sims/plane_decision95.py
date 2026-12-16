#!/usr/bin/env python3
"""Finite mixed-linear decision model for 3-quotient / 3-normal rank.
Python stdlib for SMT-LIB generation and rational witness verification.
Optional --solve uses libz3 C API; unknown/timeout is not a NO certificate.
See ../im-results/plane-decision-agent95.md.
"""
from fractions import Fraction as Q
from math import gcd
from functools import reduce
from itertools import product
import argparse,ctypes,ctypes.util,re

def gaps_and_generators(aa):
    a=sorted(set(aa)); assert a and min(a)>0 and reduce(gcd,a)==1
    m=a[0]; reachable=[True]; gap=[]; run=0
    n=1
    while run<m:
        hit=any(n>=s and reachable[n-s] for s in a)
        reachable.append(hit)
        if hit: run+=1
        else: gap.append(n);run=0
        n+=1
    gens=[]
    for s in a:
        if not any(t<s and (s-t>=len(reachable) or reachable[s-t]) for t in a):gens.append(s)
    return gens,gap

def OR(xs):
    xs=list(xs);return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def AND(xs):
    xs=list(xs);return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def lit(x):
    x=Q(x);n=str(abs(x.numerator));n=n if x.denominator==1 else f'(/ {n} {x.denominator})'
    return n if x>=0 else f'(- {n})'

def model(aa,h,lo,up,left,right):
    a,g=gaps_and_generators(aa)
    assert lo+up+left+right==h and lo>=1 and up>=1
    L=[f'l{j}' for j in range(lo)]; U=[f'u{j}' for j in range(up)]
    V=(['vL'] if left else [])+(['vR'] if right else [])
    realnames=[p+x for p in L+U for x in ('m','c')]+V
    ints=[];clauses=[]
    def val(p,q):return f'(+ (* {lit(q)} {p}m) {p}c)'
    def vert(q):return ([f'(>= {lit(q)} vL)'] if left else [])+([f'(<= {lit(q)} vR)'] if right else [])
    def empty(q):return OR([f'(not {v})' for v in vert(q)]+[f'(> {val(l,q)} {val(u,q)})' for l in L for u in U])
    def inside(q,y):return AND(vert(q)+[f'(<= {val(l,q)} {y})' for l in L]+[f'(<= {y} {val(u,q)})' for u in U])
    clauses.extend([empty(Q(0)),empty(Q(4))])
    for t in a:
        n=f'gy{t}';ints.append(n);y=f'(/ (to_real {n}) {t})'
        clauses.append(OR(inside(Q(x,t),y) for x in range(1,4*t)))
    for t in g:
        for x in range(1,4*t):
            q=Q(x,t);n=f'fy{t}_{x}';ints.append(n)
            below=OR(f'(> {val(l,q)} (/ (to_real {n}) {t}))' for l in L)
            above=OR(f'(< {val(u,q)} (/ (+ (to_real {n}) 1) {t}))' for u in U)
            clauses.append(OR([empty(q),AND([below,above])]))
    out=['(set-logic QF_LIRA)']+[f'(declare-const {v} Real)' for v in realnames]+[f'(declare-const {v} Int)' for v in ints]+[f'(assert {c})' for c in clauses]
    return '\n'.join(out)+'\n',realnames,(L,U,left,right)

def cases(h):
    for left,right in product((0,1),repeat=2):
        for lo in range(1,h-left-right):
            up=h-left-right-lo
            if up>=1:yield lo,up,left,right

def lib_solve(s,names,timeout=0):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    for name,args,restype in [('Z3_mk_config',[],ctypes.c_void_p),('Z3_mk_context',[ctypes.c_void_p],ctypes.c_void_p),('Z3_del_config',[ctypes.c_void_p],None),('Z3_del_context',[ctypes.c_void_p],None),('Z3_eval_smtlib2_string',[ctypes.c_void_p,ctypes.c_char_p],ctypes.c_char_p)]:
        f=getattr(z,name);f.argtypes=args;f.restype=restype
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    try:
        prefix=f'(set-option :timeout {timeout})\n' if timeout else ''
        ans=z.Z3_eval_smtlib2_string(ctx,(prefix+s+'(check-sat)\n').encode()).decode().strip()
        if ans=='sat':
            raw=z.Z3_eval_smtlib2_string(ctx,('(get-value ('+' '.join(names)+'))\n').encode()).decode()
            return ans,parse_model(raw)
        return ans,None
    finally:z.Z3_del_context(ctx)

def parse_model(raw):
    tok=re.findall(r'\(|\)|[^\s()]+',raw);idx=0
    def parse():
        nonlocal idx
        t=tok[idx];idx+=1
        if t!='(':return t
        out=[]
        while tok[idx]!=')':out.append(parse())
        idx+=1;return out
    def number(x):
        if isinstance(x,str):return Q(x)
        if x[0]=='-':return -number(x[1])
        if x[0]=='/':return number(x[1])/number(x[2])
        raise ValueError(x)
    return {k:number(v) for k,v in parse()}

def verify(aa,shape,data):
    L,U,left,right=shape
    def bounds(q):
        if left and q<data['vL'] or right and q>data['vR']:return None
        l=max(data[p+'m']*q+data[p+'c'] for p in L)
        u=min(data[p+'m']*q+data[p+'c'] for p in U)
        return (l,u) if l<=u else None
    assert bounds(Q(0)) is None and bounds(Q(4)) is None
    a,g=gaps_and_generators(aa)
    def hits(t):
        for x in range(1,4*t):
            b=bounds(Q(x,t))
            if b:
                l,u=b;n=-((-t*l).__floor__())
                if n<=t*u:return (x,n)
        return None
    assert all(hits(t) for t in a)
    assert all(hits(t) is None for t in g)
    return {t:hits(t) for t in a}

def main():
    p=argparse.ArgumentParser();p.add_argument('generators',type=int,nargs='+');p.add_argument('--normalescent',action='store_true');p.add_argument('--solve',action='store_true');p.add_argument('--timeout',type=int,default=0,help='milliseconds per case, 0=no limit');p.add_argument('--case',type=int,default=0,help='for SMT export only, 0-based')
    ar=p.parse_args()
    d=reduce(gcd,ar.generators)
    a,g=gaps_and_generators([x//d for x in ar.generators])
    if not g:print('YES: normalized semigroup N');return
    h=len(a)+4 if ar.normalescent else 3
    cc=list(cases(h))
    if not ar.solve:
        s,_,_=model(a,h,*cc[ar.case]);print(s+'(check-sat)');return
    results=[]
    for c in cc:
        s,names,shape=model(a,h,*c);ans,values=lib_solve(s,names,ar.timeout)
        results.append(ans);print('orientation',c,ans,flush=True)
        if ans=='sat':
            print('YES; exact Fraction witness',values,verify(a,shape,values));return
    print('NO' if all(x=='unsat' for x in results) else 'UNKNOWN (not a NO certificate)')

if __name__=='__main__':main()
