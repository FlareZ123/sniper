#!/usr/bin/env python3
"""Compact exact binary square-mass certificates, sharing local greedy thresholds.
The subset DP is exact; only prior certified capacity macros are used for pruning.
"""
from profile_exact_fast import CNF,greedy,replay
import argparse,hashlib,json,math,os,re,shutil,subprocess,tempfile,time
from pathlib import Path

class StreamCNF(CNF):
    def __init__(self,path):
        super().__init__();self.path=Path(path);self.body=self.path.with_suffix('.body');self.f=self.body.open('w');self.count=0;self.empty=False
    def add(self,*lits):
        if any(x is True for x in lits):return
        c=tuple(x for x in lits if x is not False);self.count+=1;self.empty|=not c
        self.f.write(' '.join(map(str,c))+' 0\n')
    def save(self,path):
        self.f.close()
        with open(path,'wb') as f,self.body.open('rb') as g:
            f.write(f'p cnf {self.n} {self.count}\n'.encode());shutil.copyfileobj(g,f)
        self.body.unlink()


def gen(H,S,base,terminal_base=0,terminal=False,output=None):
    n=H;N=1<<n;full=N-1;rads=list(range(H));L=[0]*N
    for s in range(1,N):
        b=s&-s;L[s]=L[s^b]+2*(b.bit_length()-1)
    groups={1<<r:(1 if r==0 else -1,'single') for r in rads}
    for k in range(2,min(base,H)+1):groups[(1<<k)-1]=(k if k<=terminal_base else k-1,'square')
    for a in range(1,H):
        for k in range(2,min(12,H-a)+1):groups[((1<<k)-1)<<a]=(-1,'shift')
    for q in range(2,H):
        P=[q,2*q-1,2*q,4*q-2,4*q-1,4*q,4*q+1]
        if max(P)<H:groups[sum(1<<r for r in P)]=(5,'dyadic')
    group_list=sorted(groups.items());lo=[-10**9]*N;lo[0]=0
    for s in range(1,N):
        for g,(val,_) in group_list:
            if s&g==g:lo[s]=max(lo[s],lo[s^g]+val)
    target=S-L[-1];hi=[min(3*s.bit_count(),S-1-L[s],target-1-lo[full^s]) for s in range(N)]
    c=StreamCNF(output) if output else CNF()
    if any(hi[s]<lo[s] for s in range(N)):
        c.add();return c,L,lo,hi
    def D(p):return False if p<=0 or p>=S else c.bit(p)
    if terminal:c.add(D(S-1))
    def T(s,x):
        if x<=lo[s]:return True
        if x>hi[s]:return False
        key=(s,x)
        if key not in c.v:c.v[key]=c.var()
        return c.v[key]
    local={}
    def eval_tree(a,r):
        vals={}
        def read(p):
            if p<=0 or p>=S:return 0
            if p in vals:return vals[p]
            if vals.get(p-1)==1 or vals.get(p+1)==1:return 0
            raise KeyError(p)
        def loop():
            try:
                p=a-read(a);A=p+1+read(p+1)+r;B=A-read(A);C=B-read(B-1)+r;F=C+read(C)
                yield F,tuple(vals.items())
            except KeyError as e:
                q=e.args[0]
                for b in (0,1):vals[q]=b;yield from loop()
                del vals[q]
        yield from loop()
    def local_thresholds(a,r):
        key=(a,r)
        if key in local:return local[key]
        leaves=list(eval_tree(a,r));mn=min(F for F,_ in leaves);mx=max(F for F,_ in leaves)
        row=[(mn,True)]+[(b,c.var()) for b in range(mn+1,mx+1)]
        for F,vals in leaves:
            cond=[-c.bit(q) if v else c.bit(q) for q,v in vals]
            for b,v in row[1:]:c.add(*cond,v if F>=b else -v)
        local[key]=row;return row
    for s in range(N):
        for x in range(lo[s]+1,hi[s]+1):c.add(c.neg(T(s,x)),T(s,x-1))
        for x in range(lo[s],hi[s]+1):
            a=L[s]+x;pre=c.neg(T(s,x));nxt=T(s,x+1)
            c.add(pre,nxt,c.neg(D(a)))
            for j in rads:
                if s>>j&1:continue
                u=s|(1<<j)
                for F,v in local_thresholds(a,j):
                    post=T(u,F-L[u])
                    if post is not True:c.add(pre,c.neg(v),post)
            for g,(v,kind) in group_list:
                if kind=='single' or s&g:continue
                u=s|g;c.add(pre,T(u,x+v))
                if kind=='square' and v<g.bit_count():
                    k=g.bit_count();b=a+k*k;c.add(pre,D(b),T(u,x+k))
                elif kind=='dyadic':c.add(pre,c.neg(D(a+1)),T(u,x+v+1))
    c.finish();return c,L,lo,hi


def main():
    ap=argparse.ArgumentParser();ap.add_argument('H',type=int);ap.add_argument('--mass',type=int);ap.add_argument('--base',type=int,default=10);ap.add_argument('--terminal-base',type=int,default=0);ap.add_argument('--terminal',action='store_true');ap.add_argument('--out',type=Path,required=True);args=ap.parse_args()
    H=args.H;S=args.mass or H*H+int(args.terminal);t=time.time();p=args.out;p.parent.mkdir(parents=True,exist_ok=True)
    c,L,lo,hi=gen(H,S,args.base,args.terminal_base,args.terminal,output=p);c.save(p)
    with p.open('rb') as f:d=hashlib.file_digest(f,'sha256').hexdigest()
    print(json.dumps(dict(H=H,S=S,base=args.base,terminal_base=args.terminal_base,terminal=args.terminal,variables=c.n,clauses=c.count,sha256=d,generate_seconds=round(time.time()-t,2))),flush=True)
if __name__=='__main__':main()
