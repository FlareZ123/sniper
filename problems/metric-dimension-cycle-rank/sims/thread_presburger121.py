#!/usr/bin/env python3
"""SMT-LIB Presburger reduction and exact CEGIS for integer thread kernels.

Uses system libz3 through ctypes for optional finite-instance experiments.
Universal counterexample formulas are mathematically Presburger sentences;
solver UNKNOWN/TIMEOUT is not a certificate. No graph expansion is needed.
"""
import ctypes as C
import re
from itertools import combinations
from thread_drs121 import Kernel,V,E,compressed_verify


def sm(op,*args):return '('+op+' '+' '.join(map(str,args))+')'
def And(*a):return sm('and',*a) if a else 'true'
def Or(*a):return sm('or',*a) if a else 'false'
def Not(a):return sm('not',a)
def Eq(a,b):return sm('=',a,b)
def ite(c,a,b):return sm('ite',c,a,b)
def plus(a,b):return sm('+',a,b)
def minus(a,b):return sm('-',a,b)
def ge(a,b):return sm('>=',a,b)
def gt(a,b):return sm('>',a,b)
def le(a,b):return sm('<=',a,b)
def mn(a,b):return sm('mn',a,b)


def select(var,items,default='0'):
    out=default
    for i,v in reversed(list(enumerate(items))):out=ite(Eq(var,i),v,out)
    return out


def minimum(items):
    out=items[0]
    for x in items[1:]:out=mn(out,x)
    return out


def define(name,args,sort,body):
    return f'(define-fun {name} ({" ".join(f"({a} Int)" for a in args)}) {sort} {body})'


def preamble(n,edges,lengths=None):
    m=len(edges);L=[str(x) for x in lengths] if lengths is not None else [f'L{i}' for i in range(m)]
    out=['(set-option :produce-models true)',define('mn',['a','b'],'Int',ite(le('a','b'),'a','b')),define('ab',['a'],'Int',ite(ge('a',0),'a',minus(0,'a')))]
    if lengths is None:
        out += [f'(declare-const {x} Int)' for x in L]
    for i,(u,v) in enumerate(edges):out.append(sm('assert',ge(L[i],3 if u==v else 1)))
    for i,j in combinations(range(m),2):
        if set(edges[i])==set(edges[j]):out.append(sm('assert',Not(And(Eq(L[i],1),Eq(L[j],1)))))
    # Branch distances by symbolic Floyd--Warshall; finite sentinel > any simple path.
    inf=sm('+',1,*L)
    D=[[f'd0_{i}_{j}' for j in range(n)] for i in range(n)]
    for i in range(n):
        for j in range(n):
            arr=[L[e] for e,(u,v) in enumerate(edges) if {i,j}=={u,v}]
            b='0' if i==j else minimum(arr) if arr else inf
            out.append(define(D[i][j],[],'Int',b))
    for k in range(n):
        N=[[f'd{k+1}_{i}_{j}' for j in range(n)] for i in range(n)]
        for i in range(n):
            for j in range(n):out.append(define(N[i][j],[],'Int',mn(D[i][j],plus(D[i][k],D[k][j]))))
        D=N
    out.append(define('bd',['i','j'],'Int',select('i',[select('j',row) for row in D])))
    out.append(define('ll',['k'],'Int',select('k',['0']*n+L)))
    out.append(define('u',['k'],'Int',select('k',list(range(n))+[u for u,v in edges])))
    out.append(define('v',['k'],'Int',select('k',list(range(n))+[v for u,v in edges])))
    out.append(define('valid',['k','t'],'Bool',And(ge('k',0),sm('<','k',n+m),ite(sm('<','k',n),Eq('t',0),And(gt('t',0),sm('<','t',sm('ll','k')))))))
    k,t,j,s='k','t','j','s';a,b=sm('u',k),sm('v',k);x,y=sm('u',j),sm('v',j)
    al,bl=t,minus(sm('ll',k),t);xl,yl=s,minus(sm('ll',j),s)
    opts=[sm('+',p,q,sm('bd',i,jj)) for i,p in [(a,al),(b,bl)] for jj,q in [(x,xl),(y,yl)]]
    dist=minimum(opts)
    out.append(define('dd',[k,t,j,s],'Int',ite(And(Eq(k,j),ge(k,n)),mn(dist,sm('ab',minus(t,s))),dist)))
    return '\n'.join(out)+'\n'


