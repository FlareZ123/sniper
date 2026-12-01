#!/usr/bin/env python3
"""Exact overlap-one insertion counts; numerical first-correction diagnostic."""
from math import comb
import mpmath as mp
import argparse

def moments(a,b,c,N):
    f=[1]; counts=[1]; d=a+b+c
    for j in range(1,N+1):
        g=[v*comb(j*d-h-b+a,a) for h,v in enumerate(f)]
        g.reverse(); g.extend([0]*b)
        for _ in range(c):
            v=0
            for i,z in enumerate(g):
                v+=z;g[i]=v
        f=[comb(h+b,b)*g[j*b-h] for h in range(j*b+1)]
        counts.append(sum(f))
    return counts

def constants(a,b,c):
    a,b,c=map(mp.mpf,(a,b,c)); d=a+b+c
    L=mp.beta(1+a/c,1+b/c)
    terms=[]; K=mp.mpf(1); delta=mp.mpf(0)
    for z,w in ((a,b),(b,a)):
        q=1/(c+z); p=c*q; gam=z*q
        C=((1+z/c)*L)**p
        K*=C**(z*(c-1)/(2*c))
        for l in range(1,int(c)):
            K*=mp.gamma((l+gam*(c-l))/c)/mp.gamma(mp.mpf(l)/c)
        delta+=(c-1)*gam/2
        terms.append((p,w*C*(c+z+1)/(2*c+z)*mp.gamma(1+q)/mp.gamma((z+1)*q)))
    p=min(t[0] for t in terms); kappa=sum(t[1] for t in terms if t[0]==p)
    D=d**d*L**c/(c**c*mp.factorial(a)*mp.factorial(b))
    H=(d/c)**mp.mpf('1.5')*(2*mp.pi)**(-(a+b)/2)*L*D*K
    return L,K,delta,p,kappa,D,H

def check(a,b,c,N):
    A=moments(a,b,c,N)
    L,K,delta,p,kappa,D,H=constants(a,b,c)
    print('parameters',a,b,c,'p',mp.nstr(p,10),'kappa',mp.nstr(kappa,15),flush=True)
    for n in [10,25,50,100,200,400,600,1000,1500,2000]:
        if n>N:continue
        j=n+1;d=a+b+c
        log_ratio=(mp.log(A[n])+mp.loggamma(c*j+2)-mp.loggamma(d*j+2)
                   +j*(mp.loggamma(a+1)+mp.loggamma(b+1))
                   -(c*j+1)*mp.log(L)+delta*mp.log(j)-mp.log(K))
        est=mp.expm1(log_ratio)*mp.mpf(j)**p
        print(n,mp.nstr(est,12),flush=True)

if __name__=='__main__':
    mp.mp.dps=50
    parser=argparse.ArgumentParser();parser.add_argument('--N',type=int,default=400)
    parser.add_argument('--case',nargs=3,type=int,action='append')
    args=parser.parse_args()
    assert moments(1,1,3,5)==[1,25,2100,373500,114435000,53727381000]
    for case in args.case or [(1,1,1),(1,1,2),(1,1,3),(1,1,4),(1,1,6),(2,1,3),(3,3,3),(5,1,3)]:
        check(*case,args.N)
