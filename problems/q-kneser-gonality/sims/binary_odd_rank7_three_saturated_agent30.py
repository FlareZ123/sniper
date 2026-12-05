#!/usr/bin/env python3
"""Exact rational three-saturated canonical binary rank-seven completion.

Dependencies: Python 3, NumPy, SciPy, g++ (C++17). Run this script alongside
its .cpp and .txt companions. The generator and floating linear algebra are
only witness-finding devices. Integer checks of graph incidence, left-kernel
relations and inverse-contraction bounds prove the final existence assertion.
Use --integer-products to replace certified-exact binary64 matrix products
with integer matrix products (both have explicit no-overflow bounds).
"""
from base64 import b64decode
from collections import Counter
from math import gcd
from pathlib import Path
import subprocess
import sys
import tempfile
from time import time
import numpy as np
from scipy.sparse import csc_matrix, csr_matrix
from scipy.linalg import qr, cho_factor, cho_solve
from scipy.optimize import minimize
from scipy.sparse.linalg import cg, LinearOperator

D = Path(__file__).resolve().parent
STEM = Path(__file__).stem
AXES = np.array([[6,12,11,5,4,9,3,1,2,4,3,1,2,6],
                 [6,12,11,4,3,4,11,2,4,0,4,4,7,6]], dtype=np.int16)
Q, L, H = 16, 8, 7
SIZE = 1 << (2*H)


def mul(a,b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & 16:
            a ^= 19
    return z


SQ = [mul(x,x) for x in range(Q)]
assert len(set(SQ)) == Q
INV = [0] + [next(y for y in range(1,Q) if mul(x,y)==1) for x in range(1,Q)]
assert {x for x in range(Q) if x^SQ[x]^SQ[SQ[x]]^SQ[SQ[SQ[x]]] == 0} == set(range(L))


def lin(cols):
    ans = [0]
    for c in cols:
        ans += [x ^ int(c) for x in ans]
    return ans


def pt(x,b,c,d):
    return (x<<11)|(b<<7)|(c<<3)|d


def unpack(v):
    return v>>11, (v>>7)&15, (v>>3)&15, v&7


def graph(row):
    assert len(row)==14 and all(0<=v<16 for v in row[:7]) and all(0<=v<8 for v in row[7:])
    F,C,G,E = [lin(a) for a in (row[:4],row[4:7],row[7:11],row[11:])]
    return {pt(x,b,F[b]^C[x],G[b]^E[x]) for x in range(8) for b in range(16)}


def shear(v,s,t):
    x,b,c,d=unpack(v)
    return pt(x,b^mul(t,x),c^mul(s,x),d^((mul(s,b)^mul(t,c)^mul(mul(s,t),x))>>1))


def extra(v):
    x,b,c,d=unpack(v)
    f=lambda a:SQ[SQ[a]]
    return shear(pt(f(x),f(b),f(c),f(d<<1)>>1),12,5)


def geometry():
    spaces=[]
    for s in range(Q):
        spaces.append({pt(x,b,mul(s,x),mul(s,b)>>1) for x in range(L) for b in range(Q)})
        spaces.append({pt(x,mul(s,x),c,mul(s,c)>>1) for x in range(L) for c in range(Q)})
    central={pt(0,b,b,d) for b in range(Q) for d in range(L)}
    axes=[central]+[graph(a) for a in AXES]
    for W in spaces+axes:
        assert len(W)==128 and 0 in W
        assert all(u^v in W for u in W for v in W)
    cover=Counter(v for W in spaces for v in W if v)
    assert len(cover)==2032 and set(cover.values())=={2}
    excluded=set(cover)
    for W in axes:
        assert not excluded & (W-{0})
        excluded.update(W-{0})
    spaces+=axes
    res=set(range(1,SIZE))-excluded
    assert len(res)==13970
    # Four-element linear group fixing each saturated axis and preserving
    # the boundary. All operations are checked on actual point sets.
    P=[np.array([shear(v,6,1) for v in range(SIZE)],dtype=np.int16),
       np.array([extra(v) for v in range(SIZE)],dtype=np.int16)]
    for p in P:
        assert len(set(map(int,p)))==SIZE and p[0]==0
        assert list(map(int,p))==lin([p[1<<i] for i in range(14)])
        assert all(set(map(int,p[list(W)]))==W for W in axes)
        assert set(map(int,p[list(res)]))==res
    group=[np.arange(SIZE,dtype=np.int16)];seen={group[0].tobytes()}
    for a in group:
        for b in P:
            c=a[b];h=c.tobytes()
            if h not in seen:
                group.append(c);seen.add(h)
    assert len(group)==4
    unseen=set(res);op=np.full(SIZE,-1,dtype=np.int16);sz=[]
    while unseen:
        v=min(unseen);orb={int(g[v]) for g in group};assert orb<=unseen
        op[list(orb)]=len(sz);sz.append(len(orb));unseen-=orb
    assert Counter(sz)=={4:3444,2:94,1:6}
    return spaces,op,np.array(sz,dtype=np.int64)


def generate(op,sz):
    raw=b64decode((D/(STEM+'.txt')).read_text())
    codes=np.frombuffer(raw,dtype='<u2');assert len(codes)==900 and len(set(codes))==900
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'gen')
        subprocess.run(['g++','-std=c++17','-O3',str(D/(STEM+'.cpp')),'-o',exe],check=True)
        inp=' '.join(map(str,AXES.ravel()))+'\n'+'\n'.join(map(str,codes))+'\n'
        r=subprocess.run([exe],input=inp,text=True,capture_output=True,check=True)
    aa=np.fromstring(r.stdout,sep=' ',dtype=np.int16).reshape(-1,14)
    assert len(aa)==161146
    rng=np.random.default_rng(704);rng.shuffle(aa);aa=aa[:12000]
    # Direct graph evaluation and orbit counts; no trust in generator's
    # compatibility tests. These are all linear graphs of dimension seven.
    assert np.all((aa[:,:7]>=0)&(aa[:,:7]<16)) and np.all((aa[:,7:]>=0)&(aa[:,7:]<8))
    x=np.arange(8);b=np.arange(16)
    bs=(b[:,None]>>np.arange(4)[None,:])&1
    xs=(x[:,None]>>np.arange(3)[None,:])&1
    def ev(a,mask):
        return np.bitwise_xor.reduce(a[:,None,:]*mask[None,:,:],axis=2)
    F,C,G,E=ev(aa[:,:4],bs),ev(aa[:,4:7],xs),ev(aa[:,7:11],bs),ev(aa[:,11:],xs)
    pts=((x[None,:,None]<<11)|(b[None,None,:]<<7)|((F[:,None,:]^C[:,:,None])<<3)|(G[:,None,:]^E[:,:,None])).reshape(-1,128)
    assert np.all(pts[:,0]==0)
    # The distinct (x,b) coordinates make every graph point unique.
    assert np.all((pts>>7)==np.arange(128)[None,:])
    ix=op[pts[:,1:]];assert ix.min()>=0
    ix=np.sort(ix,axis=1).astype(np.int16)
    _,j=np.unique(ix,axis=0,return_index=True);ix=ix[j]
    n=len(ix);m=len(sz);assert n==11463
    A=csc_matrix((np.ones(ix.size,dtype=np.int64),ix.ravel().astype(np.int32),np.arange(n+1,dtype=np.int64)*127),shape=(m,n));A.sum_duplicates();A.sort_indices()
    assert np.all(np.asarray(A.sum(axis=0)).ravel()==127)
    return A.tocsr()


