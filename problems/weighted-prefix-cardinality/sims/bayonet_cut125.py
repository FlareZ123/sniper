#!/usr/bin/env python3
"""Exact Boolean cut encoding for the critical bayonet profiles.

Uses finite point sets; Z3 returns SAT/UNSAT/UNKNOWN. UNKNOWN is never counted
as an exclusion. The cut equivalence is independent of the SMT solver.
"""
import argparse,ctypes as C,ctypes.util,time
from collections import Counter,defaultdict
from itertools import combinations
from bayonet_window125 import tilings,shapes,slot_options,profile,Graph,edge,cut_ok

class Model:
    def __init__(self,ms):
        self.txt=['(set-logic QF_FD)',f'(set-option :timeout {ms})']
        self.n=0;self.vars=set()
    def var(self,prefix='v'):
        name=f'{prefix}{self.n}';self.n+=1;self.vars.add(name);self.txt.append(f'(declare-const {name} Bool)');return name
    def dec(self,name):
        if name not in self.vars:self.vars.add(name);self.txt.append(f'(declare-const {name} Bool)')
        return name
    def ass(self,x):self.txt.append(f'(assert {x})')
    def clause(self,*xs):
        if 'true' in xs:return
        xs=[x for x in xs if x!='false']
        if len(xs)==0:self.ass('false')
        elif len(xs)==1:self.ass(xs[0])
        else:self.ass('(or '+' '.join(xs)+')')
    def atmost(self,xs,k):
        if k<0:self.ass('false')
        elif k==0:
            for x in xs:self.ass(f'(not {x})')
        elif len(xs)>k:self.ass(f'((_ at-most {k}) '+ ' '.join(xs)+')')
    def atleast(self,xs,k):
        if k<=0:return
        if len(xs)<k:self.ass('false')
        elif len(xs)==k:
            for x in xs:self.ass(x)
        else:self.ass(f'((_ at-least {k}) '+ ' '.join(xs)+')')
    def exact(self,xs,k):self.atmost(xs,k);self.atleast(xs,k)
    def neg(self,x):return 'false' if x=='true' else 'true' if x=='false' else f'(not {x})'
    def cut(self,i,j,*cond):
        # S0 is true as an antecedent and false as a target.
        if i==j and i!=0:return
        s='false' if i==0 else self.neg(self.dec(f's{i}'))
        t='false' if j==0 else self.dec(f's{j}')
        self.clause(*(self.neg(x) for x in cond),s,t)
    def solve(self):
        z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
        z.Z3_mk_config.restype=C.c_void_p
        z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
        z.Z3_del_context.argtypes=[C.c_void_p];z.Z3_del_config.argtypes=[C.c_void_p]
        z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p
        cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
        out=z.Z3_eval_smtlib2_string(ctx,('\n'.join(self.txt)+'\n(check-sat)').encode()).decode().strip()
        z.Z3_del_context(ctx);return out

def graph_constraints(M,g,selected):
    for i,j in g.base_edges:M.cut(i,j)
    for p,x in selected.items():
        for i,j in g.forced[p]:M.cut(i,j,x)
    for (p,x),(q,y) in combinations(selected.items(),2):
        i,j=edge(g.points[p],g.points[q]);M.cut(i,j,x,y)

def window(g,o,m,L,t,target,ms):
    caps=profile(L,t);row=[sum(p)-m for p in g.points]
    opts={c:[(p,) for p in sing if caps[row[p]]]+[p for p in dbl if caps[row[p[0]]] and caps[row[p[1]]] and (row[p[0]]!=row[p[1]] or caps[row[p[0]]]>=2)] for c,(sing,dbl) in o.items()}
    if sum(max(map(len,v),default=0) for v in opts.values())<target:return 'unsat'
    M=Model(ms);uses=defaultdict(list)
    for c,groups in opts.items():
        vv=[]
        for group in groups:
            v=M.var('g');vv.append(v)
            for p in group:uses[p].append(v)
        M.atmost(vv,1)
    selected={};rows=defaultdict(list)
    for p,vv in uses.items():
        x=M.var('p');selected[p]=x;rows[row[p]].append(x)
        M.atmost(vv,1)
        for v in vv:M.clause(M.neg(v),x)
        M.clause(M.neg(x),*vv)
    for d,cap in enumerate(caps):M.atmost(rows[d],cap)
    M.atleast(list(selected.values()),target)
    graph_constraints(M,g,selected)
    return M.solve()

