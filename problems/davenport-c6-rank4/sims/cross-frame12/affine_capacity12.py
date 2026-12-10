#!/usr/bin/env python3
"""Exact A12 affine endpoint classification and good-cubic capacity census.

Usage: python affine_capacity12.py rank4_all_nobasis.tsv [--edges split.tsv]
Without --edges, compile a temporary Joint14.cpp with successful splits emitted.
Requires Python 3, NumPy, and (for replay) GNU C++17. No floating point arithmetic.
"""
import argparse
import collections
import functools
import itertools
import pathlib
import subprocess
import tempfile
import numpy as np

D = np.arange(625, dtype=np.int64)[:, None] // [1, 5, 25, 125] % 5
D3 = np.arange(125, dtype=np.int64)[:, None] // [1, 5, 25] % 5
PACK = np.array([1, 5, 25, 125])
INV = np.array([0, 1, 3, 2, 4])
RAY = (D * INV[D[np.arange(625), np.argmax(D != 0, axis=1)]][:, None] % 5) @ PACK
H = D[np.unique(RAY)[1:]]
HV = H @ D.T % 5
GOOD = np.array([t for t in itertools.combinations(range(12), 3)
                 if t[0]//4 == t[1]//4 == t[2]//4 or
                 (t[0]+4) ^ (t[1]+4) ^ (t[2]+4) == 0])
assert len(H) == 156 and len(GOOD) == 28
IJ = list(itertools.combinations_with_replacement(range(4), 2))
MON = np.array([a for a in itertools.product(range(4), repeat=4) if sum(a) in (1, 3)])
MASK = np.array([[(m>>j)&1 for j in range(12)] for m in range(4096)
                 if functools.reduce(int.__xor__, [j+4 for j in range(12) if m>>j&1], 0)==0])
assert MON.shape == (24,4) and MASK.shape == (256,12)
RHS = np.zeros(256, dtype=np.int64); RHS[0] = 1; RHS[-1] = 4
EV = np.prod(D[:,None,:] ** MON[None,:,:], axis=2) % 5


def batch_consistent(A, b):
    """Independent exact F5 systems, A shape (number, rows, columns)."""
    A = np.concatenate([A, np.broadcast_to(b,A.shape[:2])[...,None]],axis=-1).copy()%5
    n,m,k = A.shape; k -= 1
    idx = np.arange(n); r = np.zeros(n,dtype=int)
    for j in range(k):
        cand = (A[:,:,j]!=0)&(np.arange(m)[None,:]>=r[:,None])
        has = cand.any(axis=1); z = idx[has]; a = np.argmax(cand,axis=1)[has]; rr = r[has]
        t = A[z,rr].copy(); A[z,rr] = A[z,a]; A[z,a] = t
        p = A[z,rr]*INV[A[z,rr,j]][:,None]%5
        coeff = A[z,:,j].copy(); coeff[np.arange(len(z)),rr] = 0
        A[z] = (A[z]-coeff[...,None]*p[:,None,:])%5; A[z,rr] = p; r[has] += 1
    return ~np.any((np.arange(m)[None,:]>=r[:,None])&(A[:,:,-1]!=0),axis=1)


def scores(y):
    a,b,c = D[y[GOOD]].transpose(1,0,2)
    l,m,n = HV[:,y[GOOD]].transpose(2,0,1)
    def B(a,b):
        return np.array([a[:,i]*b[:,j]+(a[:,j]*b[:,i] if i!=j else 0) for i,j in IJ]).T%5
    A1 = l[...,None]*B(b,c)[None]+m[...,None]*B(a,c)[None]+n[...,None]*B(a,b)[None]
    A2 = (l*m)[...,None]*c[None]+(l*n)[...,None]*b[None]+(m*n)[...,None]*a[None]
    A3 = (l*m*n)[...,None]
    s1,s2,s3 = [batch_consistent(A,1) for A in (A1,A2,A3)]
    assert np.all(~s3|s2) and np.all(~s2|s1)
    s = s1.astype(int)+s2.astype(int)+s3.astype(int)
    old = 1+np.max((l==0).astype(int)+(m==0)+(n==0),axis=1)
    new = 4-s; assert np.all(new>=old)
    return int(new.sum()),int(old.sum())


def affine(A):
    """RREF and a particular solution, homogeneous nullspace; last column RHS."""
    A = A.copy()%5; r=0; piv=[]; n=A.shape[1]-1
    for j in range(n):
        nonzero=np.flatnonzero(A[r:,j])
        if not len(nonzero): continue
        i=r+nonzero[0]; A[[r,i]]=A[[i,r]]; A[r]=A[r]*INV[A[r,j]]%5
        coeff=A[:,j].copy(); coeff[r]=0; A=(A-coeff[:,None]*A[r])%5
        piv.append(j); r+=1
        if r==len(A): break
    assert not np.any(A[r:,-1])
    base=np.zeros(n,dtype=int); base[piv]=A[:r,-1]
    free=[j for j in range(n) if j not in piv]; null=np.zeros((len(free),n),dtype=int)
    for i,j in enumerate(free): null[i,j]=1; null[i,piv]=-A[:r,j]%5
    return base,null


def forces_double_zero(y,k):
    points=((3-MASK)@D[y]%5)@PACK
    base,null=affine(np.column_stack([EV[points],RHS]))
    grad=[]
    for j in range(4):
        m=MON-np.eye(4,dtype=int)[j]
        grad.append(np.prod(k[None,:]**np.maximum(m,0),axis=1)*MON[:,j]*(MON.sum(axis=1)==3)%5)
    grad=np.array(grad)
    return not np.any(grad@base%5) and not np.any(grad@null.T%5)


