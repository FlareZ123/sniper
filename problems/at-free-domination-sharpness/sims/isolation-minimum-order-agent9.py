#!/usr/bin/env python3
"""Exact finite exclusions for radius-two AT-free isolation equality.
Run: python3 isolation-minimum-order-agent9.py
Requires shared libz3 (tested Debian libz3.so.4); no Python packages.
Use --dump DIR to retain final SMT-LIB instances (UNSAT certificates' inputs).
"""
import ctypes as C
import ctypes.util
from itertools import combinations
import argparse, pathlib, re, gzip

def or_(xs):
    xs=list(xs)
    return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def and_(xs):
    xs=list(xs)
    return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def not_(x): return '(not '+x+')'
def edge(a,b): return 'false' if a==b else 'e%d_%d'%tuple(sorted((a,b)))
def ass(x): return '(assert '+x+')'

class Solver:
    def __init__(self):
        self.lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
        def f(name,result,*args):
            fn=getattr(self.lib,name);fn.restype=result;fn.argtypes=args;return fn
        P=C.c_void_p
        cfg=f('Z3_mk_config',P)()
        self.ctx=f('Z3_mk_context',P,P)(cfg)
        f('Z3_del_config',None,P)(cfg)
        self.evaluate=f('Z3_eval_smtlib2_string',C.c_char_p,P,C.c_char_p)
        self.delete=f('Z3_del_context',None,P)
    def eval(self,s): return self.evaluate(self.ctx,s.encode()).decode()
    def close(self): self.delete(self.ctx)

def initial(n, produce_proofs=False):
    V=range(n); P=range(5)
    ss=['(set-option :timeout 30000)'] + (['(set-option :produce-proofs true)'] if produce_proofs else []) +['(declare-const '+edge(a,b)+' Bool)' for a,b in combinations(V,2)]
    ss += [ass(edge(a,b) if b-a==1 else not_(edge(a,b))) for a,b in combinations(P,2)]
    for i in P:
        a=5+2*i;b=a+1
        ss.append(ass(edge(a,b)))
        for j in P:
            for x in (a,b):
                ss.append(ass(edge(x,j) if i==j else not_(edge(x,j))))
    for x in range(15,n):
        ss.append(ass(or_(edge(x,i) for i in P)))
        for i,j in combinations(P,2):
            if j-i>2: ss.append(ass(not_(and_((edge(x,i),edge(x,j))))))
    # Forbid paths of length <4 between endpoints (length 1 already forbidden).
    for x in V:
        ss.append(ass(not_(and_((edge(0,x),edge(x,4))))))
    for x,y in combinations(V,2):
        ss.append(ass(not_(and_((edge(0,x),edge(x,y),edge(y,4))))))
        ss.append(ass(not_(and_((edge(0,y),edge(x,y),edge(y,4))))))
    # Vertex 2 is a radius-two center.
    for v in V:
        if v==2: continue
        ss.append(ass(or_([edge(v,2)]+[and_((edge(v,x),edge(x,2))) for x in V if x not in (v,2)])))
    return ss

def isolation_constraint(V,S):
    T=[x for x in V if x not in S]
    lets=' '.join('(u%d %s)'%(v,and_(not_(edge(v,s)) for s in S)) for v in T)
    return ass('(let ('+lets+') '+or_(and_(('u%d'%a,'u%d'%b,edge(a,b))) for a,b in combinations(T,2))+')')

def covers(adj,S):
    N=0
    for v in S: N|=adj[v]|(1<<v)
    left=((1<<len(adj))-1)&~N
    return all(not(adj[i]&left) for i in range(len(adj)) if left>>i&1)

def path(adj,a,b,avoid):
    allowed=((1<<len(adj))-1)&~(adj[avoid]|(1<<avoid))
    assert allowed>>a&1 and allowed>>b&1
    prev={a:None};Q=[a]
    for v in Q:
        if v==b:
            p=[];x=v
            while x is not None: p.append(x);x=prev[x]
            return p[::-1]
        m=adj[v]&allowed
        while m:
            x=m&-m;m^=x;w=x.bit_length()-1
            if w not in prev: prev[w]=v;Q.append(w)
    return None

def at_constraints(adj,limit=100):
    out=[]
    for a,b,c in combinations(range(len(adj)),3):
        if adj[a]>>b&1 or adj[a]>>c&1 or adj[b]>>c&1: continue
        paths=[(path(adj,x,y,z),z) for x,y,z in [(a,b,c),(a,c,b),(b,c,a)]]
        if any(p is None for p,z in paths): continue
        lits=[edge(a,b),edge(a,c),edge(b,c)]
        for p,z in paths:
            lits += [not_(edge(u,v)) for u,v in zip(p,p[1:])]
            lits += [edge(z,u) for u in p]
        out.append(ass(or_(sorted(set(lits)))))
        if len(out)>=limit: break
    return out

def parse(model,n):
    adj=[0]*n
    e=re.findall(r'\(define-fun e(\d+)_(\d+) \(\) Bool\s+(true|false)\)',model)
    assert len(e)==n*(n-1)//2
    for a,b,t in e:
        a,b=int(a),int(b)
        if t=='true': adj[a]|=1<<b;adj[b]|=1<<a
    return adj

def solve(n,dump,proof_dir=None):
    V=tuple(range(n));P=set(range(5));ss=initial(n, produce_proofs=proof_dir is not None)
    Sset=set();allsets=list(combinations(V,4))
    for a,b in combinations(sorted(P),2):
        for x in V:
            if x in P: continue
            S=tuple(sorted(P-{a,b}|{x}));Sset.add(S);ss.append(isolation_constraint(V,S))
    s=Solver();assert not s.eval('\n'.join(ss)).strip()
    iteration=0;seen=set()
    while True:
        iteration+=1;result=s.eval('(check-sat)').strip()
        if result!='sat':
            print(n,result,'iterations',iteration,'isolation',len(Sset),'AT',len(seen))
            if dump and result=='unsat':
                (dump/('isolation-%d.smt2'%n)).write_text('\n'.join(ss)+'\n(check-sat)\n')
            assert result=='unsat', (n,result)
            if proof_dir is not None:
                proof_dir.mkdir(parents=True,exist_ok=True)
                proof=s.eval('(get-proof)')
                payload='\n'.join(ss)+'\n(check-sat)\n'
                for suffix,data in [('smt2.gz',payload),('smtproof.gz',proof)]:
                    with gzip.open(proof_dir/('isolation-%d.%s'%(n,suffix)),'wt',encoding='utf-8',compresslevel=9) as f:
                        f.write(data)
                print('Z3 proof bytes',len(proof),'SMT-LIB input bytes',len(payload))
            s.close()
            return
        adj=parse(s.eval('(get-model)'),n)
        iso=[T for T in allsets if covers(adj,T)]
        ac=at_constraints(adj)
        if not iso and not ac:
            raise AssertionError(('counterexample',n,[(a,b) for a,b in combinations(V,2) if adj[a]>>b&1]))
        more=[]
        for T in iso:
            assert T not in Sset;Sset.add(T);more.append(isolation_constraint(V,T))
        for clause in ac:
            assert clause not in seen;seen.add(clause);more.append(clause)
        ss.extend(more)
        assert not s.eval('\n'.join(more)).strip()

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--dump',type=pathlib.Path);p.add_argument('--proof-dir',type=pathlib.Path)
    args=p.parse_args()
    if args.dump: args.dump.mkdir(parents=True,exist_ok=True)
    for n in range(15,19): solve(n,args.dump,args.proof_dir)
    print('All four necessary-condition instances UNSAT.')
