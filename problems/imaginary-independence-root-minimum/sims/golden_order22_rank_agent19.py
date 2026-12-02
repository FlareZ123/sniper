#!/usr/bin/env python3
"""Joint selected-rank / marked-neighborhood support cuts; exact replay.

Every cut is a support bound on all possible local configurations of h
chosen vertices in one clique, the entire other clique, and a projected
set of marks. Floating-point separation only proposes integer directions.
"""
import sys,time
from functools import lru_cache
from collections import Counter
from itertools import combinations,islice
from math import comb,gcd,lcm
import numpy as np
from scipy.optimize import linprog as sep_linprog

VERSION=19001
CTX=None

def submasks(A):
    return [b for b in range(A+1) if b&A==b]

@lru_cache(maxsize=8)
def common_counts(p,d):
    """All Boolean-lattice zeta vectors of exactly p opposite-clique vertices."""
    N=1<<d
    cover=np.array([[int(a&b==b) for b in range(N)] for a in range(N)],dtype=np.int16)
    out=[]
    it=combinations(range(p+N-1),N-1)
    while True:
        chunk=list(islice(it,32768))
        if not chunk:break
        bars=np.array(chunk,dtype=np.int16)
        xs=np.diff(np.c_[np.full(len(bars),-1,dtype=np.int16),bars,np.full(len(bars),p+N-1,dtype=np.int16)],axis=1)-1
        assert np.all(xs.sum(axis=1)==p)
        out.append(xs@cover)
    ans=np.vstack(out)
    assert len(ans)==comb(p+N-1,N-1) and np.all(ans[:,0]==p)
    return ans

def local_states(r,q,f,h,omega_compact):
    """IDs of all local category multisets; no assumption of global automorphisms."""
    t=(len(omega_compact)-1).bit_length()
    p=q if f==2 else r
    K=p+2;Jmax=1<<h;Bmax=1<<t
    X=common_counts(p,h+t)
    js=[J for j in range(h+1) for J in range(Jmax) if J.bit_count()==j]
    pairs=[(J,B) for j in range(h+1) for B in range(Bmax) for J in js if J.bit_count()==j]
    # IDs for all J of a fixed size and each B are contiguous; sort within
    # each group so row permutations give the same histogram encoding.
    groups=[];off=0
    for j in range(h+1):
        for B in range(Bmax):
            end=off+comb(h,j);groups.append((off,end));off=end
    assert off==1<<(h+t)
    arrays=[]
    # Each mark has an arbitrary neighbor mask in the selected h-clique.
    for pat in range(1<<(h*t)):
        mark=[(pat>>(h*b))&(Jmax-1) for b in range(t)]
        # The chosen h-clique is unlabeled for our aggregate vector. Keep
        # all patterns, then deduplicate; no symmetry pruning is necessary.
        keep=np.ones(len(X),dtype=bool)
        present=[]
        for J,B in pairs:
            j=J.bit_count();w=omega_compact[B]
            pr=all(J&mark[b]==J for b in range(t) if B>>b&1)
            present.append(pr)
            if not pr:continue
            cap=min(q-w,r-j-w) if f==2 else r-j-w
            if f==0 and j+w>q:cap=-1
            if cap<0:keep[:]=False;break
            keep &= X[:,J|(B<<h)]<=cap
        if not keep.any():continue
        ids=np.empty((int(keep.sum()),len(pairs)),dtype=np.int16)
        for i,(J,B) in enumerate(pairs):
            off=(J.bit_count()*Bmax+B)*K
            if present[i]:ids[:,i]=off+1+X[keep,J|(B<<h)]
            else:ids[:,i]=off
        for i,j in groups:
            if j-i>1:ids[:,i:j].sort(axis=1)
        arrays.append(np.unique(ids,axis=0))
    assert arrays
    ids=np.unique(np.vstack(arrays),axis=0)
    assert ids.min()>=0 and ids.max()<(h+1)*Bmax*K
    return ids

