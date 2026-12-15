#!/usr/bin/env python3
"""Exact rank-three bipartite excess profiles with small side 5 or 7."""
import argparse
import itertools as it
import math
from collections import Counter, defaultdict
import numpy as np
import sympy as sp

X = sp.Symbol('x')

def charpoly(U):
    n = len(U); P = np.eye(n, dtype=np.int64); tr=[]; co=[1]
    for k in range(1,n+1):
        P=P@U; tr.append(int(np.trace(P)))
        v=-sum(co[j]*tr[k-j-1] for j in range(k))
        assert v%k==0
        co.append(v//k)
    return tuple(co)

def divisors(p,h):
    p=sp.Poly.from_list(p,X)
    fs=sp.factor_list(p)[1]
    factors=[sp.Poly(1,X)]
    for f,k in fs:
        factors=[g*f**i for g in factors for i in range(k+1) if g.degree()+i*f.degree()<=3]
    for f in factors:
        if f.degree()!=3:continue
        _,z,l,t=map(int,f.all_coeffs());l=-l;t=-t
        # Complement allows positive determinant only. h nonsquare => parity.
        if z or not (0<l<h and t>0 and l%2 and t%2==0):continue
        # All roots real since f divides a real symmetric characteristic polynomial.
        # g(h+y) has three real roots, all negative iff coefficients positive.
        if min(3*h-2*l,3*h*h-4*h*l+l*l,h*(h-l)**2-t*t)<=0:continue
        # C C^T integral, so elementary symmetric values must be integers.
        if (l*l*(h-l)**2+(3*h-4*l)*t*t)%16 or (t*t*(h*(h-l)**2-t*t))%64:continue
        yield f,fs

def mat_from_mask(a,mask):
    U=np.ones((a,a),dtype=np.int64)-np.eye(a,dtype=np.int64)
    for k,(i,j) in enumerate(it.combinations(range(1,a),2)):
        U[i,j]=U[j,i]=1-2*((mask>>k)&1)
    return U

def orbit(U):
    a=len(U); pairs=list(it.combinations(range(1,a),2));u=U.tolist()
    for p in it.permutations(range(a)):
        mask=0
        for k,(i,j) in enumerate(pairs):
            mask|=int(u[p[0]][p[i]]*u[p[0]][p[j]]*u[p[i]][p[j]]<0)<<k
        yield mask

def project(U,f):
    V=sp.zeros(U.rows)
    for c in f.all_coeffs():V=V*U+c*sp.eye(U.rows)
    basis=V.nullspace()
    E=sp.Matrix.hstack(*basis)
    return E*(E.T*E).inv()*E.T,len(basis)

def sqrt_rat(z):
    if z<0:return None
    a,b=map(int,sp.fraction(z));r,s=math.isqrt(a),math.isqrt(b)
    if r*r!=a or s*s!=b:return None
    return sp.Rational(r,s)

def projections(U,f,fs,h):
    a=U.rows; I=sp.eye(a); F=(h*U**2-U**4)/4
    P=sp.zeros(a); variable=None
    for g,k in fs:
        q=f; j=0
        while sp.rem(q,g).is_zero:
            j+=1;q=sp.exquo(q,g)
        if not j:continue
        E,d=project(U,g); assert d==g.degree()*k
        if j==k:P+=E;continue
        # For a=5,7 and admitted cubics there is only one partial rational
        # eigenspace, and either its selected subspace or complement has rank 1.
        assert variable is None and g.degree()==1 and min(j,k-j)==1
        lam=-g.all_coeffs()[1]; weight=lam*lam*(h-lam*lam)/4
        if j==1:variable=(E,weight,1,lam)
        else:P+=E;variable=(E,weight,-1,lam)
    G=F*P
    if variable is None:
        if all(z.q==1 for z in G) and all(G[i,i]>0 for i in range(a)):yield P,G
        return
    E,weight,sign,lam=variable
    # Integer Gram diagonals; variable rank-one term has trace weight,
    # diagonal bounds 0 <= t_i <= weight E_ii.
    opts=[]
    for i in range(a):
        v=weight*E[i,i]
        lo,hi=sorted([G[i,i],G[i,i]+sign*v]);lo=max(1,int(sp.ceiling(lo)));hi=int(sp.floor(hi))
        opts.append([(z,sign*(z-G[i,i])) for z in range(lo,hi+1)])
    # A vector in the eigenspace is determined by d independent row
    # coordinates. Enumerate just those diagonal entries and their signs.
    basis=sp.Matrix.hstack(*(U-lam*I).nullspace())
    piv=basis.T.rref()[1]
    lift=basis*basis[list(piv),:].inv()
    for row in it.product(*(opts[i] for i in piv)):
        ds=[t for _,t in row]
        if not any(ds) or sum(ds)>weight:continue
        j=next(i for i,t in enumerate(ds) if t)
        roots=[sqrt_rat(t*ds[j]) for t in ds]
        if None in roots:continue
        inds=[i for i in range(len(piv)) if i!=j and roots[i]]
        for ss in it.product([-1,1],repeat=len(inds)):
            v=roots.copy()
            for i,s in zip(inds,ss):v[i]*=s
            V=lift*sp.Matrix(v)
            if V.dot(V)!=ds[j]*weight:continue
            D=V*V.T/ds[j];gg=G+sign*D
            if not all(z.q==1 for z in gg) or any(gg[i,i]<=0 for i in range(a)):continue
            pp=P+sign*D/weight
            assert pp*pp==pp and sp.trace(pp)==3 and F*pp==gg
            yield pp,gg

def signed_partitions(G):
    # Nonnegative C implies every offdiagonal sign of C'C'^T agrees
    # with a diagonal switching. Fix T_0=1 (global sign is immaterial).
    a=G.rows
    for t in it.product([1,-1],repeat=a-1):
        T=(1,*t)
        if all(T[i]*T[j]*G[i,j]>=0 for i in range(a) for j in range(i)):
            yield T

def multisets(patterns,target,b):
    # Row-wise multiset construction, with each column normalized to row 0=0.
    # This avoids enumeration of all weak compositions across 2^(a-1) patterns.
    d=len(target);a=(1+math.isqrt(1+8*d))//2
    pairs=list(it.combinations(range(a),2));assert len(pairs)==d
    dist=[[0]*a for _ in range(a)]
    for (i,j),v in zip(pairs,target):dist[i][j]=dist[j][i]=v
    bymask={sum(p[0][i-1]<<i for i in range(1,a)):p for p in patterns}
    assert len(bymask)==len(patterns)
    prefixes=[set(mask&((1<<i)-1) for mask in bymask) for i in range(a+1)]
    def dfs(k,cells):
        if k==a:
            yield tuple((bymask[mask],cnt) for mask,cnt in cells)
            return
        todo=tuple(cells)
        def split(j,rem,req,acc):
            if j==len(todo):
                assert not any(req)
                yield from dfs(k+1,acc)
                return
            mask,cnt=todo[j];rem-=cnt;one=mask|(1<<k)
            lo=0 if mask in prefixes[k+1] else cnt
            hi=cnt if one in prefixes[k+1] else 0
            for i,r in enumerate(req):
                if mask>>i&1:lo=max(lo,cnt-r);hi=min(hi,cnt+rem-r)
                else:lo=max(lo,r-rem);hi=min(hi,r)
            for s in range(lo,hi+1):
                z=tuple(r-(cnt-s if mask>>i&1 else s) for i,r in enumerate(req))
                extra=[]
                if cnt-s:extra.append((mask,cnt-s))
                if s:extra.append((one,s))
                yield from split(j+1,rem,z,acc+extra)
        yield from split(0,b,tuple(dist[i][k] for i in range(k)),[])
    yield from dfs(1,[(0,b)])

def profiles(U,P,G,h):
    a=U.rows;b=h+1-a;pairs=list(it.combinations(range(a),2));M=-U*P/2
    target=[int((b+(U**2)[i,j])/2) for i,j in pairs]
    # W W^T = hI-U^2. Distance among W rows is target.
    # Enumerate one representative of each antipodal W column.
    raw=[]
    for w in it.product([1,-1],repeat=a-1):
        w=(1,*w);c=M*sp.Matrix(w)
        if any(z.q!=1 for z in c) or not any(c):continue
        raw.append((tuple(int(w[i]!=w[j]) for i,j in pairs),w,tuple(map(int,c))))
    for T in signed_partitions(G):
        pats=[]
        for d,w,c in raw:
            c=tuple(T[i]*c[i] for i in range(a))
            if all(z>=0 for z in c):s=1
            elif all(z<=0 for z in c):s=-1
            else:continue
            pats.append((d,tuple(s*T[i]*w[i] for i in range(a)),tuple(s*z for z in c)))
        if not pats:continue
        for profile in multisets(pats,target,b):
            UU=tuple(int(T[i]*U[i,j]*T[j]) for i,j in pairs)
            rows=tuple(sorted((w,c,k) for (_,w,c),k in profile))
            # Independently recheck moments and all rows nonzero.
            W=sp.Matrix.hstack(*(sp.Matrix(w) for w,c,k in rows for _ in range(k)))
            C=sp.Matrix.hstack(*(sp.Matrix(c) for w,c,k in rows for _ in range(k)))
            UT=sp.diag(*T)*U*sp.diag(*T)
            assert W*W.T==h*sp.eye(a)-UT**2 and C.rank()==3
            assert all(any(C[i,j] for j in range(b)) for i in range(a))
            yield UU,rows

def run(n,a,out,input_path=None):
    h=n-1;census=defaultdict(list);counts=Counter()
    if input_path:
        for line in open(input_path):
            if not line[0].isdigit():continue
            mask,*p=map(int,line.split());u=mat_from_mask(a,mask)
            assert charpoly(u)==tuple(p)
            census[tuple(p)].append(mask)
    else:
        for mask in range(1<<math.comb(a-1,2)):
            U=mat_from_mask(a,mask);census[charpoly(U)].append(mask)
    found=set()
    for p,masks in sorted(census.items()):
        divs=list(divisors(p,h))
        if not divs:continue
        counts['normalized_matrices']+=len(masks);counts['polynomials']+=1
        todo=set(masks)
        while todo:
            mask=min(todo);u=mat_from_mask(a,mask)
            if input_path:todo.remove(mask)
            else:todo.difference_update(orbit(u))
            counts['switching_classes']+=1
            print('progress',n,a,counts['switching_classes'],p,mask,flush=True,file=__import__('sys').stderr)
            if any((-1)**i*z<0 for i,z in enumerate(charpoly(h*np.eye(a,dtype=np.int64)-u@u))):
                counts['nonpsd']+=1;continue
            U=sp.Matrix(u.tolist())
            for f,fs in divs:
                for P,G in projections(U,f,fs,h):
                    counts['projections']+=1
                    for x in profiles(U,P,G,h):
                        counts['profiles_raw']+=1;found.add(x)
    print(n,a,'char_polynomials',len(census),dict(counts),'profiles_unique',len(found),flush=True)
    if out:
        for U,rows in sorted(found):
            print(n,a,len(rows),*U,*[z for w,c,k in rows for z in (k,*w,*c)],file=out)
    return found

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int,choices=[18,22]);p.add_argument('a',type=int,choices=[5,7,9,11]);p.add_argument('--out');p.add_argument('--input');args=p.parse_args()
    if args.a>7 and not args.input:p.error('larger side requires exact class census input')
    if args.out:
        with open(args.out,'w') as f:run(args.n,args.a,f,args.input)
    else:run(args.n,args.a,None,args.input)
