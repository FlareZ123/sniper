"""Diagnostic for fixed-weight column-polytope lifts.
Requires numpy, scipy. LP is only a construction aid; all lifts checked exactly.
Column vertices enumerated explicitly, so use moderate residual height.
"""
from itertools import combinations
from fractions import Fraction
from math import ceil
import argparse
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix


def construct(R,b,rng):
    h,n=R.shape;g=n-h;k=n//3;l=(b-1)//3
    assert h>=3 and n%3==0 and b%3==1 and 2*(n-b)>=7*h and b*(h+4)<=2*g
    assert np.all(R.sum(axis=1)%3==2)
    t=np.r_[np.ones(b,dtype=np.int64),-np.ones(n-b,dtype=np.int64)]
    assert np.all((R.sum(axis=0)+g*t)%3==2)
    d=(R.sum(axis=1)+4)//3
    eligible=np.zeros((h,n),dtype=bool)
    fixed=np.zeros((h,n),dtype=np.int64)
    fixed[:,:b]=(R[:,:b]==1)
    for i in range(h):
        q=int(np.sum(R[i]==-1));z=int(np.sum(R[i]==0));L=(q+2*z-2)//3
        az=np.flatnonzero(R[i,b:]==0)+b
        if d[i]>0:
            eligible[i,R[i]==1]=True
            eligible[i,az[:L]]=True
        else: eligible[i,az]=True
    vertices=[];prob=np.zeros((h,n),dtype=float)
    prob[:,:b]=fixed[:,:b]
    for j in range(b,n):
        p=np.flatnonzero(R[:,j]==1).tolist();z=np.flatnonzero(R[:,j]==0).tolist()
        H=(len(p)+2*len(z)+2)//3
        assert (len(p)+2*len(z))%3==1
        opts=[]
        for v in range(len(z)+1):
            a=H-2*v
            if 0<=a<=len(p):
                opts.extend(tuple(sorted(P+Z)) for P in combinations(p,a) for Z in combinations(z,v))
        assert opts
        vertices.append(opts)
        if p: prob[p,j]=(len(p)+2)/(3*len(p))
        if z: prob[z,j]=1/3 if p else (len(z)+1)/(3*len(z))
        # p=0, z=3t+2, selected t+1: fraction (z+1)/(3z)
        assert abs(sum(prob[p,j])+2*sum(prob[z,j])-H)<1e-8
    exp=np.sum(prob*eligible,axis=1)
    act=set(range(h));fixed[: , b:]=-1
    initial=exp.copy();iterations=0
    while True:
        iterations+=1;rows=[];cols=[];coeff=[];objective=[];options=[]
        ac=sorted(act);idx={i:n-b+u for u,i in enumerate(ac)}
        c=rng.uniform(-1,1,(h,n))
        for jj,vs in enumerate(vertices):
            j=jj+b
            for v in vs:
                kk=len(options);options.append((j,v));rows.append(jj);cols.append(kk);coeff.append(1.)
                for i in v:
                    if i in idx and eligible[i,j]:rows.append(idx[i]);cols.append(kk);coeff.append(1.)
                objective.append(sum(c[i,j] for i in v))
        A=coo_matrix((coeff,(rows,cols)),shape=(n-b+len(act),len(options))).tocsc()
        rhs=np.r_[np.ones(n-b),[exp[i]-sum(fixed[i,:b]*eligible[i,:b]) for i in ac]]
        sol=linprog(objective,A_eq=A,b_eq=rhs,bounds=(0,1),method='highs-ds')
        assert sol.success,sol.message
        x=np.zeros((h,n));x[:,:b]=fixed[:,:b]
        for (j,v),w in zip(options,sol.x):
            if w>1e-9:
                for i in v:x[i,j]+=w
        # Fix every currently integral coordinate. The proof uses minimal faces;
        # fixing only integral coordinates also preserves each dropped loss bound.
        near0=x<1e-8;near1=x>1-1e-8
        for j in range(b,n):
            zeros=set(np.flatnonzero(near0[:,j]));ones=set(np.flatnonzero(near1[:,j]))
            vs=vertices[j-b];vs=[v for v in vs if not zeros.intersection(v) and ones.issubset(v)]
            assert vs;vertices[j-b]=vs
        frac=~(near0|near1)
        if not np.any(frac):
            avail=np.rint(x).astype(np.int64);break
        loss=np.sum(x*frac*eligible,axis=1)
        drop={i for i in act if loss[i]<2-1e-8}
        assert drop, (loss,act,iterations)
        act-=drop
        assert iterations<=h+1
    assert np.all(np.sum(avail*eligible,axis=1)>initial-2-1e-8)
    X=R.copy()
    for j in range(b,n):
        p=int(np.sum(R[:,j]==1));z=int(np.sum(R[:,j]==0));H=(p+2*z+2)//3
        assert np.sum(avail[:,j]*((R[:,j]==1)+2*(R[:,j]==0)))==H
    for i in range(h):
        p=int(np.sum(R[i]==1));q=int(np.sum(R[i]==-1));z=n-p-q
        L=(q+2*z-2)//3;di=int(d[i]);ap=np.flatnonzero((R[i]==1)&(avail[i]==1)&eligible[i]).tolist();az=np.flatnonzero((R[i]==0)&(avail[i]==1)&eligible[i]).tolist()
        if di>0:
            assert len(ap)+len(az)>=di and len(az)<=L
            a=min(len(ap),di);v=di-a;X[i,ap[:a]]=-2;X[i,az[:v]]=-3
        else:
            ne=(np.flatnonzero(R[i,b:]==-1)+b).tolist();f=min(len(ne),-di);u=-di-f
            assert len(az)>=u
            X[i,ne[:f]]=2;X[i,az[:u]]=3
    assert np.all(X.sum(axis=1)==-4) and np.all(np.maximum(X,0).sum(axis=1)<=2*k-2)
    res=X.sum(axis=0);aa=(g+res[:b]+4)//3;ff=(g-4-res[b:])//3
    assert np.all((g+res[:b]+4)%3==0) and np.all((g-4-res[b:])%3==0)
    assert np.all((0<=aa)&(aa<=g)) and np.all((0<=ff)&(ff<=g))
    def block(deg,sign):
        M=np.full((g,len(deg)),sign,dtype=np.int64);s=0
        for j,m in enumerate(deg):M[(np.arange(m)+s)%g,j]=-2*sign;s=(s+m)%g
        return M[np.argsort(np.sum(M==-2*sign,axis=1),kind='stable')]
    out=np.vstack([np.hstack([block(aa,1),block(ff,-1)]),X]);orig=np.vstack([np.tile(t,(g,1)),R])
    assert np.all((out-orig)%3==0)
    for ax in (0,1):
        assert np.all(out.sum(axis=ax)==-4)
        assert np.all(np.maximum(out,0).sum(axis=ax)<=2*k-2)
    return iterations


