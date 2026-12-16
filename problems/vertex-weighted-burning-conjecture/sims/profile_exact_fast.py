#!/usr/bin/env python3
"""Exact reach certificate with upper-bound pruning and selectable subset DAG."""
import argparse, hashlib, itertools, json, os, re, subprocess, tempfile, time
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path

class CNF:
    def __init__(self):self.n=0;self.cls=[];self.d={};self.v={}
    def var(self):self.n+=1;return self.n
    def bit(self,p):
        if p not in self.d:self.d[p]=self.var()
        return self.d[p]
    def add(self,*lits):
        if any(x is True for x in lits):return
        self.cls.append(tuple(x for x in lits if x is not False))
    @staticmethod
    def neg(x):return not x if isinstance(x,bool) else -x
    def save(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cls)}\n')
            f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cls)
    def finish(self):
        for p,v in self.d.items():
            if p+1 in self.d:self.add(-v,-self.d[p+1])

def partition_edges(n,first_masks=None,orders=()):
    """The union of full subcube paths for bipartitions and individual orders."""
    N=1<<n;full=N-1
    if first_masks is None:
        return {s:tuple(j for j in range(n) if not s>>j&1) for s in range(N)}
    out=defaultdict(set)
    for first in first_masks:
        for a,b in [(0,first),(first,full^first)]:
            t=b
            while True:
                s=a|t
                for j in range(n):
                    if (b^t)>>j&1:out[s].add(j)
                if not t:break
                t=(t-1)&b
    for order in orders:
        s=0
        for j in order:out[s].add(j);s|=1<<j
        assert s==full
    out[full]=set()
    return {s:tuple(sorted(v)) for s,v in out.items()}

def gen(rads,target_offset,start_cut=True,first_masks=None,orders=(),exact=True):
    """SAT iff restricted greedy reach falls short of 2sum(rads)+target_offset."""
    n=len(rads);N=1<<n;full=N-1;E=partition_edges(n,first_masks,orders)
    states=sorted(E)
    L=[0]*N
    for s in range(1,N):
        b=s&-s;L[s]=L[s^b]+2*rads[b.bit_length()-1]
    lo={s:-s.bit_count() for s in states}
    hi={s:min(3*s.bit_count(),target_offset-1+n-s.bit_count()) for s in states}
    c=CNF()
    if any(hi[s]<lo[s] for s in states):c.add();return c,L,E
    def T(s,x):
        if x<=lo[s]:return True
        if x>hi[s]:return False
        key=(s,x)
        if key not in c.v:c.v[key]=c.var()
        return c.v[key]
    if start_cut:c.add(-c.bit(0))
    def eval_tree(a,r,cut):
        vals={a:0} if cut else {}
        def read(p):
            if p in vals:return vals[p]
            if vals.get(p-1)==1 or vals.get(p+1)==1:return 0
            raise KeyError(p)
        def loop():
            try:
                p=a-read(a);A=p+1+read(p+1)+r;B=A-read(A);C=B-read(B-1)+r;F=C+read(C)
                yield F,tuple((q,b) for q,b in vals.items() if not (cut and q==a))
            except KeyError as e:
                q=e.args[0]
                for b in (0,1):vals[q]=b;yield from loop()
                del vals[q]
        yield from loop()
    for s in states:
        for x in range(lo[s]+1,hi[s]+1):c.add(c.neg(T(s,x)),T(s,x-1))
        for x in range(lo[s],hi[s]+1):
            cond=[c.neg(T(s,x))]
            if exact:
                cond.append(T(s,x+1))
                if s or start_cut:c.add(*cond,-c.bit(L[s]+x))
            for j in E[s]:
                u=s|(1<<j)
                for F,vals in eval_tree(L[s]+x,rads[j],exact and (bool(s) or start_cut)):
                    post=T(u,F-L[u])
                    if post is True:continue
                    c.add(*cond,post,*[(-c.bit(q) if v else c.bit(q)) for q,v in vals])
    c.finish();return c,L,E

