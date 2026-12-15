#!/usr/bin/env python3
"""Sparse diagonal-scaled primal-dual hybrid-gradient search, with exact integer replay."""
import argparse,json,pathlib,time,subprocess,ctypes
import numpy as np
import scipy.sparse as sp
from parity_lp36 import read_matrix
from parity_orderflow32 import Oracle

# All discovery arithmetic is floating point; all stated loss bounds are exact.
class Steps:
    def __init__(self,path,threads):
        self.lib=ctypes.CDLL(str(pathlib.Path(path).resolve()));self.f=self.lib.pdhg_steps32
        P=ctypes.c_void_p
        self.f.argtypes=[ctypes.c_int]*4+[P]*10+[ctypes.c_double]+[P]*5;self.f.restype=None;self.threads=threads
    def run(self,A,AT,tau,sig,obj,hi,eta,z,w,zb,az,aw,steps):
        arrays=[A.indptr,A.indices,A.data,AT.indptr,AT.indices,AT.data,tau,sig,obj,hi,z,w,zb,az,aw]
        assert all(a.flags.c_contiguous for a in arrays) and all(a.dtype==np.int32 for a in [A.indptr,A.indices,AT.indptr,AT.indices])
        p=[ctypes.c_void_p(a.ctypes.data) for a in arrays]
        self.f(A.shape[0],A.shape[1],steps,self.threads,*p[:10],eta,*p[10:])

def solve(args):
    wd=pathlib.Path(args.dir);wd.mkdir(exist_ok=True,parents=True)
    manifest=[];mats=[]
    def gen(mode,sf,tries,seed,name):
        path=wd/name
        if not path.exists():subprocess.run([args.gen,str(args.rank),mode,str(wd/sf),str(tries),str(seed),str(path)],check=True)
        c,A=read_matrix(path);manifest.append((mode,sf,tries,seed,name));mats.append(A);return c,A
    c,A=gen('base','-',0,0,'base.bin');o=Oracle(c,A,wd,args.flow)
    np.zeros(len(c),dtype='<i8').tofile(wd/'seed0.bin')
    for i in range(args.initial):
        c2,_=gen('init','seed0.bin',args.tries,57+i*9871,f'rows0_{i}.bin');assert np.array_equal(c,c2)
    c=c.astype(np.int64);D=args.scale;best=None
    x=np.zeros(len(c),dtype=np.float64);y=np.zeros(0,dtype=np.float64)
    fast=Steps(args.core,args.threads) if args.core else None
    for rd in range(args.rounds):
        Ai=sp.vstack(mats,format='csr');N,V=Ai.shape
        A=Ai.astype(np.float64);A.sort_indices();A.sum_duplicates()
        row_norm=np.maximum(1,np.asarray(abs(Ai).sum(axis=1)).ravel()).astype(np.int64)
        # Equilibrate matrix via l2 Ruiz iterations; then diagonal l1 steps.
        rs=np.ones(N);cs=np.ones(V)
        for k in range(5):
            v=np.sqrt(np.maximum(np.asarray(A.multiply(A).sum(axis=1)).ravel(),1e-16));d=1/np.sqrt(v);A.data*=np.repeat(d,np.diff(A.indptr));rs*=d
            v=np.sqrt(np.maximum(np.asarray(A.multiply(A).sum(axis=0)).ravel(),1e-16));d=1/np.sqrt(v);A.data*=d[A.indices];cs*=d
        AT=A.T.tocsr();tau=.99/np.maximum(np.asarray(abs(AT).sum(axis=1)).ravel(),1e-16);sig=.99/np.maximum(np.asarray(abs(A).sum(axis=1)).ravel(),1e-16)
        # Work in transformed primal z = x/cs and dual w = y/rs.
        obj=c*cs;z=x/cs;w=np.zeros(N);w[:len(y)]=y/rs[:len(y)]
        zbar=z.copy();lo=np.zeros(V);hi=1/cs
        eta=args.eta*np.sqrt(max(1.,np.linalg.norm(obj))/max(1.,np.linalg.norm(hi)))
        print('PDHG',rd,N,V,A.nnz,'eta',eta,'tau range',tau.min(),tau.max(),'sig',sig.min(),sig.max(),flush=True)
        avgz=np.zeros(V);avgw=np.zeros(N);count=0;z0=z.copy();w0=w.copy();start=time.monotonic()
        assert args.iters%args.report==0
        for it in range(args.report,args.iters+1,args.report):
            if fast:fast.run(A,AT,tau,sig,obj,hi,eta,z,w,zbar,avgz,avgw,args.report)
            else:
                for _ in range(args.report):
                    wn=np.maximum(0,w+eta*sig*(A@zbar));zn=np.clip(z-tau/eta*(obj+AT@wn),lo,hi);zbar=2*zn-z;z=zn;w=wn
                    avgz+=z;avgw+=w
            count+=args.report
            candidates=[('last',z,w),('avg',avgz/count,avgw/count)];merit=np.inf;champ=None
            for label,zz,ww in candidates:
                xx=zz*cs;yy=ww*rs
                b=c+Ai.T@yy;rawloss=-np.minimum(0,b).sum();vi=Ai@xx;pr=c@xx
                normv=np.linalg.norm(np.maximum(0,vi)/row_norm)
                metric=rawloss+pr+normv*np.linalg.norm(c)/np.sqrt(V)
                assert np.all(np.isfinite(yy)) and np.all(yy>=0)
                assert np.max(yy)*D<2**60
                lam=np.maximum(0,np.rint(yy*D)).astype(np.int64)
                assert np.all(lam>=0)
                assert D*sum(abs(int(z)) for z in c)+sum(int(v)*int(n) for v,n in zip(lam,row_norm))<2**60
                coef=c*D+Ai.T.astype(np.int64)@lam;loss,cut=o.solve(coef)
                print('STEP',rd,it,label,'pr',round(pr,4),'vi',round(normv,6),'rawloss',round(rawloss,4),'exact loss',loss/D,'eta',eta,'sec',round(time.monotonic()-start,1),flush=True)
                if best is None or loss<best:
                    best=loss;np.save(wd/'pdhg-best-lam.npy',lam);np.save(wd/'pdhg-best-x.npy',xx);(wd/'pdhg-best.json').write_text(json.dumps({'rank':args.rank,'D':D,'loss':loss,'manifest':manifest},separators=(',',':')));print('BEST',best/D,flush=True)
                if metric<merit:merit=metric;champ=(zz.copy(),ww.copy())
                if loss==0:o.close();return
            # Restart from the better gap iterate; retain nonnegative dual.
            if it%(args.report*args.restart)==0:
                z,w=champ;zbar=z.copy();avgz.fill(0);avgw.fill(0);count=0
                dz=np.linalg.norm((z-z0)/np.sqrt(tau));dw=np.linalg.norm((w-w0)/np.sqrt(sig));target=dw/max(dz,1e-16)
                if dz>1e-12 and dw>1e-12:eta=float(np.clip(np.sqrt(eta*target),eta/3,eta*3))
                z0=z.copy();w0=w.copy()
        x=z*cs;y=w*rs
        # The seed need not be feasible. Every proposed row is checked.
        if rd+1<args.rounds:
            sf=f'pdhg-seed{rd}.bin';np.clip(np.rint(x*10**9),0,10**9).astype('<i8').tofile(wd/sf)
            c2,B=gen('sep',sf,min(args.maxtries,args.tries*2**min(6,rd)),3636+rd*12345,f'pdhg-rows{rd}.bin');assert np.array_equal(c,c2);print('NEW ROWS',B.shape[0],B.nnz,flush=True)
            if not B.shape[0]:break
        del A,AT,Ai
    o.close()

