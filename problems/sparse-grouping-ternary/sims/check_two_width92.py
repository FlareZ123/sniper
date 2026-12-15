"""Exact width-one/two construction regression plus independent LP census."""
from fractions import Fraction as F
from itertools import combinations
import argparse


def threshold(m,e,L):
    p=m//2; a=e/m; k=L-1
    assert 1<=L<=p+(m%2)
    u=a*(m-1)*a/(1-a) if m%2 else F(0)
    return (a*(p+k)+u)/(1+2*k*a+u)


def construct(m,e,L):
    a=e/m; p=m//2; k=L-1; P=threshold(m,e,L); R=1-P
    w=a*(m-1)*a*R/(1-a) if m%2 else F(0)
    D=P-p*a-w
    assert D==k*a*(2*R-1) and 0<=D and P<F(1,2)
    A=[]
    for h in range(p):
        x=a+(D if h==0 else 0)
        if h<=k:
            A.extend([x-a*P,a*P])
        else:
            A.extend([a/2,a/2])
    if m%2:
        A.append(w)
    B=[a*R]*(m-1)+[R-(m-1)*a*R]
    return A+B


def check(m,e,L):
    a=e/m; P=threshold(m,e,L); z=construct(m,e,L)
    assert len(z)==2*m and min(z)>0 and sum(z)==1
    assert sum(x<=a*P for x in z)>=L,(m,e,L,z,P)
    for s in range(m+1):
        w=z[s:s+m]
        assert min(w)>=a*sum(w),(m,e,L,s,z)
    for j in range(m):
        assert sum(z[2*j:2*j+2])>=a,(m,e,L,j,z)
    assert 2*e*P<e
    return a*P


def lp(m,e,L):
    import numpy as np
    from scipy.optimize import linprog
    n=2*m; a=float(e/m); A=[]; b=[]
    for s in range(m+1):
        for i in range(s,s+m):
            row=np.zeros(n+1); row[s:s+m]=a; row[i]-=1
            A.append(row); b.append(0.)
    for j in range(m):
        row=np.zeros(n+1); row[2*j:2*j+2]=-1
        A.append(row); b.append(-a)
    eq=np.ones(n+1); eq[-1]=0
    cost=np.zeros(n+1); cost[-1]=1
    best=float('inf'); count=0
    # Deliberately include subsets in both halves, only quotient reflection.
    for comb in combinations(range(n),L):
        if comb>tuple(n-1-i for i in comb[::-1]):
            continue
        C=list(A); d=list(b)
        for i in comb:
            row=np.zeros(n+1); row[i]=1; row[-1]=-1
            C.append(row); d.append(0.)
        res=linprog(cost,A_ub=C,b_ub=d,A_eq=[eq],b_eq=[1.],
                    bounds=[(0,None)]*(n+1),method='highs')
        assert res.success,(m,e,L,comb,res.message)
        best=min(best,res.fun); count+=1
    return best,count


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--exact-max',type=int,default=50)
    parser.add_argument('--lp-max',type=int,default=6)
    args=parser.parse_args()
    exact=0
    for m in range(2,args.exact_max+1):
        for e in [F(1,3),1-F(1,m),1-F(1,2*m),1-F(1,100*m)]:
            for L in range(1,(m+1)//2+1):
                check(m,e,L); exact+=1
    print('Exact rational constructions:',exact,flush=True)
    cases=subsets=0
    for m in range(2,args.lp_max+1):
        for e in [1-F(1,m),1-F(1,100*m)]:
            for L in range(1,(m+1)//2+1):
                val=check(m,e,L); best,k=lp(m,e,L)
                assert abs(float(val)-best)<1e-8,(m,e,L,val,best)
                cases+=1; subsets+=k
    print('Independent exhaustive LP:',cases,'cases',subsets,'subsets',flush=True)


if __name__=='__main__':
    main()