PERMS=[]
for rows in itertools.permutations(range(3)):
    for s in itertools.permutations(range(1,4)):
        mat=(0,)+s
        for a in range(4):
            for b in range(4):
                shifts=[a,b,a^b]
                PERMS.append(tuple(4*r+(mat[i]^shifts[j]) for j,r in enumerate(rows) for i in range(4)))
assert len(set(PERMS))==576
PERMS=np.array(PERMS)


@functools.lru_cache(None)
def canonical3(v):
    W=D3[np.array(v)[PERMS]]; first=W[:,0]
    i1=np.argmax(~np.all((first[:,None,None,:]*W[:,:,:,None]-first[:,None,:,None]*W[:,:,None,:])%5==0,axis=(2,3)),axis=1)
    second=W[np.arange(576),i1]
    c=np.cross(first,second)%5; det=np.einsum('ij,ikj->ik',c,W)%5
    i2=np.argmax(det!=0,axis=1); third=W[np.arange(576),i2]; d=det[np.arange(576),i2]
    assert np.all(d!=0)
    coords=np.stack([np.einsum('ij,ikj->ik',np.cross(second,third),W),
                     np.einsum('ij,ikj->ik',np.cross(third,first),W),
                     np.einsum('ij,ikj->ik',c,W)],axis=-1)*INV[d,None,None]%5
    cand=coords@np.array([1,5,25]); return tuple(map(int,cand[np.lexsort(cand[:,::-1].T)[0]]))


def replay_edges(labels):
    here=pathlib.Path(__file__).resolve().parent
    src=(here/'Joint14.cpp').read_text()
    marker='if(ok){yes=true;res.splits++;}'
    assert src.count(marker)==1
    src=src.replace(marker,'if(ok){yes=true;res.splits++;cout<<"edge "<<g<<" "<<u<<" "<<v<<"\\n";}')
    with tempfile.TemporaryDirectory() as td:
        path=pathlib.Path(td)/'emit.cpp'; exe=pathlib.Path(td)/'emit'; path.write_text(src)
        subprocess.run(['g++','-std=c++17','-O3','-I',str(here),str(path),'-o',str(exe)],check=True)
        with subprocess.Popen([str(exe),str(labels),'--domains-only'],stdout=subprocess.PIPE,text=True) as proc:
            case=0; pending=[]
            for line in proc.stdout:
                x=line.split()
                if x[0]=='edge': pending.append(tuple(map(int,x[1:])))
                else:
                    assert x[0]=='case' and int(x[1])==case and int(x[11])==len(pending)
                    for g,u,v in pending: yield case,g,u,v
                    pending=[];case+=1
            assert not pending and proc.wait()==0 and case==1132


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('labels',type=pathlib.Path); parser.add_argument('--edges',type=pathlib.Path)
    args=parser.parse_args(); Y=np.loadtxt(args.labels,dtype=int); assert Y.shape==(1132,12)
    rows=np.loadtxt(args.edges,dtype=int) if args.edges else replay_edges(args.labels.resolve())
    E=collections.defaultdict(list); count=0
    for i,g,u,v in rows: E[int(i)].append((int(g),int(u),int(v)));count+=1
    assert count==137168
    dev=collections.Counter(); classes=collections.Counter(); scorehist=collections.Counter(); equalhist=collections.Counter(); doubles=collections.Counter(); reg=0
    for i,y in enumerate(Y):
        es=E[i]; vertices=[set() for _ in range(12)]; diffs=set()
        for g,u,v in es:
            vertices[g].update((u,v))
            for x in (u,v):
                r=RAY[((D[x]-D[y[g]])%5)@PACK]
                if r: diffs.add(int(r))
        dev[len(diffs)]+=1
        if len(diffs)==1:
            k=D[next(iter(diffs))]; j=np.flatnonzero(k)[0]
            proj=(D-D[:,j,None]*k[None,:])%5
            pr=proj[:,[a for a in range(4) if a!=j]]@np.array([1,5,25]); py=pr[y]
            # Regular means every type allows all five endpoints of its coset or just the singleton,
            # and every possible unordered pair of its allowed endpoints passes the quartic test.
            regular=all(len(s) in (1,5) and (len(s)!=1 or s=={int(y[g])}) for g,s in enumerate(vertices))
            if regular:
                assert len(es)==sum(len(s)*(len(s)+1)//2 for s in vertices)
                assert all(len({int(pr[x]) for x in s})==1 and next(iter(s)) in range(625) for s in vertices)
                reg+=1; key=canonical3(tuple(map(int,py))); classes[key]+=1
                if forces_double_zero(y,k): doubles[key]+=1
        s,old=scores(y); assert s>old
        st=sum(len(set(y[j:j+4]))==2 for j in (0,4,8))
        scorehist[s]+=1; equalhist[st,max(0,(s-325+99)//100)]+=1
    print('endpoint splits',count,'deviation-ray histogram',dict(sorted(dev.items())))
    print('regular',reg,'quotient keys/counts/double contractions',[(k,v,doubles[k]) for k,v in sorted(classes.items())])
    print('score min/max',min(scorehist),max(scorehist),'sum=624',scorehist[624], 'equal-pair lower bounds',dict(sorted(equalhist.items())))
    assert dev=={0:13,1:1106,2:11,4:2}
    assert reg==1105 and sorted(classes.values())==[226,352,527]
    assert sum(doubles.values())==1059 and min(scorehist)==511 and max(scorehist)==624 and scorehist[624]==710
    assert equalhist=={(0,3):710,(1,3):256,(2,3):144,(3,3):16,(3,2):6}
    print('PASS')

if __name__=='__main__': main()
