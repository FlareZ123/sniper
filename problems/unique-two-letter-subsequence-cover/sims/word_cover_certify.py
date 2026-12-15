#!/usr/bin/env python3
"""Deterministic Boolean CNF of the marked endpoint-order word-cover problem.
Variables are positive consecutive integers. See finite-minima-endpoint-sat-agent109.md.
"""
from itertools import combinations
import argparse, ctypes as C, ctypes.util, hashlib, json, os, subprocess, time
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path


def partitions(n,m,top=None):
    if m==0:
        if n==0:yield ()
        return
    if top is None:top=n//2
    for k in range(min(top,n),max(-1,(n+m-1)//m-1),-1):
        for rest in partitions(n-k,m-1,k):yield (k,)+rest


def load_z3():
    lib=os.getenv('Z3_LIB') or ctypes.util.find_library('z3')
    if not lib:raise RuntimeError('Set Z3_LIB to libz3.so')
    z=C.CDLL(lib)
    z.Z3_mk_config.restype=C.c_void_p
    z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
    z.Z3_del_config.argtypes=[C.c_void_p];z.Z3_del_context.argtypes=[C.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p
    return z


class CNF:
    def __init__(self):self.n=0;self.clauses=[]
    def var(self):self.n+=1;return self.n
    def add(self,*a):
        if any(-x in a for x in a):return
        self.clauses.append(tuple(dict.fromkeys(a)))
    def le(self,k,a):
        if k<0:self.add();return
        if k>=len(a):return
        for c in combinations(a,k+1):self.add(*(-x for x in c))
    def ge(self,k,a):self.le(len(a)-k,[-x for x in a])
    def conj(self,z,*a):
        self.add(z,*(-x for x in a))
        for x in a:self.add(-z,x)
    def xor(self,z,a,b):
        self.add(-z,a,b);self.add(-z,-a,-b);self.add(z,-a,b);self.add(z,a,-b)
    def dimacs(self):
        return f'p cnf {self.n} {len(self.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.clauses)
    def smt(self,timeout,drat=None):
        # A redundant marker fixes first occurrence of all variables in numeric order.
        z=self.n+1
        lines=[f'(set-option :timeout {timeout})','(set-option :produce-models false)','(set-option :sat.elim_vars false)','(set-option :sat.bce false)','(set-option :sat.asymm_branch false)','(set-option :sat.ate false)','(set-option :sat.scc false)','(set-option :sat.probing false)','(set-option :sat.subsumption false)','(set-option :sat.drat.check_unsat false)','(set-logic QF_FD)']
        if drat: lines.insert(0,f'(set-option :sat.drat.file "{drat}")')
        lines.extend(f'(declare-const x{i} Bool)' for i in range(1,z+1))
        def lit(x):return f'x{x}' if x>0 else f'(not x{-x})'
        def assertc(c):return '(assert '+('false' if not c else lit(c[0]) if len(c)==1 else '(or '+' '.join(map(lit,c))+')')+')'
        lines.extend(assertc((z,i)) for i in range(1,self.n+1))
        lines.append(assertc((z,)))
        lines.extend(map(assertc,self.clauses))
        lines.append('(check-sat-using sat)')
        return '\n'.join(lines)+'\n'


def encode(p,m,ks,support_cap=None):
    H=[w for w,k in enumerate(ks) for _ in range(k)]
    assert len(H)==p and len(ks)==m
    F=CNF();V=F.var;add=F.add
    A=[[V() for i in range(p)] for w in range(m)]
    for i,w in enumerate(H):
        add(A[w][i]);F.ge(2,[A[v][i] for v in range(m)])
        if support_cap is not None:F.le(support_cap,[A[v][i] for v in range(m)])
    for w in range(m):
        F.le(p-ks[w],A[w]);F.le(m-1,[A[w][i] for i in range(p) if H[i]!=w])
    O=[]
    for w in range(m):
        d={(a,b):V() for a,b in combinations(range(2*p),2)};O.append(d)
        for a,b,c in combinations(range(2*p),3):
            x,y,z=d[a,b],d[b,c],d[a,c];add(-x,-y,z);add(x,y,-z)
        for i in range(p):add(d[2*i,2*i+1])
    def lt(w,a,b):return O[w][a,b] if a<b else -O[w][b,a]
    for w in range(m):
        for i in range(p):
            if H[i]==w:continue
            for j in range(p):
                if j==i:continue
                for e in (2*j,2*j+1):add(-A[w][i],-A[w][j],-lt(w,2*i,e),-lt(w,e,2*i+1))
    for i,j in combinations(range(p),2):
        common=[];diff=[]
        for w in range(m):
            c=V();common.append(c);F.conj(c,A[w][i],A[w][j])
            d=V();diff.append(d);F.xor(d,A[w][i],A[w][j])
        F.ge(1,common);F.le(2,common);add(*diff)
        if j==i+1 and H[i]==H[j]:
            for w in range(m):add(-A[w][i],A[w][j],*diff[:w])
        for w in range(m):
            if H[i]!=w and H[j]!=w:add(-common[w],*(common[v] for v in range(m) if v!=w))
        for x,y in [(i,j),(j,i)]:
            B=[]
            for w in range(m):
                z=V();B.append(z);F.conj(z,common[w],lt(w,2*x,2*y+1))
            F.ge(1,B);F.le(1,B)
    return F

def certify(case):
    p,m,ks,folder,timeout,verifier,reuse=case
    pref=Path(folder)/('p%d-m%d-k%s'%(p,m,'-'.join(map(str,ks))))
    f=encode(p,m,ks);cnf=Path(str(pref)+'.cnf');proof=Path(str(pref)+'.drat')
    cnf.write_text(f.dimacs());t=time.monotonic()
    def check():
        v=subprocess.run([verifier,str(cnf),str(proof)],capture_output=True,text=True,timeout=900)
        return v.returncode==0,(v.stdout+v.stderr).strip()
    checked=False;details='';ans='none'
    if reuse and proof.exists():checked,details=check();ans='existing-proof'
    if not checked:
        for fast in (True,False):
            if proof.exists():proof.unlink()
            z=load_z3();c=z.Z3_mk_config();ctx=z.Z3_mk_context(c);z.Z3_del_config(c)
            try:
                script=f.smt(timeout,str(proof.resolve()))
                if fast:
                    for opt in ['elim_vars','asymm_branch','ate','scc','probing','subsumption']:
                        script=script.replace('(set-option :sat.'+opt+' false)\n','')
                ans=z.Z3_eval_smtlib2_string(ctx,script.encode()).decode().strip()
            finally:z.Z3_del_context(ctx)
            if ans=='unsat':checked,details=check()
            if checked:break
    return dict(p=p,m=m,k=ks,solver=ans,checked=checked,details=details,vars=f.n,clauses=len(f.clauses),elapsed_s=round(time.monotonic()-t,3),cnf_sha256=hashlib.sha256(cnf.read_bytes()).hexdigest(),proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest() if proof.exists() else None)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('p',nargs='+',type=int);ap.add_argument('--folder',default='certificates');ap.add_argument('--timeout',type=int,default=120000);ap.add_argument('--jobs',type=int,default=2);ap.add_argument('--verifier',default='./word_cover_rup');ap.add_argument('--reuse',action='store_true');args=ap.parse_args()
    Path(args.folder).mkdir(parents=True,exist_ok=True)
    cases=[(p,p-2,k,args.folder,args.timeout,str(Path(args.verifier).resolve()),args.reuse) for p in args.p for k in partitions(p,p-2)]
    results=[]
    with ProcessPoolExecutor(max_workers=args.jobs) as e:
        for f in as_completed([e.submit(certify,c) for c in cases]):
            r=f.result();results.append(r);print(json.dumps(r),flush=True)
    assert len(results)==len(cases) and all(x['checked'] for x in results),'missing or unverified contradiction'
    for p in args.p:print('CERTIFIED p=',p,'m<=',p-2,'impossible;',sum(x['p']==p for x in results),'home partitions')