def verify(args):
    wd=pathlib.Path(args.dir);p=json.loads((wd/'pdhg-best.json').read_text());assert p['rank']==args.rank;D=p['D'];assert type(D) is int and D>0
    mats=[];o=None;c0=None
    for mode,sf,tr,no,f in p['manifest']:
        assert mode in ('base','init','sep') and pathlib.Path(sf).name==sf and pathlib.Path(f).name==f
        path=wd/('pdhg-replay-'+f);subprocess.run([args.gen,str(args.rank),mode,str(wd/sf),str(tr),str(no),str(path)],check=True);c,A=read_matrix(path)
        if o is None:o=Oracle(c,A,wd,args.flow);c0=c
        else:assert np.array_equal(c,c0)
        mats.append(A)
    A=sp.vstack(mats,format='csr');lam=np.load(wd/'pdhg-best-lam.npy',allow_pickle=False);assert lam.dtype.kind in 'iu' and lam.shape==(A.shape[0],) and np.all(lam>=0)
    coef=[D*int(v) for v in c0]
    for i in np.flatnonzero(lam):
        z=int(lam[i])
        for j in range(A.indptr[i],A.indptr[i+1]):coef[int(A.indices[j])]+=z*int(A.data[j])
    assert sum(abs(z) for z in coef)<2**60
    loss,cut=o.solve(np.array(coef,dtype='<i8'));assert loss==p['loss'];o.close();print('EXACT PDHG REPLAY',args.rank,'loss',loss,'scale',D,'multipliers',np.count_nonzero(lam))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('rank',type=int);p.add_argument('--gen',default='./parity_caps32');p.add_argument('--flow',default='./parity_orderflow32');p.add_argument('--dir',required=True);p.add_argument('--rounds',type=int,default=5);p.add_argument('--initial',type=int,default=1);p.add_argument('--tries',type=int,default=32);p.add_argument('--maxtries',type=int,default=64);p.add_argument('--iters',type=int,default=3000);p.add_argument('--report',type=int,default=200);p.add_argument('--restart',type=int,default=3);p.add_argument('--eta',type=float,default=1);p.add_argument('--scale',type=int,default=10**8);p.add_argument('--core',default='./parity_pdhg_core32.so');p.add_argument('--threads',type=int,default=3);p.add_argument('--verify',action='store_true');args=p.parse_args();(verify if args.verify else solve)(args)
