#!/usr/bin/env python3
"""Certified limiting fixed-defect pattern exclusion.
All exclusions are exact Fraction arithmetic. NumPy Newton only proposes an
exact rational point; the strong-concavity residual certificate encloses any
possible stationary point, independently of numerical convergence.
"""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter
import sys, time
import numpy as np


def rref(rows, n):
    a=[list(map(F,row)) for row in rows]; m=len(a); p=0; piv=[]
    for j in range(n):
        q=next((i for i in range(p,m) if a[i][j]),None)
        if q is None: continue
        a[p],a[q]=a[q],a[p]; z=a[p][j];a[p]=[x/z for x in a[p]]
        for i in range(m):
            if i==p or not a[i][j]:continue
            z=a[i][j];a[i]=[x-z*y for x,y in zip(a[i],a[p])]
        piv.append(j);p+=1
        if p==m:break
    if any(row[-1] for row in a[p:]):return None,None
    return tuple(tuple(row) for row in a[:p]),tuple(piv)


def solve_square(a,b):
    n=len(b)
    rr,piv=rref([list(row)+[x] for row,x in zip(a,b)],n)
    if rr is None or len(piv)!=n:return None
    return [row[-1] for row in rr]


def affine(rr,piv,r):
    free=[j for j in range(r) if j not in piv]; d=len(free)
    c=[F(0)]*r;N=[[F(0)]*d for _ in range(r)]
    for j,f in enumerate(free):N[f][j]=F(1)
    for row,p in zip(rr,piv):c[p]=row[-1];N[p]=[-row[f] for f in free]
    return c,N,free


def at(c,N,y):return [z+sum(a*b for a,b in zip(row,y)) for z,row in zip(c,N)]


def box_vertex(c,N,r):
    d=len(N[0])
    if not d:return [] if all(1<=x<=r for x in c) else None
    # A nonempty compact d-dimensional box intersection has a vertex with
    # d independent active coordinate equalities (also if lower-dimensional).
    for ix in combinations(range(r),d):
        A=[N[i] for i in ix]
        for ends in product((1,r),repeat=d):
            y=solve_square(A,[F(b)-c[i] for b,i in zip(ends,ix)])
            if y is not None and all(1<=x<=r for x in at(c,N,y)):return y
    return None


