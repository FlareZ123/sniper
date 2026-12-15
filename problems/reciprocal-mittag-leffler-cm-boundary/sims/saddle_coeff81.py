#!/usr/bin/env python3
"""Exact Gaussian saddle coefficients, no numerical integrations.
The expansion is formal in s=lambda^(-1/2); X is a standard Gaussian.
"""
from fractions import Fraction as F
import argparse

# Complex rationals represented by a pair of fractions.
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def mul(x,y): return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def scale(x,k): return (x[0]*k,x[1]*k)
def ipow(k): return [(F(1),F(0)),(F(0),F(1)),(F(-1),F(0)),(F(0),F(-1))][k%4]
def poly_add(a,b):
    out=dict(a)
    for k,v in b.items(): out[k]=add(out.get(k,(F(0),F(0))),v)
    return {k:v for k,v in out.items() if v != (0,0)}
def poly_mul(a,b,n):
    out={}
    for (i,j),v in a.items():
        for (k,l),w in b.items():
            if i+k<=n: out[(i+k,j+l)]=add(out.get((i+k,j+l),(F(0),F(0))),mul(v,w))
    return {k:v for k,v in out.items() if v!=(0,0)}
def poly_scale(a,k): return {ij:scale(v,k) for ij,v in a.items()}
def moment(k):
    if k%2:return 0
    v=1
    for n in range(1,k,2): v*=n
    return v

def coeff(r,n):
    """r=0 for CDF-like inverse, r=1 for its time derivative.
    Returns coefficients through lambda^-n."""
    N=2*n
    H={(k-2,k):scale(ipow(k),F((-1)**k,k*(k-1))) for k in range(3,N+3)}
    P={(0,0):(F(1),F(0))}; power=P
    for k in range(1,N+1):
        power=poly_scale(poly_mul(power,H,N),F(1,k))
        P=poly_add(P,power)
    if r==0:
        Q={(k,k):scale(ipow(k),(-1)**k) for k in range(N+1)}
    elif r==1:
        Q={(0,0):(F(1),F(0))}
    else: raise ValueError('r must be 0 or 1')
    P=poly_mul(P,Q,N)
    ans=[]
    for j in range(N+1):
        val=(F(0),F(0))
        for (k,l),v in P.items():
            if k==j: val=add(val,scale(v,moment(l)))
        assert val[1]==0
        if j%2: assert val[0]==0
        else: ans.append(val[0])
    return ans

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('-n',type=int,default=5);ap.add_argument('--numeric',action='store_true');a=ap.parse_args()
    A0=coeff(0,a.n);A1=coeff(1,a.n)
    assert A0[0]==A1[0]==1
    if a.n>=1: assert A0[1]==F(-11,24) and A1[1]==F(1,24)
    if a.n>=2: assert A0[2]==F(769,1152) and A1[2]==F(-23,1152)
    for r,A in enumerate([A0,A1]):
        print('r=',r,'coefficients:',', '.join(str(x) for x in A))
    if a.numeric:
        import mpmath as mp
        mp.mp.dps=70
        assert a.n>=5
        for lam in [20,50,100]:
            for r,cs in enumerate([A0,A1]):
                def f(t):
                    u=t/mp.sqrt(lam);z=1+1j*u
                    phi=1j*u-z*mp.log(z)
                    return mp.re(z**(r-1)*mp.exp(-lam*phi))
                v=mp.sqrt(2/mp.pi)*mp.quad(f,[0,1,4,8,16,mp.inf])
                partial=sum(mp.mpf(q.numerator)/q.denominator/lam**i for i,q in enumerate(cs[:5]))
                scaled=abs(v-partial)*lam**5
                expected=abs(mp.mpf(cs[5].numerator)/cs[5].denominator)
                # Nonrigorous diagnostic, not an asymptotic proof or interval certificate.
                assert scaled < 2*expected
                print(f'lambda={lam}, r={r}, A={mp.nstr(v,25)}, scaled error={mp.nstr(scaled,12)}, next={mp.nstr(expected,12)}')
