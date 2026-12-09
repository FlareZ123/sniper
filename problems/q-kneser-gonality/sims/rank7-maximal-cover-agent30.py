#!/usr/bin/env python3
"""Exact rank-seven three-saturated feasibility with maximal group order 8.
Run the adjacent C++ support proposer with arguments 0 100, redirect stdout
to a text file, then pass that file here. Requires numpy/scipy. Floating
proposals are accepted only by exact integer certificates. No denominator
256 or matching lift claim. Reuses the earlier signed rational solver.
"""
from math import gcd
import sys
import numpy as np
import scipy.sparse as sp
import scipy.linalg as la
from binary_odd_rank7_three_saturated_dyadic_agent30 import signed_solution

def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&16:a^=19
    return z
M=np.array([[mul(a,b) for b in range(16)] for a in range(16)],dtype=np.int16)
I=np.array([0]+[int(np.flatnonzero(M[x]==1)[0]) for x in range(1,16)])

def graph(g):
    def ex(cols):
        ret=[0]
        for c in cols:ret += [v^c for v in ret]
        return np.array(ret,dtype=np.int16)
    f,c,gg,e=ex(g[:4]),ex(g[4:7]),ex(g[7:11]),ex(g[11:])
    return ((np.arange(8)[:,None]<<11)+(np.arange(16)[None,:]<<7)+((c[:,None]^f[None,:])<<3)+(e[:,None]^gg[None,:])).ravel()[1:]

axes=[[6,12,11,5,2,5,14,2,7,1,6,3,2,6],[6,11,12,2,3,1,3,0,3,6,4,5,4,7]]
v=np.arange(16384);x,b,c,d=v>>11,(v>>7)&15,(v>>3)&15,v&7
boundary=np.where(x==0,(b==0)^(c==0),d==(M[M[b,c],I[x]]>>1))
R=(v!=0)&~boundary&~((x==0)&(b==c))
for ax in axes:
    g=graph(ax);assert len(np.unique(g))==127 and R[g].all();R[g]=False
assert R.sum()==13970
T=[(0,0,0,0),(7,6,0,0),(8,10,2,0),(15,12,2,0),(0,10,1,1),(7,12,1,1),(8,6,3,1),(15,0,3,1)]
perms=[]
for s,t,j,w in T:
    xx,bb,cc,dd=x.copy(),b.copy(),c.copy(),d.copy()<<1
    for _ in range(j):xx,bb,cc,dd=M[xx,xx],M[bb,bb],M[cc,cc],M[dd,dd]
    if w:bb,cc=cc,bb
    xx,bb,cc,dd=xx,bb^M[t,xx],cc^M[s,xx],(dd^M[s,bb]^M[t,cc]^M[M[s,t],xx])>>1
    p=(xx<<11)+(bb<<7)+(cc<<3)+dd
    assert len(np.unique(p))==16384 and np.array_equal(R,R[p]);perms.append(p)
assert all(any(np.array_equal(p[q],r) for r in perms) for p in perms for q in perms)
rep=np.min(np.array(perms),axis=0);rep[~R]=-1
_, orbit, sizes=np.unique(rep,return_inverse=True,return_counts=True)
assert sizes[0]==16384-13970 and len(sizes)==1773
orbit=orbit-1;sizes=sizes[1:];assert np.all(orbit[~R]==-1)

def build(fn):
    G=np.loadtxt(fn,dtype=np.int16)
    assert G.shape==(17654,14)
    reps=set();rows=[];cols=[];vals=[]; gs=[]
    for g in G:
        assert np.all((g>=0)&(g<np.array([16]*7+[8]*7)))
        pts=graph(g);assert len(np.unique(pts))==127 and R[pts].all()
        p=np.sort(orbit[pts]);key=p.astype(np.int16).tobytes()
        if key in reps:continue
        reps.add(key);gs.append(g)
        idx,cnt=np.unique(p,return_counts=True);rows.extend(idx);cols.extend([len(gs)-1]*len(idx));vals.extend(cnt)
    A=sp.csc_matrix((np.array(vals,dtype=np.int64),(rows,cols)),shape=(len(sizes),len(gs)))
    assert A.shape==(1772,8083) and A.nnz==996060 and np.all(np.asarray(A.sum(axis=0))==127)
    # Exact graph orbit size. Optional for the real/dyadic theorem but useful
    # for the precise denominator-256 integer model on this support.
    assert all(len(np.unique(np.array([np.sort(t[graph(g)]) for t in perms]),axis=0))==8 for g in gs)
    return A

