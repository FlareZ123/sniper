#!/usr/bin/env python3
"""Reproducible discovery and exact verification for conditional block rows."""
from averaged_block_agent43 import model,exact_bound,dual_feasible,primal,write_sep_input,add_triples
import argparse,subprocess,tempfile
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix,vstack

def add_mixed(M,b,L,A,s,r,x,exe):
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'input';q=Path(d)/'output';write_sep_input(p,r,L,A,None,s,x)
        with p.open() as f,q.open('w') as g:subprocess.run([str(exe)],stdin=f,stdout=g,check=True)
        return read_mixed(M,b,q)

def read_mixed(M,b,q):
    rr=[];cc=[];vv=[];bb=[]
    for line in Path(q).read_text().splitlines():
        a=list(map(int,line.split()));rhs,k=a[:2];assert rhs>=0 and len(a)==2+2*k
        j=len(bb);bb.append(rhs)
        for i in range(k):
            v,c=a[2+2*i:4+2*i];assert 0<=v<M.shape[1] and c>0;rr.append(j);cc.append(v);vv.append(c)
    if not bb:return M,b
    R=coo_matrix((np.array(vv,dtype=np.int64),(rr,cc)),shape=(len(bb),M.shape[1])).tocsr()
    return vstack([M,R],format='csr'),np.concatenate([b,np.array(bb,dtype=np.int64)])

def main():
    p=argparse.ArgumentParser();p.add_argument('rank',type=int);p.add_argument('--block',type=int,default=2);p.add_argument('--k',type=int,default=3);p.add_argument('--separator',type=Path,required=True);p.add_argument('--ordinary',type=Path);p.add_argument('--initial',type=Path);p.add_argument('--cert',type=Path,default=Path('certificate.npz'));p.add_argument('--verify',action='store_true');p.add_argument('--rounds',type=int,default=3);p.add_argument('--limit',type=float,default=240);p.add_argument('--margin',type=float,default=.0001);p.add_argument('--direct-dual',action='store_true');a=p.parse_args()
    r=a.rank;L,A,W,s,M,b=model(r,a.k,2,a.block);print('types',len(A),'rows',len(b),'objective weight',sum(map(int,W)),'target',sum(map(int,W[:s])),flush=True)
    if a.verify:
        f=np.load(a.cert,allow_pickle=False);seeds=f['seeds']
        for x in seeds:
            M,b=add_mixed(M,b,L,A,s,r,x,a.separator.resolve())
            if a.ordinary:M,b=add_triples(M,b,L,A,s,r,x,a.ordinary.resolve())
        cost,ok=exact_bound(M,b,W,f['y'],int(f['D']),s);assert ok;return
    seeds=[]
    if a.initial:x=np.load(a.initial,allow_pickle=False)['x']
    else:
        x,y0=primal(M,b,W,limit=a.limit);np.savez_compressed(a.cert.with_suffix('.initial.npz'),x=x,y=y0)
    for i in range(a.rounds):
        print('round',i,flush=True);seeds.append(x.copy())
        M,b=add_mixed(M,b,L,A,s,r,x,a.separator.resolve())
        if a.ordinary:M,b=add_triples(M,b,L,A,s,r,x,a.ordinary.resolve())
        print('rows',len(b),'nonzeros',M.nnz,flush=True)
        if a.direct_dual or i==a.rounds-1:
            cert=dual_feasible(M,b,W,s,margin=a.margin,normalize=True,cost_one=False,limit=a.limit)
            if cert is not None:
                D,y=cert;np.savez_compressed(a.cert,seeds=np.array(seeds),D=D,y=y);print('CERTIFIED',a.cert,flush=True);return
        x,y0=primal(M,b,W,limit=a.limit,presolve=False);D=10**8;y=np.rint(y0*D).astype(np.int64);cost,ok=exact_bound(M,b,W,y,D,s)
        if ok:np.savez_compressed(a.cert,seeds=np.array(seeds),D=D,y=y);return
        np.savez_compressed(a.cert.with_suffix('.partial.npz'),seeds=np.array(seeds),D=D,y=y,x=x)
    raise SystemExit('Exact tightness not certified')
if __name__=='__main__':main()
