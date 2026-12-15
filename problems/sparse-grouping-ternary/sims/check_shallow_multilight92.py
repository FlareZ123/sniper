"""Exact construction regression and independent numerical LP census.

The LP is diagnostic, not a proof. Its constraints are all windows directly;
it does not use the recurrence in the analytic upper bound.
"""
from fractions import Fraction as F
from itertools import combinations
import argparse


def candidates(m,r,e,L):
    n=m+r; a=e/m; lam=1-a; eta=1-e; b=m-r
    if L==n:
        return {'all':F(n)}
    if L==n-1:
        return {'one':r+1/a}
    out={'S':2/a-b}
    if L<=r:
        j=L-1; q=r-j; c=m-q; R=lam**q/(lam**q-eta)
        out['A']=j+1/a+(1-c*a)*R/a
    if L<r:
        q=r-L; R=lam**q/(lam**q-eta)
        out['B']=1/a+(1-b*a)*R/a
    return out


def construct(m,r,e,L,k):
    n=m+r; a=e/m; eta=1-e; lam=1-a; b=m-r
    if k=='all':
        return [F(1)]*n
    if k=='one':
        return [F(1)]*(n-1)+[1/a-(m-1)]
    if k=='S':
        z=[F(1)]*n
        z[0]=z[m]=1/a-(m-1)
        return z
    j=L-1 if k=='A' else L
    q=r-j; R=lam**q/(lam**q-eta)
    S=1/a; T=S*R; y=a*T
    P=[F(1)]*j
    if k=='B':
        P[0]=j*y-(j-1)
    U=[y+(1-y)*lam**t for t in range(q)]
    C=[y]*(r-1)+[y+lam**q*(T-S)]
    return P+U+[y]*b+C


def check(m,r,e,L):
    n=m+r; a=e/m; opts=candidates(m,r,e,L)
    for k,M in opts.items():
        z=construct(m,r,e,L,k)
        assert len(z)==n and sum(z)==M and min(z)>0,(m,r,e,L,k,z,M)
        assert sum(x<=1 for x in z)>=L,(m,r,e,L,k,z)
        for j in range(r+1):
            w=z[j:j+m]
            assert min(w)>=a*sum(w),(m,r,e,L,k,z,j)
    # Agreement with A70's independently established one-light formula.
    if L==1:
        v=(1-a)**r; u=v-(1-e)
        assert max(opts.values())==(u+(1-(m-r)*a)*v)/(a*u)
    # Agreement with A70's all-count m+1 formula.
    if r==1 and L<n:
        d=1-(m-1)*a
        target=(1-a*d)/(a*(1-d)) if L==1 else (1+a)/a if L==m else (1+d)/a
        assert max(opts.values())==target
    return max(opts.values())


def lp(m,r,e,L):
    import numpy as np
    from scipy.optimize import linprog
    n=m+r; a=float(e/m); A=[]
    for j in range(r+1):
        for i in range(j,j+m):
            row=np.zeros(n); row[j:j+m]=a; row[i]-=1
            A.append(row)
    A=np.array(A); b=np.zeros(len(A)); best=0; count=0
    for comb in combinations(range(n),L):
        if comb>tuple(n-1-i for i in comb[::-1]):
            continue
        ss=set(comb)
        res=linprog(-np.ones(n),A_ub=A,b_ub=b,
                    bounds=[(0,1 if i in ss else None) for i in range(n)],method='highs')
        assert res.success,(m,r,e,L,comb,res.message)
        best=max(best,-res.fun); count+=1
    return best,count


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--exact-max',type=int,default=20)
    parser.add_argument('--lp-max',type=int,default=5)
    args=parser.parse_args()
    count=0
    for m in range(2,args.exact_max+1):
        for r in range(1,m):
            for e in [F(1,3),1-F(1,m),1-F(1,2*m),1-F(1,100*m)]:
                for L in range(1,m+r+1):
                    check(m,r,e,L); count+=1
    print('Exact construction and A70 overlap checks:',count,flush=True)
    count=cases=0
    for m in range(2,args.lp_max+1):
        for r in range(1,m):
            for e in [1-F(1,m),1-F(1,100*m)]:
                for L in range(1,m+r+1):
                    ans=check(m,r,e,L); best,k=lp(m,r,e,L)
                    assert abs(float(ans)-best)<1e-7,(m,r,e,L,float(ans),best)
                    count+=k; cases+=1
    print('Independent exhaustive LP comparisons:',cases,'capped subsets:',count,flush=True)


if __name__=='__main__':
    main()