@lru_cache(maxsize=16)
def states(r,q,e,spec):
    f,h,A=spec
    _,orb,omega=M.graph(22-r-q,e)
    bs=submasks(A)
    return local_states(r,q,f,h,tuple(omega[B] for B in bs))

def local_specs(r,q,e):
    t=22-r-q;_,orb,omega=M.graph(t,e)
    out=[]
    for f,h,d in [(2,4,0),(2,3,1),(0,3,0),(2,2,2),(0,2,1)]:
        for A in range(1<<t):
            if A.bit_count()==d and orb[A]==A:out.append((f,h,A))
    return out

def build(r,q,e):
    global CTX
    assert (r,q) in [(10,7),(11,7)]
    old=M.build;captured=[]
    def expose(*args):
        ans=old(*args);captured.append(ans[-1]);return ans
    M.build=expose
    try:S,cc,cl,moments=Base.build(r,q,e)
    finally:M.build=old
    assert len(captured)==1
    _,orb,omega=M.graph(22-r-q,e);sizes=Counter(orb.values());specs=local_specs(r,q,e)
    n=len(S.indices);expr=[]
    for f,h,A in specs:
        bs=submasks(A);p=q if f==2 else r;K=p+2;N=r if f==2 else q
        denom=lcm(*(comb(N,j)*sizes[orb[b]] for j in range(h+1) for b in bs))
        es=[]
        for j in range(h+1):
            for b in bs:
                z=captured[0][orb[b]][f];L=comb(N,j)*sizes[orb[b]]
                es.append((comb(h,j),L,[z(j,k) for k in range(p+1)]))
        expr.append((K,denom,es))
    assert len(S.indices)==n
    CTX=(r,q,e,S,specs,expr)
    print('JOINT RANK SPECS',len(specs),'variables',n,flush=True)
    return S,cc,cl,moments

def support(ids,w):
    assert sum(abs(int(v)) for v in w)*ids.shape[1]<2**60
    # Work in batches to bound temporary memory even for millions of states.
    a=np.asarray(w,dtype=np.int64);b=None
    for i in range(0,len(ids),32768):
        v=int(np.max(a[ids[i:i+32768]].sum(axis=1,dtype=np.int64)))
        b=v if b is None else max(b,v)
    return b

