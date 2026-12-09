#!/usr/bin/env python3
"""Exact all-digit simple Parry E* and strict ordinary-exponent certificates.

Uses Python 3 and SymPy (polynomial gcd only, no floating-point root tests).
The strict-gap search terminates whenever E>E*. In the equality case it need
not terminate; --max-depth reports an inconclusive search, never equality.
"""
import argparse
import json
from fractions import Fraction
import sympy as sp

z=sp.Symbol('z')


def data(t):
    t=tuple(t);m=len(t)
    if m<2 or t[0]<1 or t[-1]<1 or any(x<0 for x in t):
        raise ValueError('require m>=2, nonnegative digits, positive first/last')
    if any(t[k:]>t[:m-k] for k in range(1,m)):
        raise ValueError('not a greedy simple Parry tuple (suffix criterion)')
    d=m-1;ell=next(i for i in range(1,d+1) if t[i:d]==t[:d-i])
    c=t[1:ell]+t[:1]
    H=sp.Poly(1-sum(v*z**(i+1) for i,v in enumerate(t)),z)
    A=sp.Poly(sum(v*z**(i+1) for i,v in enumerate(c)),z)
    B=sp.Poly(1-z**ell,z)
    return t,ell,c,H,A,B


def sign_at_root(f,H):
    """Sign of rational polynomial f at unique root of H in (0,1)."""
    f=f.rem(H)
    if f.is_zero:return 0
    g=H.gcd(f)
    # H has exactly one positive root, simple. A divisor contains it iff
    # its endpoint signs differ. Neither endpoint can be a root of H.
    if g.eval(0)*g.eval(1)<0:return 0
    coeff=[Fraction(v) for v in f.all_coeffs()]
    lo=Fraction(0);hi=Fraction(1)
    while True:
        a=b=coeff[0]
        for v in coeff[1:]:
            c=(a*lo,a*hi,b*lo,b*hi);a=min(c)+v;b=max(c)+v
        if a>0:return 1
        if b<0:return -1
        mid=(lo+hi)/2;value=H.eval(mid)
        if value==0:
            val=f.eval(mid)
            return 1 if val>0 else -1 if val<0 else 0
        if value>0:lo=mid
        else:hi=mid


def generate_certificate(t,max_depth=None):
    t,ell,c,H,A,B=data(t);m=len(t);p=t[0];s=t[-1]
    P=[];Q=[];r=Fraction(-1);attainers=[];strict=False
    n=0
    while max_depth is None or n<=max_depth:
        P.append(int(n<m)+sum(t[j-1]*P[n-j] for j in range(1,min(n,m)+1)))
        Q.append(sum(t[j-1]*Q[n-j] for j in range(1,min(n,m)+1))+
                 sum(c[(n-j-1)%ell] for j in range(min(m,n))))
        cur=Fraction(Q[n],P[n])
        if cur>r:
            r=cur;attainers=[n]
            strict=sign_at_root(r.numerator*B-r.denominator*A,H)>0
        elif cur==r:attainers.append(n)
        a,b=r.numerator,r.denominator
        if strict and n>=m-1 and all(a*P[k]-b*Q[k]>=b*m*p for k in range(n-m+1,n+1)):
            E=p+s+r
            return {'schema':1,'digits':list(t),'least_period':ell,
                    'ratio':[a,b],'E':[E.numerator,E.denominator],
                    'maximizing_depths':attainers,'cutoff':n,
                    'window':[str(a*P[k]-b*Q[k]) for k in range(n-m+1,n+1)]}
        n+=1
    return None


def verify_certificate(cert):
    """Rebuild lengths by the substitution, Q by the periodic convolution."""
    def require(ok):
        if not ok:raise ValueError('invalid strict-gap certificate')
    require(cert['schema']==1)
    t,ell,c,H,A,B=data(cert['digits']);m=len(t);p=t[0];s=t[-1]
    require(cert['least_period']==ell)
    a,b=cert['ratio'];r=Fraction(a,b)
    require(b>0 and (a,b)==(r.numerator,r.denominator))
    require(sign_at_root(a*B-b*A,H)>0)
    E=p+s+r
    require(cert['E']==[E.numerator,E.denominator])
    cutoff=cert['cutoff'];require(cutoff>=m-1)
    lens=[1]*m;P=[];Q=[];ties=[];window=[]
    for n in range(cutoff+1):
        P.append(lens[0])
        q=(Q[n-ell] if n>=ell else 0)+sum(c[j-1]*P[n-j] for j in range(1,min(n,ell)+1))
        Q.append(q);W=a*P[n]-b*q
        require(W>=0)
        if W==0:ties.append(n)
        if n>cutoff-m:window.append(W)
        lens=[t[i]*lens[0]+(lens[i+1] if i+1<m else 0) for i in range(m)]
    require(ties and ties==cert['maximizing_depths'])
    require(all(w>=b*m*p for w in window))
    require(list(map(str,window))==cert['window'])
    return E


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('digits',nargs='*',type=int)
    ap.add_argument('--search',action='store_true',help='search for strict ordinary gap (may not halt on equality)')
    ap.add_argument('--max-depth',type=int)
    ap.add_argument('--output')
    ap.add_argument('--verify')
    args=ap.parse_args()
    if args.verify:
        with open(args.verify) as f:cert=json.load(f)
        for c in cert if isinstance(cert,list) else [cert]:
            print('VERIFIED',c['digits'],verify_certificate(c),c['maximizing_depths'],c['cutoff'])
        return
    t,ell,c,H,A,B=data(args.digits)
    print('least finite-word period:',ell)
    print('E* =',t[0]+t[-1],'+ (',A.as_expr(),') / (',B.as_expr(),')')
    print('where z is the unique root in (0,1) of',H.as_expr())
    if args.search or args.max_depth is not None:
        cert=generate_certificate(t,args.max_depth)
        if cert is None:print('INCONCLUSIVE: no strict-gap certificate through requested depth');return
        E=verify_certificate(cert)
        print('EXACT ORDINARY EXPONENT',E,'attaining depths',cert['maximizing_depths'],'cutoff',cert['cutoff'])
        if args.output:
            with open(args.output,'w') as f:json.dump(cert,f,indent=2);f.write('\n')

if __name__=='__main__':main()