def relations(spaces,op,sz,A):
    res=np.flatnonzero(op>=0);m=len(sz);seen=set();rows=[]
    for W in spaces:
        basis={}
        for v in W:
            u=int(v)
            while u:
                j=u.bit_length()-1
                if j in basis:u^=basis[j]
                else:basis[j]=u;break
        assert len(basis)==7
        v=res.copy()
        for j,u in sorted(basis.items(),reverse=True):v^=((v>>j)&1)*u
        assert np.all(v!=0)
        cs=np.unique(v);assert len(cs)==127
        C=[np.bincount(op[res[v==c]],minlength=m)*(4//sz) for c in cs]
        assert all(a@sz==440 for a in C)
        for a in C[1:]:
            d=a-C[0];g=gcd(*map(int,d))
            if not g:continue
            d=d//g;assert abs(d).max()<=4
            if d[np.flatnonzero(d)[0]]<0:d=-d
            d=d.astype(np.int8);k=d.tobytes()
            if k not in seen:seen.add(k);rows.append(d)
    L=np.array(rows,dtype=np.int8);assert L.shape==(1116,3544)
    _,piv=qr(L.T.astype(float),mode='r',pivoting=True,overwrite_a=True)
    L=L[piv[:611]].astype(np.int64)
    # Exact annihilation, not a floating nullspace calculation.
    assert np.all(L@sz==0)
    Z=csr_matrix(L)@A;Z.eliminate_zeros();assert Z.nnz==0
    return L


def propose(A,sz):
    # Numerical proposal of a strictly positive center; only the rounded
    # integer vector and exact correction inequality will be used below.
    m,n=A.shape;A=A.astype(float);At=A.T.tocsr();b=sz.astype(float);base=110/n
    def calc(y):
        v=At@y
        if np.max(v)>600:return 1e300,np.full(m,1e100)
        x=base*np.exp(v)
        return x.sum()-b@y,A@x-b
    r=minimize(calc,np.zeros(m),jac=True,method='L-BFGS-B',options={'maxiter':2000,'gtol':1e-11,'ftol':1e-15,'maxcor':25,'maxls':50})
    y=r.x
    for _ in range(50):
        x=base*np.exp(At@y);r=A@x-b
        if max(abs(r))<1e-11:break
        d=A.multiply(A)@x;diag=1/np.maximum(d,1e-12)
        H=LinearOperator((m,m),matvec=lambda z:A@(x*(At@z)))
        P=LinearOperator((m,m),matvec=lambda z:diag*z)
        step,info=cg(H,r,rtol=1e-9,atol=1e-13,maxiter=3000,M=P);f=x.sum()-b@y
        alpha=1
        while alpha>1e-9:
            f2,g=calc(y-alpha*step)
            if f2<=f+1e-11 and (np.max(abs(g))<np.max(abs(r)) or f2<f-1e-12):break
            alpha/=2
        if alpha<=1e-9:break
        y-=alpha*step
    x=base*np.exp(At@y);assert np.all(np.isfinite(x)) and np.all((x>0)&(x<1))
    return np.rint(x*(1<<46)).astype(np.int64)


def inverse_certificate(B):
    r=len(B);Ch=cho_factor(B.astype(float),lower=True)
    X=cho_solve(Ch,np.eye(r));assert np.all(np.isfinite(X))
    # Verify an integer approximate inverse P/d by the exact inequality
    # ||BP-dI||_infinity < d. This proves B invertible and gives an inverse
    # norm bound. The numerical inverse is only a way to propose P.
    rowsum=int(np.max(np.sum(abs(B),axis=1)))
    for k in range(44,20,-1):
        d=1<<k
        if abs(X).max()*d >= 2**62:continue
        P=np.rint(X*d).astype(np.int64)
        bound=int(abs(P).max())*rowsum
        if bound<2**53:break
    else:raise AssertionError('no certified product scale')
    if '--integer-products' in sys.argv:
        Y=B@P
    else:
        # Every product and every partial sum is an integer of magnitude
        # at most bound<2^53, hence exactly representable in binary64.
        Y=(B.astype(float)@P.astype(float)).astype(np.int64)
    Y[np.diag_indices(r)]-=d
    # Explicit range bounds for summing the residual and P row norms.
    assert r*int(abs(Y).max())<2**63 and r*int(abs(P).max())<2**63
    e=int(np.max(np.sum(abs(Y),axis=1)));norm=int(np.max(np.sum(abs(P),axis=1)))
    assert e<d
    print(f'inverse rank {r}: d={d}, error={e}, norm={norm}, dot bound={bound}',flush=True)
    return d,e,norm


def main():
    t=time();spaces,op,sz=geometry();A=generate(op,sz);m,n=A.shape
    print(f'{m} residual point orbits, {n} distinct incidence columns',flush=True)
    w=propose(A,sz);L=relations(spaces,op,sz,A)
    # 611 independent exact left-kernel vectors certify rank(A)<=2933
    # and b lies in their nullspace. The sub-Gram inverse below proves
    # rank(A)>=2933, hence b lies in the column space of A.
    inverse_certificate((csr_matrix(L)@csr_matrix(L).T).toarray())
    r=m-len(L);assert r==2933
    G=(A@A.T).toarray();assert np.array_equal(G,G.T)
    _,piv=qr(G.astype(float),mode='r',pivoting=True,overwrite_a=True)
    I=piv[:r];B=G[np.ix_(I,I)]
    d,e,norm=inverse_certificate(B)
    scale=1<<46;assert int(np.max(np.asarray(A.sum(axis=1))))*int(abs(w).max())<2**63
    residual=sz*scale-A@w
    resmax=int(abs(residual[I]).max());mn=int(w.min());mx=int(w.max())
    # Correct w/scale by A_I^T B^-1 residual_I/scale. The row relations
    # ensure all remaining equations hold, and each column sum <=127.
    up=127*norm*resmax;lo=d-e
    assert up<lo*mn and up<lo*(scale-mx)
    print(f'weight scale={scale}, min={mn}, max={mx}, residual max={resmax}',flush=True)
    print(f'exact correction numerator bound={up}, denominator={lo}',flush=True)
    # Orbit averaging yields exact rational point weights. Distinct
    # incidence columns imply disjoint graph orbits; each corrected total
    # orbit weight is in (0,1), hence precisely three saturated members.
    print(f'PASS: exact rational completion, exactly 3 saturated axes; {time()-t:.1f}s',flush=True)


if __name__=='__main__':main()