def check_cut(cut):
    r,q,e,S,specs,expr=CTX;i,w,b=cut
    assert type(i)==int and 0<=i<len(specs)
    K,denom,es=expr[i]
    assert len(w)==K*len(es) and all(type(v)==int for v in w)
    assert type(b)==int and support(states(r,q,e,specs[i]),w)==b
    terms=[];offset=0
    for j,(count,L,zs) in enumerate(es):
        v=w[j*K];offset+=v*count
        for k,z in enumerate(zs):
            coef=(w[j*K+k+1]-v)*count*(denom//L)
            if coef:terms.append((coef,z))
    row=B.lin(*terms);rhs=(b-offset)*denom-row.pop(-1,0)
    assert all(0<=k<len(S.indices) for k in row)
    return row,rhs

def target(i,x):
    r,q,e,S,specs,expr=CTX;K,denom,es=expr[i]
    y=np.zeros(K*len(es))
    for j,(count,L,zs) in enumerate(es):
        z=[B.val(u,x)*count/L for u in zs]
        y[j*K]=count-sum(z);y[j*K+1:(j+1)*K]=z
    return y

def extreme(ids,w):
    best=-float('inf');at=-1
    for i in range(0,len(ids),32768):
        a=w[ids[i:i+32768]].sum(axis=1)
        j=int(np.argmax(a))
        if a[j]>best:best=float(a[j]);at=i+j
    return np.bincount(ids[at],minlength=len(w)).astype(float),best

def try_sep(i,x,deadline):
    r,q,e,S,specs,expr=CTX;ids=states(r,q,e,specs[i]);y=target(i,x)
    # Cutting-plane separation: bound the separating direction in [-1,1]
    # and add maximizers of its support over the full local state set.
    points=[extreme(ids,y)[0],extreme(ids,-y)[0]];n=len(y)
    for it in range(24):
        if time.monotonic()>deadline:return None
        p=sep_linprog(np.r_[-y,1.],A_ub=np.c_[np.asarray(points),-np.ones(len(points))],b_ub=np.zeros(len(points)),bounds=[(-1.,1.)]*n+[(None,None)],method='highs')
        if not p.success or p.fun>=-1e-8:return None
        w=p.x[:-1];v,b=extreme(ids,w);gap=float(w@y-b)
        if gap>1e-7:
            z=[int(round(v*100000)) for v in w];g=gcd(*z)
            if g:z=[v//g for v in z]
            rhs=support(ids,z)
            if float(np.asarray(z,dtype=float)@y-rhs)>1e-5*max(1,max(map(abs,z))):
                cut=[i,z,rhs];row,br=check_cut(cut)
                if B.val(row,x)>br+1e-6:return cut
        if any(np.array_equal(v,u) for u in points):return None
        points.append(v)
    return None

def oracle(x,fresh,fresh_cuts,start,seconds):
    if fresh_cuts>=320 or fresh>600 or seconds<=0:return None
    r,q,e,S,specs,expr=CTX;deadline=min(start+seconds,time.monotonic()+5.)
    n=len(specs);shift=(fresh_cuts+3*(fresh-1))%n
    for i in list(range(shift,n))+list(range(shift)):
        if time.monotonic()>deadline:return None
        cut=try_sep(i,x,deadline)
        if cut is not None:return cut
    return None

def install():
    global Base,M,B,J,CB
    import golden_order22_joint_agent13 as J
    Base=J.Base;M=J.M;B=J.B;CB=J.CB
    J.VERSION=VERSION;J.build=build;J.check_cut=check_cut;J.oracle=oracle
    J.install()

def selftest():
    # Direct brute local enumeration for small sizes, comparing histogram IDs.
    from itertools import product
    for r,q,h,t,f in [(4,3,2,1,2),(4,3,2,1,0),(4,3,2,2,2)]:
        p=q if f==2 else r;omega=tuple(B.bit_count() for B in range(1<<t));K=p+2
        actual={tuple(map(int,row)) for row in local_states(r,q,f,h,omega)};expect=set();Jmax=1<<h;Bmax=1<<t
        for masks in combinations(range((1<<(h+t))+p-1),p):
            masks=[m-i for i,m in enumerate(masks)]
            for mark in product(range(Jmax),repeat=t):
                row=[];ok=True
                for j in range(h+1):
                    for B0 in range(Bmax):
                        w=omega[B0];group=[];off=(j*Bmax+B0)*K
                        for J0 in range(Jmax):
                            if J0.bit_count()!=j:continue
                            if not all(J0&mark[b]==J0 for b in range(t) if B0>>b&1):group.append(off);continue
                            d=sum(m&(J0|(B0<<h))==(J0|(B0<<h)) for m in masks)
                            cap=min(q-w,r-j-w) if f==2 else r-j-w
                            if f==0 and j+w>q:cap=-1
                            if d>cap:ok=False;break
                            group.append(off+1+d)
                        if not ok:break
                        row.extend(sorted(group))
                    if not ok:break
                if ok:expect.add(tuple(row))
        assert actual==expect,(r,q,h,t,f,len(actual),len(expect))
        print('SELFTEST',r,q,h,t,f,len(actual),'PASS',flush=True)
    for f,h,omega in [(2,4,(0,)),(2,3,(0,1)),(2,2,(0,1,1,2)),(0,3,(0,))]:
        t=time.monotonic();z=local_states(10,7,f,h,omega);print('REAL STATE',f,h,omega,len(z),'seconds',time.monotonic()-t,flush=True)

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--selftest':selftest();sys.exit(0)
    install();r,q,e,sec=map(int,sys.argv[1:5]);ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify');sys.exit(0 if ok else 2)