def vp(p,n):return (str(p[1] if p[0]=='v' else n+p[1]),str(p[2]))
def pt(k):return (k+'k',k+'t')
def valid(p):return sm('valid',*p)
def same(p,q):return And(Eq(p[0],q[0]),Eq(p[1],q[1]))
def dist(p,q):return sm('dd',*p,*q)
def diff(p,x,y):return minus(dist(p,x),dist(p,y))
def quant(q,ps,body):return f'({q} ({" ".join(f"({v} Int)" for p in ps for v in p)}) {body})'
def collision(S,x,y,doubly=True):
    ref=diff(S[0],x,y) if doubly else '0'
    return And(valid(x),valid(y),Not(same(x,y)),*[Eq(diff(p,x,y),ref) for p in S])


def universal_counterexample(n,edges,budget):
    """SAT iff some simple integer subdivision fails the prescribed-pair bound."""
    out=[preamble(n,edges)]
    a,b=pt('a'),pt('b');P=[pt(f'p{i}') for i in range(budget)];x,y=pt('x'),pt('y')
    for p in (a,b):out.extend(f'(declare-const {v} Int)' for v in p)
    out.append(sm('assert',And(valid(a),valid(b),Not(same(a,b)))))
    body=quant('exists',[x,y],collision([a,b]+P,x,y))
    if P:body=quant('forall',P,sm('=>',And(*map(valid,P)),body))
    out += [sm('assert',body),'(check-sat)']
    return '\n'.join(out)+'\n'


class Z3:
    def __init__(self,timeout_ms=10000):
        self.z=z=C.CDLL('libz3.so.4')
        z.Z3_mk_config.restype=C.c_void_p
        z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
        z.Z3_del_config.argtypes=[C.c_void_p];z.Z3_del_context.argtypes=[C.c_void_p]
        z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p
        c=z.Z3_mk_config();self.ctx=z.Z3_mk_context(c);z.Z3_del_config(c)
        self.run(f'(set-option :timeout {int(timeout_ms)})')
    def run(self,s):return self.z.Z3_eval_smtlib2_string(self.ctx,s.encode()).decode().strip()
    def close(self):self.z.Z3_del_context(self.ctx)


def solve(K,A,budget,doubly=True,timeout_ms=10000,max_iter=2000):
    """Return status, witnesses or resolving set, and number of added cuts.

    'unsat' means the finite collision constraints exhaust all permissible marks;
    preserve these pairs to replay in any exact Presburger solver. 'unknown'
    covers timeout or the iteration cap, and means nothing about feasibility.
    """
    n=K.n;edges=[(u,v) for u,v,L in K.edges];L=[L for u,v,L in K.edges]
    Z=Z3(timeout_ms);cuts=[];P=[pt(f'p{i}') for i in range(budget)]
    try:
        out=[preamble(n,edges,L)]
        for p in P:
            out.extend(f'(declare-const {v} Int)' for v in p)
            out.append(sm('assert',valid(p)))
        for p,q in zip(P,P[1:]):out.append(sm('assert',Or(sm('<',p[0],q[0]),And(Eq(p[0],q[0]),le(p[1],q[1])))))
        Z.run('\n'.join(out))
        for _ in range(max_iter):
            status=Z.run('(check-sat)')
            if status=='unsat':return 'unsat',cuts,len(cuts)
            if status!='sat':return 'unknown',cuts,len(cuts)
            if P:
                val=Z.run(sm('get-value',sm(' '.join(v for p in P for v in p))))
                # Z3 uses nonnegative integers for all valid coordinates.
                vals={k:int(v) for k,v in re.findall(r'\((p\d+[kt])\s+(\d+)\)',val)}
                assert len(vals)==2*budget,(val,vals)
                B=[V(vals[k]) if vals[k]<n else E(vals[k]-n,vals[t]) for k,t in P]
            else:B=[]
            S=list(dict.fromkeys(list(A)+B));z=compressed_verify(K,S,doubly)
            if z is None:return 'sat',S,len(cuts)
            x,y=z;cuts.append(z);xp,yp=vp(x,n),vp(y,n)
            ref=diff(vp(A[0],n),xp,yp) if doubly else '0'
            Z.run(sm('assert',Or(*[Not(Eq(diff(p,xp,yp),ref)) for p in P])))
        return 'unknown',cuts,len(cuts)
    finally:Z.close()


if __name__=='__main__':
    # Minimal exact test: even cycle needs 3 doubly resolving marks.
    K=Kernel(1,[(0,0,10)])
    print(solve(K,[V(0),E(0,5)],0))
    print(solve(K,[V(0),E(0,5)],1))
