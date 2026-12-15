#!/usr/bin/env python3
"""W5 all-order-three-palette reduction: generate exact CNFs and RUP traces.

Run: python3 w5_order3_palette54.py OUTDIR
Requires libz3 (4.13.3 tested). The solver is an untrusted proof producer.
Replay both cases with the independent rup_w5_order354.cpp verifier.
"""
from itertools import product, combinations
from collections import defaultdict
from pathlib import Path
import ctypes as C
import ctypes.util
import sys

MOD=(5,3,3,3,3)
G=list(product(*map(range,MOD))); zero=G[0]
S=((1,1,0,0,0),(1,0,1,0,0),(1,1,1,0,0),(0,0,0,1,0),(0,0,0,0,1),(0,0,0,1,1))
def add(a,b):return tuple((x+y)%m for x,y,m in zip(a,b,MOD))
def sub(a,b):return tuple((x-y)%m for x,y,m in zip(a,b,MOD))
def scale(a,k):return tuple(x*k%m for x,m in zip(a,MOD))
def line(x,d):return tuple(add(x,scale(d,k)) for k in range(3))

class CNF:
    def __init__(self):self.cl=[];self.n=0
    def fresh(self):self.n+=1;return self.n
    def clause(self,*xs):self.cl.append(tuple(xs))
    def at_least(self,k,xs):
        for c in combinations(xs,len(xs)-k+1):self.clause(*c)
    def at_most(self,k,xs):self.at_least(len(xs)-k,[-x for x in xs])
    def match(self,grp,labels,A,D,pi):
        for u in grp:
            for s,t in combinations(labels,2):
                self.clause(-A[u],-D[pi[sub(u,s)]],-D[pi[sub(u,t)]])
                self.clause(-D[u],-A[pi[add(u,s)]],-A[pi[add(u,t)]])
    def compress(self,grp,labels,A,D,pi,s,t):
        delta=pi[sub(t,s)];assert delta!=zero
        reps={u:min(pi[w] for w in line(u,delta)) for u in grp}
        g2=sorted(set(reps.values()));pi2={u:reps[pi[u]] for u in G}
        s2=sorted(set(pi2[x] for x in labels));assert len(s2)==len(labels)-1
        fibers=defaultdict(list)
        for u in grp:fibers[reps[u]].append(u)
        assert all(len(v)==3 for v in fibers.values())
        A2={u:self.fresh() for u in g2};D2={u:self.fresh() for u in g2}
        for u in g2:
            v=pi2[sub(u,s)]
            a=[A[w] for w in fibers[u]];d=[D[w] for w in fibers[v]]
            xs=a+d
            self.at_least(2,xs);self.at_most(4,xs)
            # Exact equivalence: Y iff all 3 same-side points occupied,
            # or at least 2 same-side and at least 1 opposite-side point.
            for i,j in [(a,d),(d,a)]:
                y=A2[u] if i is a else D2[v]
                self.clause(-i[0],-i[1],-i[2],y)
                for t0,t1 in combinations(i,2):
                    for w in j:self.clause(-t0,-t1,-w,y)
                for w in i:self.clause(-y,*[t0 for t0 in i if t0!=w])
                for w in i:self.clause(-y,w,*j)
        self.match(g2,s2,A2,D2,pi2)
        return g2,s2,A2,D2,pi2
    def chain(self,A,D,chain):
        g,ss,pi=G,S,{x:x for x in G}
        for i,j in chain:
            g,ss,A,D,pi=self.compress(g,ss,A,D,pi,pi[S[i]],pi[S[j]])
        assert len(g)==5 and len(ss)==2
        self.at_least(6,list(A.values())+list(D.values()))
        self.at_most(6,list(A.values())+list(D.values()))
    def smt(self):
        def l(x):return 'v'+str(x) if x>0 else '(not v'+str(-x)+')'
        return '\n'.join('(declare-const v%d Bool)'%i for i in range(1,self.n+1))+'\n'+'\n'.join('(assert (or '+' '.join(map(l,c))+'))' for c in self.cl)+'\n(check-sat-using sat)\n'
    def remapped_dimacs(self):
        # Z3's pure SAT front end numbers variables by first occurrence.
        # This is not a trusted premise: any logged input not equal to one of
        # these original clauses must itself be RUP verified by the checker.
        mp={}
        for c in self.cl:
            for x in c:
                if abs(x) not in mp:mp[abs(x)]=len(mp)+1
        assert len(mp)==self.n
        cs={tuple(sorted(mp[abs(x)]*(1 if x>0 else -1) for x in c)) for c in self.cl}
        return 'p cnf %d %d\n'%(self.n,len(cs))+'\n'.join(' '.join(map(str,c))+' 0' for c in sorted(cs))+'\n'