def greedy(a,r,ds):
    D=lambda x:int(x in ds)
    p=a-D(a);A=p+1+D(p+1)+r;B=A-D(A);C=B-D(B-1)+r;return C+D(C)

def replay(rads,ds,E=None):
    n=len(rads);N=1<<n
    if E is None:E=partition_edges(n)
    dp={0:0};pred={}
    for s,js in sorted(E.items()):
        if s not in dp:continue
        for j in js:
            u=s|(1<<j);v=greedy(dp[s],rads[j],ds)
            if v>dp.get(u,-1):dp[u]=v;pred[u]=j
    order=[];s=N-1
    while s:
        j=pred[s];order.append(j);s^=1<<j
    return dp[N-1],order[::-1]

def P(q):return [q,2*q-1,2*q,4*q-2,4*q-1,4*q,4*q+1]
def profile(name,q):
    if name=='eight':return [q]+P(2*q)
    if name=='eight2':return [q,2*q,4*q,4*q+1,8*q,8*q+1,8*q+2,8*q+3]
    if name=='fifteen':return [q]+P(2*q-1)+P(2*q)
    if name=='seven':return P(q)
    raise ValueError(name)

def solve_case(rads,offset,cadical,lean=None,checker=None,timeout=300,first_masks=None,orders=(),start_cut=True,work=None):
    t=time.time();c,L,E=gen(rads,offset,start_cut,first_masks,orders)
    with tempfile.TemporaryDirectory(dir=work) as td:
        cnf=Path(td)/'problem.cnf';proof=Path(td)/'proof.lrat';c.save(cnf)
        digest=hashlib.sha256(cnf.read_bytes()).hexdigest()
        cmd=[cadical,'-q']+(['--lrat',str(cnf),str(proof)] if lean else [str(cnf)])
        try:p=subprocess.run(cmd,capture_output=True,text=True,timeout=timeout)
        except subprocess.TimeoutExpired:return {'status':'timeout','sha256':digest,'n':c.n,'clauses':len(c.cls),'states':len(E),'sec':round(time.time()-t,2)}
        out={'status':{10:'SAT',20:'UNSAT'}.get(p.returncode,'error'),'sha256':digest,'n':c.n,'clauses':len(c.cls),'states':len(E),'sec':round(time.time()-t,2)}
        if p.returncode==10:
            vals={int(x) for l in p.stdout.splitlines() if l.startswith('v ') for x in l[2:].split() if int(x)>0}
            ds={x for x,v in c.d.items() if v in vals}
            reach,order=replay(rads,ds,E);assert reach<L[-1]+offset,(reach,L[-1],offset)
            out.update(reach_offset=reach-L[-1],missing=sorted(ds),order=order)
        elif p.returncode==20 and lean:
            try:p2=subprocess.run([lean,'--run',checker,str(cnf),str(proof)],capture_output=True,text=True,timeout=timeout)
            except subprocess.TimeoutExpired:out['lean']='timeout';return out
            out['lean']='PASS' if p2.returncode==0 and 'accepted UNSAT certificate' in p2.stdout else 'FAIL'
            m=re.search(r'LRAT actions: (\d+)',p2.stdout);out['actions']=int(m[1]) if m else None
            out['sec']=round(time.time()-t,2)
            if out['lean']!='PASS':out['lean_log']=(p2.stdout+p2.stderr)[-1000:]
        return out

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('name');ap.add_argument('q',type=int);ap.add_argument('offset',type=int);ap.add_argument('--cadical',default='cadical');ap.add_argument('--lean');ap.add_argument('--checker',default='CheckTerminalLRAT.lean');ap.add_argument('--timeout',type=int,default=300);ap.add_argument('--noncut',action='store_true');args=ap.parse_args()
    print(json.dumps(solve_case(profile(args.name,args.q),args.offset,args.cadical,args.lean,args.checker,args.timeout,start_cut=not args.noncut)))
