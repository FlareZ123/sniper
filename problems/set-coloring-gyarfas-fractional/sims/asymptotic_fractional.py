"""Exact-rational diagnostics for the asymptotic lower and upper bounds."""
from fractions import Fraction as F
from math import comb, prod
from fractional_hull_agent44 import upper_hull


def limpoint(p,r):
    return F(1,r), 1-prod(F(r-j,r) for j in range(p))


def parameters(p,lam):
    r=p-1
    while True:
        x,y=limpoint(p,r);z,w=limpoint(p,r+1)
        if y/x < lam <= w/z:
            mu=(y-w)/(x-z);nu=y-mu*x
            return r,mu,nu,(lam-mu)/nu
        r+=1


def finite(n,p,lam):
    N,M=comb(n,2),comb(n,p)
    H=upper_hull(n,p)
    vals=[(F(N,a),F(N*h,M*a)) for a,h in H if a]
    candidates=[A for A,B in vals if B>=lam]
    for (A,B),(C,D) in zip(vals, vals[1:]):
        if D<lam<B:
            candidates.append(((lam-D)*A+(B-lam)*C)/(B-D))
    return min(candidates)


def main():
    checks=0
    for p in range(3,8):
        Q=comb(p,2)
        test=[F(p-1)+F(Q-(p-1),3),F(p-1)+F(2*(Q-(p-1)),3)]
        test.extend(limpoint(p,r)[1]/limpoint(p,r)[0] for r in [p,p+2])
        for lam in test:
            r,mu,nu,L=parameters(p,lam)
            C=(mu*(L-1)-Q*(L-lam))/nu
            assert C>=0
            vals=[]
            for n in [100,200,400]:
                v=finite(n,p,lam)
                theta=prod(F(n-j,n) for j in range(p))
                den=nu+mu/n-1+theta
                if den>0:
                    lower=(theta*lam-mu*(1-F(1,n)))/den
                    assert lower<=v<=L,(n,p,lam,lower,v,L)
                    checks+=1
                vals.append(float((v-L+C/n)*n*n))
            print(p,str(lam),'r',r,'limit',str(L),'C',float(C),'n² remainder',vals)
    print('PASS exact bound comparisons:',checks)


if __name__=='__main__':
    main()