def forbidden():
    out=[]
    for s in range(16):
        xx,bb=np.indices((8,16));cc=M[s,xx];dd=M[s,bb]>>1
        U=((xx<<11)+(bb<<7)+(cc<<3)+dd).ravel();W=((xx<<11)+(cc<<7)+(bb<<3)+dd).ravel()
        out.extend([U,W])
    out.append(np.flatnonzero((x==0)&(b==c)))
    out.extend([np.r_[0,graph(ax)] for ax in axes])
    assert len(out)==35 and all(len(w)==128 and len(np.unique(w))==128 for w in out)
    assert all(not R[w].any() for w in out)
    return out

def relation_rows():
    unique={};base=None
    for W in forbidden():
        unseen=np.ones(16384,dtype=bool);unseen[W]=False
        while unseen.any():
            p=int(np.flatnonzero(unseen)[0]);C=p^W;unseen[C]=False
            pts=C[R[C]];assert len(pts)==110
            count=np.bincount(orbit[pts],minlength=len(sizes));q=count*8//sizes
            assert np.array_equal(q*sizes,count*8)
            if base is None:base=q
            rr=(q-base).astype(np.int16);unique[rr.tobytes()]=rr
    return np.array(list(unique.values()),dtype=np.int16)

def check_inverse(B,d):
    k=B.shape[0];P=np.rint(d*la.inv(B.astype(float))).astype(np.int64)
    bound=int(np.max(np.sum(np.abs(B),axis=1)))*int(np.max(np.abs(P)))
    print('product bound',bound,flush=True)
    if bound<2**53:Q=(B.astype(float)@P.astype(float)).astype(np.int64)
    elif bound<2**63:Q=B@P
    else:raise AssertionError('unsafe bound')
    Q[np.diag_indices(k)]-=d
    e=int(np.max(np.sum(np.abs(Q),axis=1)));p=int(np.max(np.sum(np.abs(P),axis=1)))
    assert e<d
    print('inverse',k,d,e,p,flush=True)
    return e,p

def main():
    A=build(sys.argv[1]);b=32*sizes.astype(np.int64);m,n=A.shape
    rows=relation_rows();assert rows.shape==(565,1772)
    _,rr,piv=la.qr(rows.T.astype(float),mode='economic',pivoting=True)
    k=int((np.abs(rr.diagonal())>1e-7).sum());L=rows[piv[:k]].astype(np.int64);assert k==305
    assert 1772*int(np.max(np.abs(L)))**2<2**63
    assert not np.any(L@b) and not np.any(A.T@L.T)
    check_inverse(L@L.T,2**30)
    assert n*int(A.data.max())**2<2**63
    B=(A@A.T).toarray()
    _,rr,piv=la.qr(B.astype(float),mode='economic',pivoting=True);r=m-k;sel=piv[:r]
    assert r==1467
    e,p=check_inverse(B[np.ix_(sel,sel)],2**35)
    # A numerical projection merely proposes a positive center.
    ev,U=la.eigh(B.astype(float));keep=ev>1e-7;assert keep.sum()==r
    U=U[:,keep];P=(U/ev[keep])@U.T;Af=A.astype(float)
    y=np.full(n,3520/n)
    for it in range(300):
        xx=y+Af.T@(P@(b-Af@y))
        y=np.maximum(xx,.05)
    s=2**38;w=np.rint(s*xx).astype(np.int64)
    assert int(np.max(np.asarray(A.sum(axis=1))))*int(np.max(np.abs(w)))<2**63
    res=s*b-A@w;resid=int(np.max(np.abs(res[sel])));mn=int(w.min());mx=int(w.max())
    assert 127*p*resid < (2**35-e)*min(mn,32*s-mx)
    print('exact positive certificate',s,mn,mx,resid,127*p*resid,2**35-e,flush=True)
    # The verified rank/relations establish that b lies in the column space.
    # Signed solution denominators refer to the unscaled orbit-size RHS.
    g=0
    for seed in range(711,717):
        try:den=signed_solution(A,sizes.astype(np.int64),sel,seed)
        except (ValueError,AssertionError) as err:
            print('basis rejected',seed,str(err),flush=True);continue
        g=gcd(g,den)
        if g>0 and g&(g-1)==0:break
    assert g>0 and g&(g-1)==0
    print('PASS: strict rational center and signed denominator gcd',g,flush=True)

if __name__=='__main__':main()
