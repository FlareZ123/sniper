#!/usr/bin/env python3
"""Exact all-orbital PGL(2,q) Q-filtration exclusion, q prime powers.

Uses integer algebra on the ordered-pair orbitals and a positive spectral
moment determinant.  Modular gcd = 1 is a rigorous exclusion, not a
numerical eigenvalue test.  Remaining factors are calculated over ZZ.
Dependencies: numpy (integer orbital counts), sympy (exact polynomials).
"""
import collections, itertools, sys, time
import numpy as np
from sympy import ZZ, GF, QQ
from sympy.polys.matrices import DomainMatrix
from sympy.polys.densetools import dup_eval, dup_diff
from sympy.polys.euclidtools import dup_gcd
from sympy.polys.sqfreetools import dup_sqf_part
from sympy.polys.densearith import dup_quo, dup_rem, dup_add, dup_sub, dup_mul, dup_mul_ground
from sympy.polys.densebasic import dup_strip
from sympy.polys.factortools import dup_factor_list
from sympy.polys.polyclasses import ANP

# Small finite fields, represented in polynomial basis over F_p.
def field(q):
    p=next(x for x in range(2,q+1) if q%x==0)
    t=q; e=0
    while t%p==0:t//=p;e+=1
    assert t==1
    if e==1:
        add=lambda a,b:(a+b)%p
        sub=lambda a,b:(a-b)%p
        mul=lambda a,b:a*b%p
    else:
        def digits(a):
            v=[]
            for _ in range(e):v.append(a%p);a//=p
            return v
        def enc(v):return sum(x*p**i for i,x in enumerate(v))
        def irr(low):
            # A monic polynomial is reducible iff a monic degree <=e/2 factor divides it.
            f=list(low)+[1]
            for d in range(1,e//2+1):
                for g0 in itertools.product(range(p),repeat=d):
                    if not g0[0]:continue
                    g=list(g0)+[1];r=f[:]
                    for i in range(e,d-1,-1):
                        c=r[i]
                        for j in range(d+1):r[i-d+j]=(r[i-d+j]-c*g[j])%p
                    if not any(r):return False
            return True
        low=next(g for g in itertools.product(range(p),repeat=e) if g[0] and irr(g))
        def add(a,b):return enc((x+y)%p for x,y in zip(digits(a),digits(b)))
        def sub(a,b):return enc((x-y)%p for x,y in zip(digits(a),digits(b)))
        def mul(a,b):
            a,b=digits(a),digits(b);r=[0]*(2*e-1)
            for i,x in enumerate(a):
                for j,y in enumerate(b):r[i+j]=(r[i+j]+x*y)%p
            for i in range(2*e-2,e-1,-1):
                c=r[i]
                for j in range(e):r[i-e+j]=(r[i-e+j]-c*low[j])%p
            return enc(r[:e])
    S=[[sub(i,j) for j in range(q)] for i in range(q)]
    P=[[mul(i,j) for j in range(q)] for i in range(q)]
    inv=[0]+[P[i].index(1) for i in range(1,q)]
    return S,P,inv

def orbitals(q):
    S,P,inv=field(q)
    X=[(i,j) for i in range(q+1) for j in range(q+1) if i!=j]
    def move(i,j,t):
        if t==i:return q
        if t==j:return 0
        if i==q:return S[t][j]
        if j==q:return inv[S[t][i]]
        if t==q:return 1
        return P[S[t][j]][inv[S[t][i]]]
    def cls(a,b):
        if a==q:return 0 if b==0 else 2
        if b==0:return 3
        if a==0:return 1 if b==q else 4
        if b==q:return 5
        return 4+P[a][inv[b]]
    K=np.array([[cls(move(i,j,k),move(i,j,l)) for k,l in X] for i,j in X],dtype=np.int32)
    r=q+4
    assert K.max()==r-1
    trans=[0,1,2,3,5,4]+list(range(6,r))
    assert np.array_equal(K.T,np.take(trans,K))
    base=X.index((q,0)); sizes=np.bincount(K[base],minlength=r)
    reps=[np.flatnonzero(K[base]==k)[0] for k in range(r)]
    T=np.zeros((r,r,r),dtype=np.int64)
    for k,j in enumerate(reps):T[k]=np.bincount(K[base]*r+K[:,j],minlength=r*r).reshape(r,r)
    # Independently certify the full orbital algebra: every 0/1 basis product
    # is constant on each of the purported orbitals, not merely base row.
    # The group transitivity proof also supplies this identity for all q.
    for i in range(r):
        for j in range(r):
            assert np.array_equal((K==i).astype(np.int32)@(K==j).astype(np.int32),T[K,i,j])
    return list(map(int,sizes)),T

def proj_coeffs(L,m):
    """Return descending t-coefficients of Q(t,A) in orbital basis."""
    r=len(L);v=[1]+[0]*(r-1);Q=[v]
    for c in m[1:-1]:
        v=[sum(x*y for x,y in zip(row,v)) for row in L];v[0]+=int(c);Q.append(v)
    # Exact check m(A)=0.
    v=[sum(x*y for x,y in zip(row,v)) for row in L];v[0]+=int(m[-1]);assert not any(v)
    return [dup_strip(list(map(ZZ,vs))) for vs in zip(*Q)]

def moment_det(w,L,k,Q,f,dom):
    """determinant (M0*M2-M1^2) mod f, where Mj is normalized trace."""
    f=[dom.convert(x) for x in f]
    r=len(L);v=[1]+[0]*(r-1);powers=[v]
    for j in range(6):
        v=[sum(x*y for x,y in zip(row,v)) for row in L];powers.append(v)
    g=[[powers[j+2][z]-2*k*powers[j+1][z]+k*k*powers[j][z] for z in range(r)] for j in range(5)]
    rem=lambda x:dup_rem(x,f,dom)
    M=[[],[],[]]
    for z in range(r):
        q=rem([dom.convert(x) for x in Q[z]])
        B=rem(dup_mul(q,q,dom))
        for j in range(3):
            coeff=dup_strip([dom.convert(w[z]*g[j][z]),dom.convert(-2*w[z]*g[j+1][z]),dom.convert(w[z]*g[j+2][z])])
            M[j]=dup_add(M[j],rem(dup_mul(B,coeff,dom)),dom)
    return rem(dup_sub(dup_mul(M[0],M[2],dom),dup_mul(M[1],M[1],dom),dom))

def exact_filtration(w,T,L,m,Q,f):
    """Check every algebraic root of irreducible f at once in QQ[t]/f.

    For a symmetric orbital matrix B, its left multiplication ideal is
    P*Alg where P is the orthogonal range projector of B.  Checking scalar
    graded action on these ideals is equivalent to checking the full
    polynomial filtration in vertex space; no eigenvectors or float roots.
    """
    r=len(w);k=sum(L[z][0]*w[z] for z in range(r));m0=[QQ.convert(x) for x in f]
    F=lambda xs:ANP(dup_rem([QQ.convert(x) for x in xs],m0,QQ),m0,QQ)
    Z,O,theta=F([]),F([1]),F([1,0])
    # Normalized primitive idempotent and scaled nonnegative Gram entries.
    den=F(dup_diff(m,1,ZZ));E=[F(q)/den for q in Q]
    base=[O+e for e in E]
    def apply(v):return [sum((F([a])*b for a,b in zip(row,v) if a),Z) for row in L]
    def columns(b):
        return [[sum((F([int(T[z,i,j])])*b[i] for i in range(r) if T[z,i,j]),Z) for z in range(r)] for j in range(r)]
    # Column echelon basis with normalized distinct pivots.  To reduce against
    # it, process columns in insertion order, not pivot order.
    def reduce(v,bs):
        v=list(v)
        for p,b in bs:
            if v[p]:
                c=v[p];v=[x-c*y for x,y in zip(v,b)]
        return v
    def extend(v,bs):
        v=reduce(v,bs)
        if any(v):
            p=next(i for i,x in enumerate(v) if x);c=v[p]
            bs.append((p,[x/c for x in v]))
    basis=[];seen=[];rank_list=[]
    for i in range(len(m)-1):
        B=[x**i for x in base];cols=columns(B);new=list(basis)
        for v in cols:extend(v,new)
        if len(new)==len(basis):return False,('no_growth',i)
        lam=None
        # A*B - lam B must be in previous ideal, columnwise.
        for v in cols:
            b=reduce(v,basis);a=reduce(apply(v),basis)
            if not any(b):
                if any(a):return False,('not_invariant',i)
                continue
            if lam is None:
                p=next(j for j,x in enumerate(b) if x);lam=a[p]/b[p]
            if any(x-lam*y for x,y in zip(a,b)):return False,('not_scalar',i)
        if lam in seen:return False,('repeated_eigenvalue',i)
        if i==0:assert lam==F([k])
        if i==1:assert lam==theta
        seen.append(lam);basis=new;rank_list.append(len(basis))
        if len(basis)==r:
            assert len(seen)==len(m)-1
            return True,rank_list
    return False,('not_full',len(basis))


def certify(q,mod_primes=(1000003,1000033,1000037),offset=0,limit=None):
    w,T=orbitals(q);r=len(w);n=sum(w);count=collections.Counter();resid=[];start=time.time();index=-1
    for d,a,b,c in itertools.product((0,1),repeat=4):
      if a>b:continue
      for dis in itertools.product((0,1),repeat=q-3):
        index+=1
        if index<offset or (limit is not None and index>=offset+limit):continue
        A=[0,d,a,b,c,c,0,*dis];count['graphs']+=1
        L=np.einsum('kij,i->kj',T,np.array(A,dtype=np.int64),optimize=False).tolist()
        m=dup_sqf_part(DomainMatrix.from_list(L,ZZ).charpoly(),ZZ)
        # L_A has precisely the eigenvalues of A (identity is in the algebra).
        if len(m)<=4:count['at_most_three_eigenvalues']+=1;continue
        k=sum(x*y for x,y in zip(w,A));Q=proj_coeffs(L,m)
        if n*dup_eval(Q[0],k,ZZ)!=dup_eval(dup_diff(m,1,ZZ),k,ZZ):
            count['disconnected']+=1;continue
        if dup_eval(m,k-n,ZZ)==0:count['complement_disconnected']+=1;continue
        f=dup_quo(m,[1,-k],ZZ);assert dup_rem(m,[1,-k],ZZ)==[]
        count['firsts']+=len(f)-1
        for z in range(1,r):
            # Each removed factor is rigorously nonseparating for all roots.
            g=dup_gcd(f,dup_sub(Q[0],Q[z],ZZ),ZZ)
            count['nonseparating_roots']+=len(g)-1
            f=dup_quo(f,g,ZZ)
            if len(f)==1:break
        if len(f)==1:continue
        count['separating_roots']+=len(f)-1
        killed=False
        for p in mod_primes:
            dom=GF(p);D=moment_det(w,L,k,Q,f,dom)
            if len(dup_gcd([dom.convert(x) for x in f],D,dom))==1:
                count['modular_exclusions']+=len(f)-1;killed=True;break
        if killed:continue
        # Any true common factor over QQ must survive reduction modulo all primes;
        # the small residual is decided by exact integer polynomial gcd.
        D=moment_det(w,L,k,Q,f,ZZ);g=dup_gcd(f,D,ZZ)
        count['integer_exclusions']+=len(f)-len(g)
        if len(g)>1:
            count['residual_roots']+=len(g)-1
            for h,e in dup_factor_list(g,ZZ)[1]:
                assert e==1
                ok,reason=exact_filtration(w,T,L,m,Q,h)
                if ok:
                    count['full_roots']+=len(h)-1
                    # The coefficient vectors of Q(t,A) span the adjacency
                    # algebra (unitriangular change from I,A,...).
                    # Class count equals algebra dimension iff Schur-closed.
                    profiles=[tuple([0]*(len(m)-1-len(p))+p) for p in Q]
                    classes=len(set(profiles));assert classes>=len(m)-1
                    closed=classes==len(m)-1
                    count['closed_full_roots' if closed else 'nonclosed_full_roots']+=len(h)-1
                    resid.append((A,list(map(int,h)),reason,classes,closed))
                else:
                    count['filtration_excluded_roots']+=len(h)-1
                    count['reject_'+reason[0]+'_'+str(reason[1])]+=len(h)-1
    assert count['firsts']==count['nonseparating_roots']+count['separating_roots']
    assert count['separating_roots']==count['modular_exclusions']+count['integer_exclusions']+count['residual_roots']
    print(q,'offset',offset,'limit',limit,dict(count),'residuals',resid,'seconds',round(time.time()-start,3),flush=True)
    return resid

if __name__=='__main__':
    for arg in sys.argv[1:]:
        a=list(map(int,arg.split(':')))
        certify(a[0],offset=a[1] if len(a)>1 else 0,limit=a[2] if len(a)>2 else None)
