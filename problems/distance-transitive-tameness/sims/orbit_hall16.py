"""Exact rank-three matching by endpoint-stabilizer orbit flow.
Random Schreier sampling discovers subgroups, not probabilistic certificates.
The published ATLAS rank-three property identifies the graph. Every flow checked.
"""
import argparse,gzip,hashlib,json,re
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix,csr_matrix
from scipy.sparse.csgraph import connected_components,maximum_flow

def read_perm(path,n):
    raw=Path(path).read_bytes();data=gzip.decompress(raw) if raw[:2]==b'\x1f\x8b' else raw
    s=data.decode('ascii').strip()
    if 'PermList' in s:
        s=re.search(r'PermList\s*\(\s*\[([^]]*)\]\s*\)',s,re.S).group(1)
    else:
        lines=s.splitlines()
        if lines[0].lower().startswith('permutation'):s=' '.join(lines[1:])
    v=np.array([int(t) for t in re.findall(r'\d+',s)],dtype=np.int32)
    if len(v)==n+4 and tuple(v[:4])==(12,1,n,1):v=v[4:]
    if len(v)!=n:raise ValueError(f'{path}: expected {n} images, got {len(v)}')
    if v.min()==1:v-=1
    assert np.array_equal(np.sort(v),np.arange(n)),path
    return v,hashlib.sha256(raw).hexdigest()

def tree(gens,root):
    n=len(gens[0]);par=np.full(n,-1,np.int32);which=np.full(n,-1,np.int16)
    par[root]=root;q=[root]
    for u in q:
        for i,g in enumerate(gens):
            v=int(g[u])
            if par[v]<0:par[v]=u;which[v]=i;q.append(v)
    return par,which,q

def trans(gens,par,which,root,v):
    word=[]
    while v!=root:
        assert par[v]>=0
        word.append(which[v]);v=int(par[v])
    p=np.arange(len(par),dtype=np.int32)
    for i in reversed(word):p=gens[i][p]
    return p

def stabilizer_samples(gens,root,rng,count):
    par,which,orb=tree(gens,root);n=len(par);out=[]
    out.extend(g for g in gens if g[root]==root)
    for _ in range(count):
        u=orb[int(rng.integers(len(orb)))];g=gens[int(rng.integers(len(gens)))];v=int(g[u])
        a=trans(gens,par,which,root,u);b=trans(gens,par,which,root,v)
        bi=np.empty(n,np.int32);bi[b]=np.arange(n,dtype=np.int32)
        s=bi[g[a]];assert s[root]==root
        if np.any(s!=np.arange(n)):out.append(s)
    return out,orb

def orbit_labels(gens,vertices):
    vertices=np.array(vertices,np.int32);n=len(gens[0]);m=len(vertices)
    idx=np.full(n,-1,np.int32);idx[vertices]=np.arange(m,dtype=np.int32)
    rows=np.tile(np.arange(m,dtype=np.int32),len(gens))
    cols=np.concatenate([idx[g[vertices]] for g in gens]);assert cols.min()>=0
    _,lab=connected_components(coo_matrix((np.ones(len(rows),np.int8),(rows,cols)),shape=(m,m)).tocsr(),directed=False)
    return lab

def block_flow(supply,demand,allowed):
    a,b=len(supply),len(demand);m=int(sum(supply));assert sum(demand)==m
    z=a+b+2;t=z-1;I=[];J=[];V=[]
    def add(i,j,v):I.append(i);J.append(j);V.append(int(v))
    for i,v in enumerate(supply):add(0,1+i,v)
    for j,v in enumerate(demand):add(1+a+j,t,v)
    for i,j in zip(*np.nonzero(allowed)):add(1+i,1+a+j,m)
    M=csr_matrix((V,(I,J)),shape=(z,z),dtype=np.int64)
    F=maximum_flow(M,0,t)
    if F.flow_value!=m:return {'value':int(F.flow_value),'required':m}
    f=F.flow[1:1+a,1+a:1+a+b].toarray()
    assert (f>=0).all() and (f[~allowed]==0).all()
    assert np.array_equal(f.sum(axis=1),supply) and np.array_equal(f.sum(axis=0),demand)
    return {'value':m,'required':m,'nonzero':[[int(i),int(j),int(f[i,j])] for i,j in zip(*np.nonzero(f))]}

