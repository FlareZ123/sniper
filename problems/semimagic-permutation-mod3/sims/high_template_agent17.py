#!/usr/bin/env python3
"""Construct an S=-4 lift using the high-full-template theorem.

Input is a residual h-by-n ternary array and a template with b positive
entries followed by n-b negatives; g=n-h copies complete the array.
Uses scipy's sparse LP ONLY to find a sparse mixture of column choices.
Every returned integer lift is verified exactly; the existence proof is
independent of the numerical optimizer. No solver infeasibility is evidence.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from random import Random
import argparse
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix


def choices(col):
    """Feasible correction subsets with uniform exact marginals."""
    P = [i for i, a in enumerate(col) if a == 1]
    Z = [i for i, a in enumerate(col) if a == 0]
    p, z = len(P), len(Z)
    H = (p + 2*z + 2)//3
    assert p+2*z+2 == 3*H
    t, r = divmod(z, 3)
    if p == 0:
        sizes = [(0, (z+1)//3, Fraction(1))]
    else:
        sizes = [(min(p,H-2*t), t, Fraction(3-r,3))]
        if r:
            sizes.append((min(p,H-2*(t+1)),t+1,Fraction(r,3)))
    options = Counter()
    for a,v,w in sizes:
        assert 0<=a<=p and 0<=v<=z and a+2*v<=H
        for i,j in product(range(max(1,p)),range(max(1,z))):
            pp = tuple(sorted(P[(i+k)%p] for k in range(a)))
            zz = tuple(sorted(Z[(j+k)%z] for k in range(v)))
            options[pp,zz] += w/Fraction(max(1,p)*max(1,z))
    assert sum(options.values()) == 1
    for i in P:
        assert sum(w for (pp,zz),w in options.items() if i in pp)==Fraction(p+2,3*p)
    for i in Z:
        assert sum(w for (pp,zz),w in options.items() if i in zz)>=Fraction(1,3)
    return list(options.items())


def balanced_columns(g, degrees):
    """Cyclic slots: column degrees exactly prescribed; rows differ by <=1."""
    M = [[0]*len(degrees) for _ in range(g)]
    at=0
    for j,d in enumerate(degrees):
        assert 0<=d<=g
        for l in range(d): M[(at+l)%g][j]=1
        at=(at+d)%g
    assert max(map(sum,M))-min(map(sum,M))<=1
    return M


def construct(residual,b):
    h=len(residual); n=len(residual[0]); g=n-h; k=n//3; ell=(b-1)//3
    assert n%3==0 and b%3==1 and h>=2 and g>=3*h+4 and b*(h+4)<=2*g
    assert 2*n>=6*h*h+h*(b+4) and n-2*b+4>=6*h
    assert all(len(r)==n and sum(r)%3==2 for r in residual)
    assert all(((g if j<b else -g)+sum(r[j] for r in residual))%3==2 for j in range(n))
    # Column simplex coordinates and 2h exact expected availability totals.
    opts=[choices([r[j] for r in residual]) for j in range(b,n)]
    C=n-b; rr=[]; cc=[]; vals=[]; rhs=[Fraction(1)]*C+[Fraction(0)]*(2*h)
    flat=[]
    for j,oo in enumerate(opts):
        for (pp,zz),w in oo:
            t=len(flat);flat.append((j,pp,zz))
            rr.append(j);cc.append(t);vals.append(1)
            for i in pp:
                for r in (C+i,C+h+i):
                    rr.append(r);cc.append(t);vals.append(1);rhs[r]+=w
            for i in zz:
                r=C+h+i;rr.append(r);cc.append(t);vals.append(1);rhs[r]+=w
    mat=coo_matrix((vals,(rr,cc)),shape=(C+2*h,len(flat))).tocsr()
    # Dual simplex returns an extreme point. The mathematical guarantee uses
    # exact LP; this diagnostic checks support size and integer outputs.
    ans=linprog(np.zeros(len(flat)),A_eq=mat,b_eq=np.array(rhs,dtype=float),
                bounds=(0,None),method='highs-ds')
    assert ans.success,ans.message
    chosen=[[] for _ in opts]
    for w,(j,pp,zz) in zip(ans.x,flat):
        if w>1e-8: chosen[j].append((w,pp,zz))
    assert all(chosen)
    assert sum(len(v)>1 for v in chosen)<=2*h
    pos=[set(j for j in range(b) if residual[i][j]==1) for i in range(h)]
    zero=[set() for _ in range(h)]
    for j,oo in enumerate(chosen,b):
        _,pp,zz=max(oo)
        for i in pp:pos[i].add(j)
        for i in zz:zero[i].add(j)
    R=[r.copy() for r in residual]
    for i,r in enumerate(residual):
        p=r.count(1);q=r.count(-1);z=r.count(0)
        d=(p-q+4)//3;L=(q+2*z-2)//3
        assert L>=0 and 3*d==p-q+4
        if d>0:
            a=min(len(pos[i]),d);v=d-a
            assert v<=L and v<=len(zero[i]),(i,p,q,z,d,L,a,v)
            for j in sorted(pos[i])[:a]:R[i][j]=-2
            for j in sorted(zero[i])[:v]:R[i][j]=-3
        elif d<0:
            jj=[j for j in range(b,n) if r[j]==-1]
            f=min(len(jj),-d);u=-d-f
            assert u<=len(zero[i])
            assert u<=(p+2*z+2)//3
            for j in jj[:f]:R[i][j]=2
            for j in sorted(zero[i])[:u]:R[i][j]=3
        assert sum(R[i])==-4
        assert sum(max(v,0) for v in R[i])<=2*k-2
    rs=list(map(sum,zip(*R)))
    aa=[(g+rs[j]+4)//3 for j in range(b)]
    ff=[(g-4-rs[j])//3 for j in range(b,n)]
    assert all(3*a==g+rs[j]+4 for j,a in enumerate(aa))
    assert all(3*f==g-4-rs[j] for j,f in enumerate(ff,b))
    assert sum(aa)<=g*(ell+1)
    BB=balanced_columns(g,aa);CC=balanced_columns(g,ff)
    assert sum(ff)==sum(aa)+g*(k-2*ell-2)
    BB.sort(key=sum);CC.sort(key=sum)
    T=[[1-3*x for x in br]+[-1+3*x for x in cr] for br,cr in zip(BB,CC)]
    M=T+R
    A=[[1]*b+[-1]*(n-b) for _ in range(g)]+residual
    assert all((u-v)%3==0 for r,s in zip(M,A) for u,v in zip(r,s))
    for line in M+list(map(list,zip(*M))):
        assert sum(line)==-4 and sum(max(x,0) for x in line)<=2*k-2
    return M


def random_residual(n,h,b,rng,style):
    """Random residual matrices, including sparse and correlated examples."""
    g=n-h
    R=[[0]*n for _ in range(h)]
    weights=[(1,1,1),(1,8,1),(8,1,1),(1,1,8),(2,5,7)]
    for i in range(h-1):
        w=weights[(style+i)%len(weights)] if style>=5 else weights[style]
        for j in range(n-1):R[i][j]=rng.choices([-1,0,1],w)[0]
        R[i][-1]=(2-sum(R[i][:-1])+1)%3-1
    for j in range(n):R[-1][j]=(2-(g if j<b else -g)-sum(R[i][j] for i in range(h-1))+1)%3-1
    assert all(sum(r)%3==2 for r in R)
    return R


def run(num=50):
    rng=Random(17053); checked=0
    for h in range(2,7):
        for b in (1,4,7):
            n=max(3*h*h+(h*(b+4)+1)//2,4*h+4,(b*(h+4)+1)//2+h,2*b+1+h,2*b+6*h-4)
            n=(n+2)//3*3
            for t in range(num):
                R=random_residual(n,h,b,rng,t%8)
                construct(R,b);checked+=1
            print(f'h={h} b={b} n={n}: checked {checked}',flush=True)
    print('PASS',checked,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--cases',type=int,default=5)
    run(p.parse_args().cases)
