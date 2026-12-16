"""Finite diagnostics for the all-cutoff bulk phase theorem (not a proof)."""
from fractions import Fraction
from math import comb, factorial
import argparse
import mpmath as mp


def eulerian_rows(N):
    rows=[[1], [1]]
    for n in range(2,N+1):
        a=rows[-1]
        rows.append([(d+1)*(a[d] if d<len(a) else 0)+(n-d)*(a[d-1] if d else 0) for d in range(n)])
    return rows


def cycle_values(N, p, q, rows):
    # t=-p/q; exact scaled values q**m C_m(t), and q**m d/ds C_m(t).
    C=[0,q]; D=[0,0]
    for m in range(2,N+1):
        terms=[a*(-p)**(d+1)*q**(m-d-1) for d,a in enumerate(rows[m-1])]
        C.append(sum(terms)); D.append(sum((d+1)*a for d,a in enumerate(terms)))
    return C,D


def row(N,k,C,D):
    E=[1]+[0]*N; F=[0]*(N+1)
    for n in range(k,N+1):
        for m in range(k,n+1):
            c=comb(n-1,m-1)
            E[n]+=c*C[m]*E[n-m]
            F[n]+=c*(D[m]*E[n-m]+C[m]*F[n-m])
    return E,F


def rough(N,k):
    p=[Fraction(1)]+[Fraction(0)]*N
    acc=Fraction(0)
    for n in range(k,N+1):
        acc+=p[n-k]; p[n]=acc/n
    return p


def main(N):
    mp.mp.dps=100
    rows=eulerian_rows(N)
    ps={k:rough(N,k) for k in range(2,N+1)}
    max_v=max_m=Fraction(0); vc=0
    for k,p in ps.items():
        ds=[abs(p[n+1]-p[n]) for n in range(k,N)]
        for n in range(k,N+1):
            assert Fraction(1,2*k-1)<=p[n]<=Fraction(1,k)
            if n<N:
                assert ds[n-k]<=Fraction(1,k*k*factorial(n//k))
            vc+=1
        max_v=max(max_v,1+k*sum(ds)); max_m=max(max_m,1+sum((n+1)*ds[n-k] for n in range(k,N)))
    count=0; maxerr=mp.mpf(0); maxderr=mp.mpf(0); worst=None
    for p,q in [(1,4),(1,2),(1,1),(2,1),(4,1),(1,10),(10,1)]:
        t=-mp.mpf(p)/q; s=mp.log(-t)
        z=(s+mp.j*mp.pi)/(t-1); r=abs(z); w=z/r; theta=mp.arg(w)
        zprime=1/(t-1)-z*t/(t-1)
        rlog=mp.re(zprime/z); thprime=mp.im(zprime/z)
        C,D=cycle_values(N,p,q,rows)
        H=mp.mpf(0); P=mp.mpc(0); Pprime=mp.mpc(0)
        for k in range(2,N+1):
            m=k-1; H+=mp.mpf(1)/m
            term=mp.mpf(C[m])*z**m/(q**m*factorial(m))
            P+=term
            Pprime+=mp.mpf(D[m])*z**m/(q**m*factorial(m))+m*term*zprime/z
            B=mp.exp(H-P)/(t*z)
            Blogprime=-Pprime-1-zprime/z
            beta=mp.arg(B); betaprime=mp.im(Blogprime); ampprime=mp.re(Blogprime)
            E,F=row(N,k,C,D)
            for n in range(k,N+1):
                prob=mp.mpf(ps[k][n].numerator)/ps[k][n].denominator
                scale=r**n/(q**n*factorial(n)*2*prob*abs(B))
                val=scale*E[n]; deriv=scale*(F[n]+(n*rlog-ampprime)*E[n])
                phase=n*theta-beta
                er=abs(val-mp.cos(phase))*n
                der=abs(deriv+mp.sin(phase)*(n*thprime-betaprime))
                if er>maxerr:
                    maxerr=er; worst=(n,k,p,q)
                maxderr=max(maxderr,der); count+=1
    print(f'variation_cases={vc}, max_kTV={float(max_v):.8f}, max_weighted_TV={float(max_m):.8f}')
    print(f'phase_cases={count}, max_n_abs_error={mp.nstr(maxerr,10)}, worst={worst}, max_derivative_error={mp.nstr(maxderr,10)}')


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--N',type=int,default=80); main(ap.parse_args().N)