def short(m,L,A,B,t,ms):
    caps=profile(L,t);N=m+L
    base=[(a,b) for a in A for b in B if a+b<m]
    P=[(i,s-i) for d in range(1,L+1) if caps[d] for s in (m+d,) for i in range(s+1)]
    g=Graph(P,base)
    assert cut_ok(g.base_edges)
    M=Model(ms);selected={};rows=defaultdict(list)
    for p,x in enumerate(g.points):
        if cut_ok(g.base_edges|g.forced[p]):
            v=M.var('p');selected[p]=v;rows[sum(x)-m].append(v)
    for d,cap in enumerate(caps):
        if len(rows[d])<cap:return 'unsat'
        M.exact(rows[d],cap)
    graph_constraints(M,g,selected)
    return M.solve()

def long_run(L,ms,stop=False,minm=None,maxm=None,large=True):
    stat=Counter();unresolved=[]
    def check(kind,A,B,m,slots,T,base,label):
        stat[kind+'_shapes']+=1
        r=slot_options(A,B,m,L,T,slots,base)
        if r is None:return False
        g,o,J=r
        stat[kind+'_J3']+=1
        if sum(bool(d) for s,d in o.values())<3:return False
        stat[kind+'_doubles3']+=1
        for t in range(3):
            ans=window(g,o,m,L,t,len(slots)+3,ms);stat[kind+'_'+ans]+=1
            if ans!='unsat':
                unresolved.append((kind,label,t,ans));print('UNRESOLVED',L,unresolved[-1],flush=True)
                if stop:return True
        return False
    for m in range(max(L+1,minm or L+1),min(3*L,maxm or 3*L)+1):
        for A,B in tilings(m):
            T={a+b:(a,b) for a in A for b in B};assert len(T)==len(A)*len(B)
            if check('small',A,B,m,range(m,m+L+1),T,[(a,b) for a in A for b in B if a+b<m],(m,A,B)):return stat,unresolved
        print('long progress',L,m,dict(stat),flush=True)
    if not large:return stat,unresolved
    for U,B,h,r,k,rep in shapes(L):
        Q=10*L+100;m=Q+r;A=U+tuple(Q+a for a in h);T={Q+c:(Q+a,b) for c,a,b in rep}
        base=[(a,b) for a in U for b in B if a+b<=3*L]+[(Q+a,b) for a in h for b in B if a+b<r]
        if check('large',A,B,m,range(m,m+k),T,base,(U,B,h,r,k,rep)):return stat,unresolved
    return stat,unresolved

def short_run(L,ms,stop=False,minm=1,maxm=None):
    stat=Counter();unresolved=[]
    for m in range(max(minm,25-L),min(L,maxm or L)+1):
        for A,B in tilings(m):
            for t in range(3):
                ans=short(m,L,A,B,t,ms);stat[ans]+=1
                if ans!='unsat':
                    unresolved.append((m,A,B,t,ans));print('UNRESOLVED SHORT',L,unresolved[-1],flush=True)
                    if stop:return stat,unresolved
        print('short progress',L,m,dict(stat),flush=True)
    return stat,unresolved

def main():
    p=argparse.ArgumentParser();p.add_argument('gaps',type=int,nargs='+');p.add_argument('--short',action='store_true');p.add_argument('--long',action='store_true');p.add_argument('--timeout',type=int,default=20000);p.add_argument('--stop',action='store_true');p.add_argument('--require-unsat',action='store_true');p.add_argument('--minm',type=int,default=1);p.add_argument('--maxm',type=int);p.add_argument('--no-large',action='store_true');a=p.parse_args()
    for L in a.gaps:
        tic=time.monotonic()
        if a.short:s,u=short_run(L,a.timeout,a.stop,a.minm,a.maxm);print('SHORT',L,dict(s),len(u),'time',round(time.monotonic()-tic,1),flush=True);assert not a.require_unsat or not u
        if a.long:s,u=long_run(L,a.timeout,a.stop,a.minm,a.maxm,not a.no_large);print('LONG',L,dict(s),len(u),'time',round(time.monotonic()-tic,1),flush=True);assert not a.require_unsat or not u
if __name__=='__main__':main()