def verify_rank3(gens,params,seed=16,nsamples=32):
    n,k,l,mu=params;rng=np.random.default_rng(seed);root=0
    par,which,orb=tree(gens,root);assert len(orb)==n
    H,_=stabilizer_samples(gens,root,rng,nsamples)
    assert all(g[root]==root for g in H)
    lab=orbit_labels(H,np.arange(n));sizes=np.bincount(lab)
    assert sorted(sizes.tolist())==sorted([1,k,n-k-1]),sizes.tolist()
    N0=np.flatnonzero(lab==np.flatnonzero(sizes==k)[0]);assert len(N0)==k and root not in N0
    def N(v):return trans(gens,par,which,root,int(v))[N0]
    t=int(N0[0]);assert root in N(t)
    R=[]
    for e in [1,0]:
        t=int(N0[0]) if e else int(np.flatnonzero((lab!=lab[root])&(lab!=lab[N0[0]]))[0])
        Nt=N(t);assert (root in Nt)==bool(e)
        C=np.intersect1d(N0,Nt);assert len(C)==(l if e else mu)
        X=np.setdiff1d(N0,np.append(Nt,t));Y=np.setdiff1d(Nt,np.append(N0,root))
        m=k-l-1 if e else k-mu;assert len(X)==len(Y)==m
        K,_=stabilizer_samples(H,t,rng,nsamples)
        assert all(g[root]==root and g[t]==t for g in K)
        lx=orbit_labels(K,X);ly=orbit_labels(K,Y);sx=np.bincount(lx);sy=np.bincount(ly)
        if len(sx)*len(sy)>10_000_000:raise ValueError('sampled subgroup too small, increase nsamples')
        A=np.full(n,-1,np.int32);B=A.copy();A[X]=lx;B[Y]=ly
        ix=np.unique(lx,return_index=True)[1];iy=np.unique(ly,return_index=True)[1]
        def counts(labels,neighbors,nblocks):
            v=labels[neighbors];return np.bincount(v[v>=0],minlength=nblocks)
        D=np.array([counts(B,N(X[i]),len(sy)) for i in ix])
        E=np.array([counts(A,N(Y[j]),len(sx)) for j in iy])
        assert np.array_equal(D*sx[:,None],(E*sy[:,None]).T)
        assert (D>=0).all() and (D<=sy[None,:]).all()
        out={'e':e,'endpoint':t,'m':m,'orbit_sizes_x':sx.tolist(),'orbit_sizes_y':sy.tolist(),
             'degrees':D.tolist(),'reverse_degrees':E.tolist(),
             'cross_minmax':[int(min(D.sum(1).min(),E.sum(1).min())),int(max(D.sum(1).max(),E.sum(1).max()))],
             'original':block_flow(sx,sy,D>0),'complement':block_flow(sx,sy,D<sy[None,:])}
        R.append(out)
        print(f'n={n} e={e} orbit cells {len(sx)}x{len(sy)} degree range {out["cross_minmax"]} flows {out["original"]["value"]}/{m}, {out["complement"]["value"]}/{m}',flush=True)
    return {'params':params,'seed':seed,'nsamples':nsamples,'suborbit_sizes':sizes.tolist(),'relations':R}

def test():
    from itertools import combinations
    v=[1+sum(1<<j for j in c) for c in combinations(range(1,8),3)];idx={x:i for i,x in enumerate(v)}
    def ind(p):
        out=[]
        for a in v:
            b=sum(1<<p[j] for j in range(8) if a>>j&1);out.append(idx[b if b&1 else 255^b])
        return np.array(out,np.int32)
    return verify_rank3([ind([1,0,2,3,4,5,6,7]),ind(list(range(1,8))+[0])],(35,16,6,8))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--params',nargs=4,type=int);p.add_argument('--perms',nargs=2);p.add_argument('--samples',type=int,default=32);p.add_argument('--output');p.add_argument('--test',action='store_true');args=p.parse_args()
    if args.test:r=test()
    else:
        g,h=zip(*(read_perm(f,args.params[0]) for f in args.perms));r=verify_rank3(g,args.params,nsamples=args.samples);r['source_sha256']=list(h)
    if args.output:Path(args.output).write_text(json.dumps(r,indent=2)+'\n')
    if not all(q[k]['value']==q['m'] for q in r['relations'] for k in ['original','complement']):raise SystemExit(2)
