#!/usr/bin/env python3
"""Finite binary square-mass certificates by exact subset reach.
Uses previous verified finite square and positive consecutive-block lemmas
as optional macro transitions; --base gives the largest known square case.
"""
from profile_exact_fast import CNF, greedy, replay
import argparse, itertools, json, os, re, subprocess, time, hashlib
from pathlib import Path


def gen_square(H,S,base):
    n=H;N=1<<n;full=N-1;rads=list(range(H));L=[0]*N
    for s in range(1,N):
        b=s&-s;L[s]=L[s^b]+2*(b.bit_length()-1)
    groups={}
    for r in rads:groups[1<<r]=(1 if r==0 else -1,'single')
    for k in range(2,min(base,H)+1):groups[(1<<k)-1]=(k-1,'square')
    for a in range(1,H):
        for k in range(2,min(12,H-a)+1):groups[((1<<k)-1)<<a]=(-1,'shift')
    for q in range(2,H):
        P=[q,2*q-1,2*q,4*q-2,4*q-1,4*q,4*q+1]
        if max(P)<H:groups[sum(1<<r for r in P)]=(5,'dyadic')
    group_list=sorted(groups.items())
    lo=[-10**9]*N;lo[0]=0
    for s in range(1,N):
        for g,(val,_) in group_list:
            if s&g==g:lo[s]=max(lo[s],lo[s^g]+val)
    target=S-L[-1];hi=[min(3*s.bit_count(),S-1-L[s],target-1-lo[full^s]) for s in range(N)]
    c=CNF()
    if any(hi[s]<lo[s] for s in range(N)):
        c.add();return c,L,lo,hi
    def D(p):return False if p<=0 or p>=S else c.bit(p)
    def T(s,x):
        if x<=lo[s]:return True
        if x>hi[s]:return False
        key=(s,x)
        if key not in c.v:c.v[key]=c.var()
        return c.v[key]
    def eval_tree(a,r):
        vals={a:0}
        def read(p):
            if p<=0 or p>=S:return 0
            if p in vals:return vals[p]
            if vals.get(p-1)==1 or vals.get(p+1)==1:return 0
            raise KeyError(p)
        def loop():
            try:
                A=a+1+read(a+1)+r;B=A-read(A);C=B-read(B-1)+r;F=C+read(C)
                yield F,tuple((q,b) for q,b in vals.items() if q!=a)
            except KeyError as e:
                q=e.args[0]
                for b in (0,1):vals[q]=b;yield from loop()
                del vals[q]
        yield from loop()
    for s in range(N):
        for x in range(lo[s]+1,hi[s]+1):c.add(c.neg(T(s,x)),T(s,x-1))
        for x in range(lo[s],hi[s]+1):
            a=L[s]+x;cond=[c.neg(T(s,x)),T(s,x+1)]
            c.add(*cond,c.neg(D(a)))
            for j in rads:
                if s>>j&1:continue
                u=s|(1<<j)
                for F,vals in eval_tree(a,j):
                    post=T(u,F-L[u])
                    if post is True:continue
                    c.add(*cond,post,*[(-c.bit(q) if v else c.bit(q)) for q,v in vals])
            for g,(v,kind) in group_list:
                if kind=='single' or s&g:continue
                u=s|g
                c.add(*cond,T(u,x+v))
                if kind=='square':
                    k=g.bit_count();b=a+k*k
                    c.add(*cond,D(b),T(u,x+k))
                elif kind=='dyadic':
                    c.add(*cond,c.neg(D(a+1)),T(u,x+v+1))
    c.finish();return c,L,lo,hi


def main():
    ap=argparse.ArgumentParser();ap.add_argument('H',type=int);ap.add_argument('--mass',type=int);ap.add_argument('--base',type=int,default=10);ap.add_argument('--cadical',default='cadical');ap.add_argument('--lean');ap.add_argument('--checker',default='CheckTerminalLRAT.lean');ap.add_argument('--out',type=Path,required=True);ap.add_argument('--timeout',type=int,default=1200);ap.add_argument('--generate-only',action='store_true');args=ap.parse_args()
    H=args.H;S=args.mass or H*H;t=time.time();c,L,lo,hi=gen_square(H,S,args.base);p=args.out;p.parent.mkdir(parents=True,exist_ok=True);c.save(p)
    out=dict(H=H,S=S,base=args.base,variables=c.n,clauses=len(c.cls),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),generate_seconds=round(time.time()-t,2));print(json.dumps(out),flush=True)
    if args.generate_only:return
    proof=p.with_suffix('.lrat');cmd=[args.cadical,'-q']+(['--lrat',str(p),str(proof)] if args.lean else [str(p)])
    try:z=subprocess.run(cmd,capture_output=True,text=True,timeout=args.timeout)
    except subprocess.TimeoutExpired:print('TIMEOUT',flush=True);return
    out['status']={10:'SAT',20:'UNSAT'}.get(z.returncode,z.returncode);out['seconds']=round(time.time()-t,2)
    if z.returncode==10:
        vals={int(x) for l in z.stdout.splitlines() if l.startswith('v ') for x in l[2:].split() if int(x)>0};ds={p for p,v in c.d.items() if v in vals};reach,order=replay(list(range(H)),ds);assert reach<S,(reach,S);out.update(reach=reach,missing=sorted(ds),order=order)
    elif z.returncode==20 and args.lean:
        v=subprocess.run([args.lean,'--run',args.checker,str(p),str(proof)],capture_output=True,text=True,timeout=args.timeout);out['lean']='PASS' if v.returncode==0 and 'accepted UNSAT certificate' in v.stdout else 'FAIL';m=re.search(r'LRAT actions: (\d+)',v.stdout);out['actions']=int(m[1]) if m else None
    print(json.dumps(out),flush=True)

if __name__=='__main__':main()