def random_residual(n,h,b,rng,prob):
    R=np.zeros((h,n),dtype=np.int64);R[:-1,:-1]=rng.choice(3,(h-1,n-1),p=prob)
    R[:-1,-1]=(2-R[:-1,:-1].sum(axis=1))%3
    t=np.r_[np.ones(b,dtype=np.int64),-np.ones(n-b,dtype=np.int64)]
    R[-1,:]=(2-(n-h)*t-R[:-1,:].sum(axis=0))%3
    assert np.all(R.sum(axis=1)%3==2)
    R[R==2]=-1;return R


def main():
    p=argparse.ArgumentParser();p.add_argument('--cases',type=int,default=80);p.add_argument('--max-h',type=int,default=12);p.add_argument('--seed',type=int,default=711207);args=p.parse_args()
    rng=np.random.default_rng(args.seed);done=0;maxh=0;maxn=0;outside=0;maxiter=0;maxratio=0.
    for t in range(args.cases):
        h=int(rng.integers(3,args.max_h+1));b=int(rng.choice([1,1,1,4,7]));n0=max(ceil(7*h/2+b),ceil(b*(h+4)/2)+h);n=3*ceil(n0/3)+3*int(rng.integers(0,3))
        weights=np.ones(3) if t%4==0 else np.roll([1.,1.,30.],t%3);weights/=weights.sum()
        R=random_residual(n,h,b,rng,weights);it=construct(R,b,rng)
        done+=1;maxh=max(maxh,h);maxn=max(maxn,n);outside+=2*n<h*(b+19);maxiter=max(maxiter,it);maxratio=max(maxratio,h/n)
    print(dict(cases=done,maxh=maxh,maxn=maxn,outside_old_linear=outside,max_rounds=maxiter,max_h_over_n=maxratio,seed=args.seed))

if __name__=='__main__':main()
