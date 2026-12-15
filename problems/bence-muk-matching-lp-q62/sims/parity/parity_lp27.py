#!/usr/bin/env python3
"""Adaptive rank-nine parity-fibre LP with exact asymmetric partial-Hall rows.

The ordinary parity_caps32 generator supplies base/initial rows. On each
separation round, its rows are augmented by Agent27's exact partial and
reverse-residual Hall generators. Discovery is floating point; every retained
dual is replayed with arbitrary-precision integer arithmetic.
"""
import argparse, pathlib, subprocess, struct, time, json
import numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog


def read_matrix(p):
    z=pathlib.Path(p).read_bytes()
    v,n,nnz=struct.unpack_from('<iqq',z);o=20
    assert v>0 and n>=0 and nnz>=0
    c=np.frombuffer(z,dtype='<i4',count=v,offset=o).copy();o+=4*v
    ptr=np.empty(n+1,dtype=np.int32);ptr[0]=0
    idx=np.empty(nnz,dtype=np.int32);val=np.empty(nnz,dtype=np.int32);j=0
    for i in range(n):
        k,=struct.unpack_from('<i',z,o);o+=4
        assert k>0 and j+k<=nnz
        a=np.frombuffer(z,dtype='<i4',count=2*k,offset=o).reshape(k,2);o+=8*k
        assert np.all((0<=a[:,0])&(a[:,0]<v))
        idx[j:j+k]=a[:,0];val[j:j+k]=a[:,1];j+=k;ptr[i+1]=j
    assert o==len(z) and j==nnz
    return c,sp.csr_matrix((val,idx,ptr),shape=(n,v))


def generate(args,mode,seed,tries,number,path):
    path=pathlib.Path(path)
    generators=[('base',args.gen,path)]
    if mode=='sep':
        generators.extend([
            ('partial',args.partial_gen,path.with_name(path.stem+'.partial'+path.suffix)),
            ('weighted-residual',args.residual_gen,path.with_name(path.stem+'.weighted'+path.suffix)),
        ])
    mats=[];objective=None
    for label,exe,out in generators:
        subprocess.run([exe,str(args.r),mode,str(seed),str(tries),str(number),str(out)],check=True)
        c,A=read_matrix(out)
        if objective is None:objective=c
        else:assert np.array_equal(objective,c)
        mats.append(A)
        print('GENERATED',mode,label,A.shape,A.nnz,flush=True)
    return objective,(sp.vstack(mats,format='csr') if len(mats)>1 else mats[0])


def exact(c,A,lam,D):
    assert type(D) is int and D>0 and np.issubdtype(lam.dtype,np.integer)
    assert lam.ndim==1 and len(lam)==A.shape[0]
    coef=[D*int(v) for v in c];nz=0
    for i,y in enumerate(lam):
        y=int(y);assert y>=0
        if y:
            nz+=1
            for j in range(A.indptr[i],A.indptr[i+1]):
                coef[int(A.indices[j])]+=y*int(A.data[j])
    neg=sum(min(0,u) for u in coef)
    return neg,min(coef),nz


def solve(args):
    wd=pathlib.Path(args.dir);wd.mkdir(exist_ok=True,parents=True)
    c,A=generate(args,'base','-',0,0,wd/'base.bin')
    np.zeros(len(c),dtype='<i8').tofile(wd/'seed0.bin')
    manifest=[('base','-',0,0,'base.bin')];mats=[A]
    for i in range(args.initial):
        f=f'rows0_{i}.bin'
        cc,B=generate(args,'init',wd/'seed0.bin',args.tries,57+i*9871,wd/f)
        assert np.array_equal(c,cc);mats.append(B)
        manifest.append(('init','seed0.bin',args.tries,57+i*9871,f))
    A=sp.vstack(mats,format='csr');del mats
    best=None
    for it in range(args.rounds):
        now=time.monotonic();print('SOLVE',it,A.shape,A.nnz,flush=True)
        cf=c.astype(float);cp=cf-args.eps*np.maximum(abs(cf),1)
        res=linprog(cp,A_ub=A,b_ub=np.zeros(A.shape[0]),bounds=(0,1),
                    method=args.method,
                    options={'primal_feasibility_tolerance':1e-8,
                             'dual_feasibility_tolerance':1e-8,
                             'time_limit':args.limit})
        print('ITER',it,res.status,res.message,'time',time.monotonic()-now,flush=True)
        if res.x is None or res.ineqlin.marginals is None:
            print('NO_DUAL_CERTIFICATE',flush=True);break
        print('OBJ',res.fun,float(cf@res.x),flush=True)
        D=10**8
        lam=np.maximum(0,np.rint(-res.ineqlin.marginals*D)).astype(np.int64)
        gap,mi,nz=exact(c,A,lam,D)
        print('EXACT upper loss',-gap,'/',D,'=',-gap/D,'min',mi,'nonzero',nz,flush=True)
        if best is None or gap>best:
            best=gap;np.save(wd/'best-lam.npy',lam)
            (wd/'best.json').write_text(json.dumps(
                {'r':args.r,'D':D,'gap':gap,'manifest':manifest},indent=2))
            print('BEST',-best/D,flush=True)
        if gap>=0:
            print('EXACT_DUAL_NONNEGATIVE',flush=True);break
        x=np.clip(np.rint(res.x*10**9),0,10**9).astype('<i8')
        sf=f'seed{it+1}.bin';x.tofile(wd/sf)
        f=f'rows{it+1}.bin';tries=min(12870,args.tries*(2**min(6,it)))
        cc,B=generate(args,'sep',wd/sf,tries,3636+it*12345,wd/f)
        assert np.array_equal(c,cc)
        manifest.append(('sep',sf,tries,3636+it*12345,f))
        print('ADD',B.shape[0],B.nnz,flush=True)
        if not B.shape[0]:break
        A=sp.vstack((A,B),format='csr');del B


def verify(args):
    wd=pathlib.Path(args.dir)
    m=json.loads((wd/'best.json').read_text());assert m['r']==args.r
    mats=[];c=None
    for mode,sf,tr,no,f in m['manifest']:
        assert mode in ('base','init','sep') and type(tr) is int and type(no) is int
        assert pathlib.Path(sf).name==sf and pathlib.Path(f).name==f
        cc,B=generate(args,mode,wd/sf,tr,no,wd/('replay-'+f))
        assert c is None or np.array_equal(c,cc);c=cc;mats.append(B)
    A=sp.vstack(mats,format='csr')
    lam=np.load(wd/'best-lam.npy',allow_pickle=False)
    assert len(lam)==A.shape[0]
    g,mi,nz=exact(c,A,lam,m['D'])
    assert type(m['gap']) is int and g==m['gap']
    print('EXACT REPLAY',args.r,'gap numerator',g,'scale',m['D'],
          'minimum coefficient',mi,'multipliers',nz,flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('r',type=int)
    p.add_argument('--gen',default='./parity_caps32')
    p.add_argument('--partial-gen',default='./partial27')
    p.add_argument('--residual-gen',default='./weighted_residual27')
    p.add_argument('--dir',required=True)
    p.add_argument('--rounds',type=int,default=3)
    p.add_argument('--tries',type=int,default=8)
    p.add_argument('--initial',type=int,default=1)
    p.add_argument('--eps',type=float,default=1e-6)
    p.add_argument('--method',default='highs-ipm')
    p.add_argument('--limit',type=float,default=120)
    p.add_argument('--verify',action='store_true')
    args=p.parse_args()
    (verify if args.verify else solve)(args)
