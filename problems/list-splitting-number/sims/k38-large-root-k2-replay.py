"""Exact K3,8 (6,2)-splitting replay for a large-side root.
NumPy >= 2.0; tested with 2.3.5. Fixed seed proposes rows; acceptance is exact."""
import importlib.util
import itertools as it
import sys,time
from pathlib import Path
import numpy as np
spec=importlib.util.spec_from_file_location('small',Path(__file__).with_name('k38-small-root-k2-replay.py'))
small=importlib.util.module_from_spec(spec);spec.loader.exec_module(small)
partitions,leaves=small.partitions,small.leaves

PERMS=[]
for p in it.permutations(range(3)):
    PERMS.append(tuple(sum(((t>>i)&1)<<p[i] for i in range(3)) for t in range(8)))
def root_canonical(t):
    return tuple(x for pair in sorted(tuple(sorted(t[i:i+2])) for i in (0,2,4)) for x in pair)
def outside_profiles(a,b,c):
    for x7 in range(min(a,b,c)+1):
        for x3 in range(min(a,b)-x7+1):
            for x5 in range(min(a-x7-x3,c-x7)+1):
                for x6 in range(min(b-x7-x3,c-x7-x5)+1):
                    yield (0,a-x7-x3-x5,b-x7-x3-x6,x3,c-x7-x5-x6,x5,x6,x7)
def all_profiles():
    pair=list(it.combinations_with_replacement(range(8),2))
    for pp in it.combinations_with_replacement(pair,3):
        t=sum(pp,())
        transforms=[(root_canonical(tuple(p[x] for x in t)),p) for p in PERMS]
        if any(tt<t for tt,p in transforms):continue
        sym=[p for tt,p in transforms if tt==t]
        rs=[6-sum(bool(x&(1<<i)) for x in t) for i in range(3)]
        for count in outside_profiles(*rs):
            if any(tuple(count[p[i]] for i in range(8))<count for p in sym):continue
            yield t,count
def make(t,ct):
    types=list(t)
    for i in range(1,8):types += [i]*ct[i]
    U=[i for i,x in enumerate(types) if x]
    root=tuple(sum(1<<j for j,i in enumerate(U) if i//2==l) for l in range(3))
    rows=tuple(tuple(j for j,i in enumerate(U) if types[i]&(1<<r)) for r in range(3))
    assert all(len(r)==6 for r in rows)
    return (*rows,len(U)),root
def sample_masks(rows,root,num,rng):
    A=[]
    for r in rows[:3]:
        p=partitions(r);p=p[np.all((p&np.array(root,dtype=np.uint32))==0,axis=1)]
        assert len(p)>0
        A.append(p)
    n=np.prod([len(x) for x in A])
    if n<=num:
        M=(A[0][:,None,None,:]|A[1][None,:,None,:]|A[2][None,None,:,:]).reshape(-1,3)
    else:
        M=A[0][rng.integers(len(A[0]),size=num)]|A[1][rng.integers(len(A[1]),size=num)]|A[2][rng.integers(len(A[2]),size=num)]
    return np.unique(M,axis=0)
def hall_parts(M):
    return ((M,4),(np.stack((M[:,0]&M[:,1],M[:,0]&M[:,2],M[:,1]&M[:,2]),axis=1),2),((M[:,0]&M[:,1]&M[:,2])[:,None],0))
def universal(M):
    return np.any(np.logical_and.reduce([np.all(np.bitwise_count(P)<=h,axis=1) for P,h in hall_parts(M)]))
def matrix(M,L):
    out=np.zeros((len(M),len(L)),dtype=bool)
    for P,h in hall_parts(M):
        for j in range(P.shape[1]):
            v=P[:,j];idx=np.flatnonzero(np.bitwise_count(v)>h)
            if len(idx):out[idx]|=np.bitwise_count(v[idx,None]&L[None,:])>h
    return out
def dual(B):
    bad=B.sum(axis=1)
    for th in np.unique(bad)[:12]:
        sel=B[bad<=th];m=len(sel);q=int(sel.sum(axis=0).max())
        if m>7*q:return (m,q)
        if m<8:continue
        rows=np.packbits(sel,axis=1)
        vals=[int.from_bytes(x.tobytes(),'little') for x in rows]
        u=0;cnt=0
        for v in vals:
            if not v&u:u|=v;cnt+=1
            if cnt>=8:return (cnt,1)
    return None
def run(lo,hi):
    ps=list(all_profiles());assert len(ps)==47937
    assert 0<=lo<=hi<=len(ps)
    print('profiles',len(ps),'range',lo,hi,flush=True)
    counts={'universal':0,'dual':0};st=time.monotonic()
    for i in range(lo,hi):
        t,ct=ps[i];rows,root=make(t,ct)
        for num in (256,1024,4096):
            M=sample_masks(rows,root,num,np.random.default_rng(i+91371))
            if universal(M):
                res='universal';break
            L=leaves(rows[-1]);B=matrix(M,L);d=dual(B)
            if d:
                assert d[0]>7*d[1]
                res='dual';break
        else:raise AssertionError(('unproved profile',i,t,ct))
        counts[res]+=1
        if i%1000==0:
            print('progress',i,counts,'seconds',round(time.monotonic()-st,1),flush=True)
    assert sum(counts.values())==hi-lo
    if lo==0 and hi==47937 and np.__version__=='2.3.5':
        assert counts=={'universal':24694,'dual':23243},counts
    print('FINAL',lo,hi,counts,'seconds',round(time.monotonic()-st,1),flush=True)
if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 0,int(sys.argv[2]) if len(sys.argv)>2 else 47937)
