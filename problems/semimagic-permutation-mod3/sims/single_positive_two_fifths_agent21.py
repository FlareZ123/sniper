#!/usr/bin/env python3
"""Exact-output diagnostic for the 2n >= 5h+20 single-positive theorem.
SciPy/HiGHS is used only to discover integral residual corrections.
The output verifier checks every entry, congruence, line sum and mass exactly.
"""
import argparse
import random
import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import lil_matrix


def signed(x):
    return (x + 1) % 3 - 1


def instance(n, h, t, rng, mode):
    g = n - h
    assert 0 <= t < h
    a = np.empty((h, n), dtype=np.int64)
    for i in range(t):
        a[i, :] = 1
        a[i, rng.randrange(n)] = 0
    for i in range(t, h-1):
        if mode == 0:
            vals = [rng.choice((-1, 0, 1)) for _ in range(n-1)]
        elif mode == 1:
            vals = [rng.choices((-1,0,1), (1,1,16))[0] for _ in range(n-1)]
        elif mode == 2:
            vals = [rng.choices((-1,0,1), (16,1,1))[0] for _ in range(n-1)]
        else:
            vals = [rng.choices((-1,0,1), (1,16,1))[0] for _ in range(n-1)]
        a[i, :-1] = vals
        a[i, -1] = signed(2-sum(vals))
    target = np.full(n, 2+g, dtype=np.int64)
    target[0] = 2-g
    a[-1] = signed(target-a[:-1].sum(axis=0))
    assert np.all(a.sum(axis=1)%3==2)
    assert np.all(a.sum(axis=0)%3==target%3)
    return a


def construct(a):
    h,n=a.shape; g=n-h; k=n//3
    assert n%3==0 and h>=12 and 2*n>=5*h+20
    p=(a==1).sum(axis=1); q=(a==-1).sum(axis=1); z=(a==0).sum(axis=1)
    d=(p-q+4)//3; L=(q+2*z-2)//3
    assert np.all(3*d==p-q+4) and np.all(3*L==q+2*z-2) and np.all(L>=0)
    cp=(a==1).sum(axis=0); cq=(a==-1).sum(axis=0); cz=(a==0).sum(axis=0)
    H=(cp+2*cz+2)//3
    K=(g+4+int(cp[0])-int(cq[0]))//3
    assert 3*K==g+4+cp[0]-cq[0] and 0<=K<=g
    # Each variable is a downward correction (positive/eligible zero) or an upward negative correction.
    vars=[]
    for i in range(h):
        for j in range(n):
            v=int(a[i,j])
            if d[i]>0 and (v==1 or (j>0 and v==0)):
                vars.append((i,j,-1,1 if v==1 else 2))
            elif d[i]<0 and j>0 and v==-1:
                vars.append((i,j,1,0))
    rows=2*h+2*n
    M=lil_matrix((rows,len(vars)),dtype=float)
    lb=np.zeros(rows); ub=np.zeros(rows)
    lb[:h]=np.abs(d); ub[:h]=np.abs(d)
    ub[h:2*h]=L
    ub[2*h:2*h+n]=H; ub[2*h]=min(K,int(cp[0]))
    ub[2*h+n:]=(cq+2)//3; ub[2*h+n]=0
    for t,(i,j,sgn,w) in enumerate(vars):
        M[i,t]=1
        if sgn==-1:
            M[2*h+j,t]=w
            if w==2:M[h+i,t]=1
        else:M[2*h+n+j,t]=1
    if vars:
        sol=milp(np.zeros(len(vars)), integrality=np.ones(len(vars)), bounds=Bounds(0,1),
                 constraints=LinearConstraint(M.tocsr(),lb,ub),options={'time_limit':30})
        if sol.x is None: raise RuntimeError(f'no witness: status={sol.status}, n={n}, h={h}')
        bits=np.rint(sol.x).astype(np.int64)
        assert np.all((bits==0)|(bits==1))
        counts=np.asarray(M.tocsr()@bits).astype(np.int64)
        assert np.all(counts>=lb) and np.all(counts<=ub)
    else:
        bits=[]
        assert np.all(d==0)
    B=a.copy()
    for bit,(i,j,sgn,w) in zip(bits,vars):
        if bit:B[i,j]+=3*sgn
    assert np.all(B.sum(axis=1)==-4)
    assert np.all(np.maximum(B,0).sum(axis=1)<=2*k-2)
    R=B.sum(axis=0)
    ab=(g+int(R[0])+4)//3
    f=(g-4-R[1:])//3
    assert 3*ab==g+R[0]+4 and 0<=ab<=g
    assert np.all(3*f==g-4-R[1:]) and np.all((0<=f)&(f<=g))
    assert f.sum()-ab==g*(k-2)
    T=np.full((g,n),-1,dtype=np.int64); T[:,0]=1
    cursor=0
    for j,fj in enumerate(f,1):
        for r in range(int(fj)):T[(cursor+r)%g,j]=2
        cursor=(cursor+int(fj))%g
    nup=(T[:,1:]==2).sum(axis=1)
    chosen=np.flatnonzero(nup==k-1)
    assert len(chosen)==ab
    T[chosen,0]=-2
    W=np.vstack((T,B))
    original=np.vstack((np.tile(np.r_[1,np.full(n-1,-1)],(g,1)),a))
    assert np.all((W-original)%3==0)
    assert np.all(W.sum(axis=1)==-4) and np.all(W.sum(axis=0)==-4)
    assert np.all(np.maximum(W,0).sum(axis=1)<=2*k-2)
    assert np.all(np.maximum(W,0).sum(axis=0)<=2*k-2)
    return int(np.sum((q==0)&(z==1))),int(ab),int(np.max(np.maximum(W,0).sum(axis=0)))


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--cases',type=int,default=120);ap.add_argument('--max-h',type=int,default=80);ap.add_argument('--seed',type=int,default=211208)
    a=ap.parse_args(); rng=random.Random(a.seed)
    beyond=0; exc={0:0,1:0,2:0,3:0}; max_n=0; max_h=0
    for i in range(a.cases):
        h=rng.randint(12,a.max_h); n=3*((5*h+25)//6)
        assert 2*n>=5*h+20
        if i%5==4:n+=3*rng.randint(0,5)
        t=[0,1,2,min(3,h-1),h-1][i%5]
        mat=instance(n,h,t,rng,i%4)
        te,ab,mass=construct(mat)
        exc[min(te,3)]+=1; beyond+=h>=n//3; max_n=max(max_n,n);max_h=max(max_h,h)
        if (i+1)%20==0:print(f'PASS {i+1}/{a.cases}',flush=True)
    print(dict(cases=a.cases,beyond_one_third=beyond,exceptional_groups=exc,max_n=max_n,max_h=max_h,seed=a.seed))
if __name__=='__main__':main()
