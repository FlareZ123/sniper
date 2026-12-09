#!/usr/bin/env python3
"""Exact sufficient certificates for Kneser component/cut minimax.

The analytic proof is effective-kneser-threshold-agent17.md. This script
checks finite hypotheses, not the underlying combinatorial theorem or novelty.
All comparisons use integers/Fraction; floating point only formats summaries.
"""
from argparse import ArgumentParser
from fractions import Fraction as Q
from math import comb
import json


def ceilq(x):
    return -(-x.numerator // x.denominator)


class Kneser:
    def __init__(self, k, n):
        assert n > 2*k and k >= 4
        self.k, self.n, self.h = k, n, n-2*k
        self.N, self.d = comb(n, k), comb(n-k, k)
        self.alpha, self.b = comb(n-1, k-1), comb(n-k-1, k-1)
        self.M = self.N-self.alpha
        self.r = Q(self.b,self.d)
        self.gap = self.r-self.r**3
        self.p = Q(self.alpha+1,self.N)

    def sparse(self, u, ell=None):
        k,n,N,d,b=self.k,self.n,self.N,self.d,self.b
        if ell is not None:
            assert 0<=ell<k
            return min(Q(1), Q(u*comb(n,ell)*d+N*comb(n-k-ell-1,k-ell-1),N*d))
        c, v, best = 1, b, N*d
        ud = u*d
        for l in range(k):
            value = ud*c+N*v
            if value<best:
                best=value
            if l+1<k:
                c=c*(n-l)//(l+1)
                v=v*(k-l-1)//(n-k-l-1)
        return Q(best,N*d)

    def rounding(self, s0, l0=None, l1=None):
        E0=self.sparse(s0,l0)
        delta=self.p*E0/self.gap
        coarse=9*self.n*delta+Q(1,self.N**2)
        sharpened=coarse<=Q(1,2*self.n)
        U1=ceilq(self.N*(2*delta if sharpened else coarse))
        E1=self.sparse(U1,l1)
        return delta,U1,E1,sharpened

    def local(self, preset=False):
        k,n,b,d,alpha=self.k,self.n,self.b,self.d,self.alpha
        assert 237*k <= 100*n <= 238*k
        L=ceilq(Q(21*b,20))
        U2=ceilq(Q(40*alpha,b))
        delta,U1,E1,sharpened=self.rounding(L,k//5 if preset else None,k//180 if preset else None)
        E2=self.sparse(U2,k//40 if preset else None)
        Ecut=self.sparse(6*b,k//5 if preset else None)
        shadow=comb(k+k//2,k)*b>=20*alpha
        charge=Q(24,k)+Q(1,20)+9*(k+1)*Q(2,3)**(k//20+1)
        checks={
            'elementary_range': k>=25 and b>=20,
            'rounding': delta<=Q(1,1000*n),
            'first_bootstrap': E1<=Q(1,5),
            'exceptional_charge': E2<=Q(1,1000),
            'shadow_size': shadow,
            'weighted_charge': charge<1,
            'capacity': Ecut<=Q(1,32),
        }
        B=(b-1)*(d-2)+2
        return {'k':k,'n':n,'passed':all(checks.values()),'checks':checks,
                'delta':float(delta),'sharpened':sharpened,'E1':float(E1),'E2':float(E2),'Ecut':float(Ecut),
                'charge':float(charge),'threshold_equality':B>=self.M}

    def upper(self,preset=False):
        k,n,b=self.k,self.n,self.b
        assert 238*k<=100*n and n<=5*k
        if preset:
            l0,l1=(k//10,k//300) if n<=3*k else (k//30,k//500)
        else:
            l0=l1=None
        delta,U1,E1,sharpened=self.rounding((b+1)//2,l0,l1)
        g_over_d=1-Q(k*(k-1),(n-k)*(n-k-1))
        R=Q(self.b*self.d,self.M)
        checks={'rounding':delta<=Q(1,1000*n),'one_good':E1<self.r/2,
                'capacity':g_over_d*Q(self.alpha,2*self.N)*R>=1,
                'threshold_equality':(b-1)*(self.d-2)+2>=self.M}
        return {'k':k,'n':n,'passed':all(checks.values()),'checks':checks,
                'delta':float(delta),'sharpened':sharpened,'E1':float(E1)}


def log_bounds(x, terms=80):
    """Rational enclosure, with geometric tail bound for atanh series."""
    x=Q(x)
    shift=0
    if x>=2:
        while x>=2: x/=2; shift+=1
    y=(x-1)/(x+1)
    partial=2*sum((y**(2*j+1)/Q(2*j+1) for j in range(terms)),Q(0))
    err=2*abs(y)**(2*terms+1)/(Q(2*terms+1)*(1-y*y))
    if shift:
        y2=Q(1,3)
        p2=2*sum((y2**(2*j+1)/Q(2*j+1) for j in range(80)),Q(0))
        e2=2*y2**161/(161*(1-y2*y2))
        return partial-err+shift*(p2-e2),partial+err+shift*(p2+e2)
    return partial-err,partial+err


def linear_log_bounds(terms):
    lo=hi=Q(0)
    for coeff,x in terms:
        a,b=log_bounds(x)
        lo+=min(coeff*a,coeff*b); hi+=max(coeff*a,coeff*b)
    return lo,hi


def H_bounds(a):
    return linear_log_bounds([(1+a,1+a),(-a,a)])


def J_bounds(a):
    return linear_log_bounds([(2+a,2+a),(-2*(1+a),1+a),(a,a)])


def L_bounds(c):
    return linear_log_bounds([(3*(c-1),c-1),(-2*(c-2),c-2),(-c,c)])


def check_constants():
    checks={
        'local_entropy_gap': H_bounds(Q(49,100))[0]>Q(94,100) and J_bounds(Q(37,100))[1]<Q(82,100),
        'rate_lower': L_bounds(Q(237,100))[1]<-Q(3,200),
        'rate_upper': L_bounds(Q(238,100))[0]>Q(1,200),
        'entropy_local':J_bounds(Q(38,100))[0]>Q(4,5),
        'entropy_upper_1':J_bounds(Q(1))[0]>Q(13,25),
        'entropy_upper_2':J_bounds(Q(3))[0]>Q(1,4),
        'log_local_36':log_bounds(36)[1]<Q(18,5),
        'log_local_1286':log_bounds(1286)[1]<Q(36,5),
        'log_local_286':log_bounds(286)[1]<6,
        'log_upper_90':log_bounds(90)[1]<Q(9,2),
        'log_upper_2700':log_bounds(2700)[1]<8,
        'log_upper_450':log_bounds(450)[1]<Q(31,5),
        'log_upper_7500':log_bounds(7500)[1]<9,
        'log_r_local':log_bounds(Q(137,100))[0]>Q(31,100),
        'log_r_upper_1':log_bounds(Q(138,100))[0]>Q(8,25),
        'log_r_upper_2':log_bounds(2)[0]>Q(69,100),
        'log_2': log_bounds(2)[0]>Q(1,2),
        'log_4_3': log_bounds(Q(4,3))[0]>Q(1,4),
        'short_incidence': Q(38,100)/(Q(37,100)**2/Q(138,100)-Q(1,20))<8,
    }
    assert all(checks.values()),checks
    return checks


def main():
    p=ArgumentParser();p.add_argument('--k',type=int);p.add_argument('--n',type=int)
    p.add_argument('--preset',action='store_true');p.add_argument('--scan',nargs=2,type=int)
    p.add_argument('--upper',action='store_true');p.add_argument('--constants',action='store_true')
    args=p.parse_args()
    if args.constants: print(json.dumps(check_constants(),sort_keys=True))
    if args.k is not None:
        x=Kneser(args.k,args.n); print(json.dumps(x.upper(args.preset) if args.upper else x.local(args.preset),sort_keys=True))
    if args.scan:
        lo,hi=args.scan; tested=passed=0; fail_counts={}; first_all=None; failed_k=[]
        first_pass=None
        for k in range(lo,hi+1):
            ns=range((237*k+99)//100,238*k//100+1)
            anyn=False; allpass=True
            for n in ns:
                anyn=True; tested+=1; q=Kneser(k,n).local(args.preset)
                if q['passed']:
                    passed+=1
                    if first_pass is None: first_pass=[k,n]
                else:
                    allpass=False
                    for name,v in q['checks'].items():
                        if not v: fail_counts[name]=fail_counts.get(name,0)+1
            if anyn and not allpass: failed_k.append(k); first_all=None
            elif anyn and first_all is None: first_all=k
        print(json.dumps({'tested':tested,'passed':passed,'first_pass':first_pass,
                          'last_failed_k':max(failed_k,default=None),'first_all_after_last_failure':first_all,
                          'fail_counts':fail_counts,'range':[lo,hi]},sort_keys=True))


if __name__=='__main__':main()