def palette_patterns():
    W=[(0,0,0,y%3,y//3) for y in range(9)]
    ns=[[W.index(add(u,s)) for s in S[3:]] for u in W]
    pairs=[]
    for am in range(512):
        for dm in range(512):
            if am.bit_count()+dm.bit_count()<10:continue
            es=[(u,ns[u][j],j) for u in range(9) if dm>>u&1 for j in range(3) if am>>ns[u][j]&1]
            if len({u for u,v,j in es})!=len(es) or len({v for u,v,j in es})!=len(es):continue
            assert am.bit_count()==dm.bit_count()==len(es)==5
            ec=[sum(j==k for u,v,j in es) for k in range(3)];assert sorted(ec)==[1,1,3]
            pairs.append((am,dm,ec.index(3)))
    assert len(pairs)==27
    fixed=[next((a,d) for a,d,k in pairs if k==case) for case in (0,2)]
    covered=set()
    for a,d in fixed:
        for t in W:
            for swap in range(2):
                perm=[]
                for u in W:
                    v=(*u[:3],u[4],u[3]) if swap else u
                    perm.append(W.index(add(v,t)))
                x=sum(1<<perm[j] for j in range(9) if a>>j&1);y=sum(1<<perm[j] for j in range(9) if d>>j&1)
                covered.add((x,y))
    assert covered=={(a,d) for a,d,k in pairs}
    assert fixed==[(59,440),(117,241)]
    return W,fixed

def make(case):
    b=CNF();A={u:b.fresh() for u in G};D={u:b.fresh() for u in G};pi={x:x for x in G}
    b.match(G,S,A,D,pi)
    for pal in (S[:3],S[3:]):
        for s,t in combinations(pal,2):
            ds=sub(t,s)
            for u in G:
                ls=line(u,ds)
                if u!=min(ls):continue
                xs=[A[w] for w in ls]+[D[sub(w,s)] for w in ls]
                b.at_least(2,xs);b.at_most(4,xs)
    W,fixed=palette_patterns();am,dm=fixed[case]
    for i,u in enumerate(W):
        b.clause(A[u] if am>>i&1 else -A[u])
        b.clause(D[u] if dm>>i&1 else -D[u])
    for chain in [[(3,4),(3,5),(0,1),(0,2)],[(0,1),(0,2),(3,4),(3,5)]]:
        b.chain(A,D,chain)
    assert b.n==1610 and len(b.cl)==46912
    return b

def load_z3():
    try:
        import z3
        path=Path(z3.__file__).parent/'lib'/'libz3.so'
        if path.is_file():return C.CDLL(str(path))
    except ImportError:
        pass
    return C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')

def produce(s,trace):
    lib=load_z3()
    def api(name,ret,args):
        f=getattr(lib,name);f.restype=ret;f.argtypes=args;return f
    P=C.c_void_p;B=C.c_char_p
    cfg=api('Z3_mk_config',P,[])()
    api('Z3_set_param_value',None,[P,B,B])(cfg,b'timeout',b'120000')
    ctx=api('Z3_mk_context',P,[P])(cfg)
    api('Z3_del_config',None,[P])(cfg)
    prefix='(set-option :sat.drat.file "'+str(trace)+'")\n(set-option :sat.drat.check_unsat true)\n(set-option :sat.drat.binary false)\n'
    out=api('Z3_eval_smtlib2_string',B,[P,B])(ctx,(prefix+s).encode()).decode().strip()
    api('Z3_del_context',None,[P])(ctx)
    assert out=='unsat',out

if __name__=='__main__':
    out=Path(sys.argv[1] if len(sys.argv)>1 else 'w5_order3_proof').resolve()
    out.mkdir(parents=True,exist_ok=True)
    for case in range(2):
        b=make(case)
        (out/f'case{case}.cnf').write_text(b.remapped_dimacs())
        produce(b.smt(),out/f'case{case}.drat')
        print(f'case {case}: proof produced, 1610 variables, 46912 raw clauses',flush=True)