def enclosure(rr,piv,r):
    c,N,free=affine(rr,piv,r);d=len(free);y0=box_vertex(c,N,r)
    if y0 is None:return None,'empty_box'
    if not d:
        w0=c;eps=F(0)
    else:
        # Numeric proposal only. The exact affine reconstruction and residual
        # bound below are the sole correctness premises.
        cf=np.array(c,dtype=float);nf=np.array(N,dtype=float);y=np.array(y0,dtype=float)
        for it in range(100):
            w=cf+nf@y; grad=nf.T@(1/w)
            if np.max(abs(grad))<1e-13:break
            hh=nf.T@((1/w**2)[:,None]*nf)
            step=np.linalg.solve(hh,grad); lam=1.
            old=np.sum(np.log(w)); slope=np.dot(grad,step)
            while True:
                z=cf+nf@(y+lam*step)
                if min(z)>0 and np.sum(np.log(z))>=old+1e-4*lam*slope-1e-14:break
                lam*=.5
                if lam<1e-12:break
            y=y+lam*step
        w0=at(c,N,[F(round(float(x)*10**13),10**13) for x in y])
        assert all(0<x<=r for x in w0),('bad rational proposal',rr,w0)
        R=[list(row[:-1]) for row in rr];rec=[1/x for x in w0]
        dot=lambda a,b:sum(x*y for x,y in zip(a,b))
        coeff=solve_square([[dot(a,b) for b in R] for a in R],[dot(a,rec) for a in R])
        assert coeff is not None
        v=[sum(l*row[i] for l,row in zip(coeff,R)) for i in range(r)]
        eps=r**3*max(abs(a-b) for a,b in zip(rec,v))
        assert eps<F(1,10**6),('residual too large',rr,eps)
    # Every candidate w* in the affine space with reciprocal vector in the
    # row span is within eps in sup norm. Intersect with [1,r].
    lo=[max(F(1),w-eps) for w in w0];hi=[min(F(r),w+eps) for w in w0]
    if any(a>b for a,b in zip(lo,hi)):return None,'outside_box'
    # Outward rounding to a rational grid merely coalesces permuted boxes.
    D=10**8
    box=tuple(sorted((F((a*D).numerator//(a*D).denominator,D),
                      F(-((-b*D).numerator//(-b*D).denominator),D))
                     for a,b in zip(lo,hi)))
    assert all(0<a<=b for a,b in box)
    return box,'enclosed'


def antichains(r):
    full=(1<<r)-1
    def rec(cand,cur,union):
        if union==full:yield cur
        for i,a in enumerate(cand):
            yield from rec([b for b in cand[i+1:] if a&b!=a and a&b!=b],cur+(a,),union|a)
    return rec(list(range(1,full)),(),0)


def exclude_box(box,r):
    # All endpoints are multiples of 1/D. Eliminate beta from (M),(Q):
    # 2*r*(3+A)^2*E2 = (H0+r)*[(3+A)*(W0+r^2)+(H0+r)].
    # Both sides are monotone in each positive scalar, so integer endpoint
    # arithmetic certifies disjoint intervals without Fraction in the mask loop.
    D=10**8
    lo,hi=zip(*box); al=sum(1/x for x in hi);au=sum(1/x for x in lo)
    cl=3+al;cu=3+au;cn,cd=cl.numerator,cl.denominator;dn,dd=cu.numerator,cu.denominator
    l=[int(x*D) for x in lo];u=[int(x*D) for x in hi]
    assert all(F(a,D)==b for a,b in zip(l,lo)) and all(F(a,D)==b for a,b in zip(u,hi))
    wl=sum(l)+r*r*D;wu=sum(u)+r*r*D;rd=r*D
    es=list(combinations(range(r),2));n=len(es)
    hls=[0];hus=[0];els=[0];eus=[0]
    for a,b in es:
        hls += [h+l[a]+l[b] for h in hls]
        hus += [h+u[a]+u[b] for h in hus]
        els += [e+l[a]*l[b] for e in els]
        eus += [e+u[a]*u[b] for e in eus]
    cnt=Counter();remaining=[]
    ml=r*cn*D;mu=r*dn*D*(r+2)*cd;mr=(cn-cd)*dd
    lf=2*r*cn*cn*dd;uf=2*r*dn*dn*cd;cd2=cd*cd;dd2=dd*dd
    for m,(hl,hu,el,eu) in enumerate(zip(hls,hus,els,eus)):
        hl+=rd;hu+=rd
        if ml>hu*cd or mu<mr*hl:cnt['mean']+=1;continue
        # Strict disjointness of the cleared equality intervals.
        if uf*eu < hl*(cn*wl+hl*cd)*dd2:cnt['moment_low']+=1
        elif lf*el > hu*(dn*wu+hu*dd)*cd2:cnt['moment_high']+=1
        else:remaining.append(m);cnt['survivor']+=1
    assert sum(cnt.values())==1<<n
    return cnt,remaining


def rank_of(A):
    n=len(A[0]);rr,piv=rref([list(row)+[0] for row in A],n)
    assert rr is not None
    return len(piv)


def full_column_solution(A,b):
    n=len(A[0]);rr,piv=rref([list(row)+[y] for row,y in zip(A,b)],n)
    if rr is None or len(piv)!=n:return None
    return [row[-1] for row in rr]


def feasible_support(A,b,all_support=True):
    # The nonnegative solution polytope contains a first row sum pi=1.
    # Every vertex has independent positive columns; extend to a column basis.
    n=len(A[0]);rank=rank_of(A);good=set()
    for ix in combinations(range(n),rank):
        sol=full_column_solution([[row[i] for i in ix] for row in A],b)
        if sol is not None and min(sol)>=0:
            if not all_support:return True
            good.update(i for i,x in zip(ix,sol) if x>0)
            if len(good)==n:break
    return good if all_support else False


def possible_types(w):
    r=len(w)
    ns=[tuple((X>>i)&1 for i in range(r)) for X in range(1,(1<<r)-1)
        if sum(w[i] for i in range(r) if X>>i&1)==r]
    # If w_i=1, alpha_i=1 forces that label in every positive type.
    ns=[x for x in ns if all(wi!=1 or xi for wi,xi in zip(w,x))]
    # Singleton w_a=r occurs with probability 1/r. A label with alpha_b
    # =1-1/r must occur in every other positive type.
    for a,wa in enumerate(w):
        if wa==r:
            ns=[x for x in ns if x[a] or all(wb!=F(r,r-1) or x[b] for b,wb in enumerate(w))]
    if not ns:return []
    A=[[1]*len(ns)]+[[x[i] for x in ns] for i in range(r)]
    good=feasible_support(A,[F(1)]+[1/x for x in w])
    return [x for i,x in enumerate(ns) if i in good]


def spectral_mask(w,H,beta,ns):
    r=len(w)
    if not ns:return 'convex'
    if beta==1:
        A=[[1]*len(ns)]+[[x[i] for x in ns] for i in range(r)]+[[x[i]*x[j] for x in ns] for i,j in H]
        b=[F(1)]+[1/x for x in w]+[1/(w[i]*w[j]) for i,j in H]
        if not feasible_support(A,b,False):return 'covariance'
    # Kernel of the limiting scaled positive semidefinite Gram matrix.
    rr,piv=rref([[wi*xi-1 for wi,xi in zip(w,x)]+[0] for x in ns],r)
    _,N,free=affine(rr,piv,r)
    E=set(H);missing=[(i,j) for i in range(r) for j in range(i+1,r) if (i,j) not in E]
    if not missing:return 'kernel'
    A=[];b=[]
    for v in zip(*N):
        for i in range(r):
            A.append([v[j if i==k else k] if i in (k,j) else 0 for k,j in missing]);b.append(-(w[i]-1)*v[i])
    # Existence of a symmetric matrix with fixed diagonal and kernel is
    # a linear necessary condition; PSD itself need not be checked here.
    rr,piv=rref([row+[y] for row,y in zip(A,b)],len(missing))
    if rr is None:return 'kernel'
    return 'survivor'


def residual_spectral(survivors,r):
    cnt=Counter();remaining=[]
    for box,P,masks in survivors:
        assert all(a==b for a,b in box), 'nondegenerate surviving interval needs further work'
        w=tuple(a for a,b in box);A=sum(1/x for x in w);W=sum(w);es=list(combinations(range(r),2))
        ns=possible_types(w)
        for m in masks:
            H=[e for i,e in enumerate(es) if m>>i&1]
            h=sum(w[i]+w[j] for i,j in H);e=sum(w[i]*w[j] for i,j in H)
            beta=r*(3+A)/(h+r)
            assert (2+A)/(r+2)<=beta<=1 and 2*beta*e==W+r*r+r/beta
            status=spectral_mask(w,H,beta,ns);cnt[status]+=1
            if status=='survivor':remaining.append((w,m,beta))
    print('r',r,'spectral',dict(cnt),'remaining',remaining,flush=True)
    return remaining


def main(r,repfile=None):
    assert 2<=r<=6
    start=time.monotonic();seen=set();boxes={};cnt=Counter()
    if repfile:
        with open(repfile) as f:
            supports=[tuple(a for a in range(1,(1<<r)-1) if int(line)&(1<<a)) for line in f if line.strip()]
        for P in supports:
            assert all(a&b!=a and a&b!=b for a,b in combinations(P,2))
            un=0
            for a in P:un|=a
            assert un==(1<<r)-1
    else:supports=antichains(r)
    for P in supports:
        cnt['covering_antichains']+=1
        rr,piv=rref([[int(bool(a&(1<<i))) for i in range(r)]+[r] for a in P],r)
        if rr is None:cnt['inconsistent_supports']+=1;continue
        if rr in seen:continue
        seen.add(rr);cnt['affine_spaces']+=1
        box,status=enclosure(rr,piv,r);cnt[status]+=1
        if box is not None:boxes.setdefault(box,P)
    print('r',r,'affine',dict(cnt),'distinct_boxes',len(boxes),'seconds',round(time.monotonic()-start,3),flush=True)
    total=Counter();survivors=[]
    for j,(box,P) in enumerate(boxes.items()):
        c,rem=exclude_box(box,r);total.update(c)
        if rem:survivors.append((box,P,rem));print('UNEXCLUDED',box,P,rem,flush=True)
    print('r',r,'mask_checks',dict(total),'remaining_boxes',len(survivors),'seconds',round(time.monotonic()-start,3),flush=True)
    if r==5:assert not survivors, 'unexcluded boxes require further work'
    if r==6:
        rem=residual_spectral(survivors,r)
        assert rem==[((F(1),F(1),F(1),F(3),F(3),F(3)),4060,F(1))], 'unexpected residual'
        # The unique residual is excluded analytically in the manuscript.

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 5,sys.argv[2] if len(sys.argv)>2 else None)
