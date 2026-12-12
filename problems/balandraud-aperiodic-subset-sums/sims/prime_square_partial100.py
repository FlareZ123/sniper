#!/usr/bin/env python3
"""Exact scalar checks for prime-square exponent 29^2 and 31^2.
No floating decisions, no set census, no external dependencies.
The analytic hypotheses and finite-to-unbounded bridge are in the manuscript.
"""
from fractions import Fraction as Q
from itertools import accumulate
from math import isqrt

P = (29, 31)
SCALE = 910

def F(m): return 1+(m+1)**2//4

def ceil_div(a,b): return (a+b-1)//b

def clog(n,d=1): return (ceil_div(n,d)-1).bit_length()

def center(j,r): return (j+r//2)%r-r//2

def exp_lower(x):
    term = total = Q(1)
    for i in range(1,81):
        term = term*x/i
        total += term
    return total

def eneg_upper(x): return 1/exp_lower(x)

def dense_rows(M):
    lo = max(1,isqrt(2*(M+1))-2)
    while 2*F(lo) <= M+1: lo += 1
    assert 2*F(lo-1) <= M+1
    return range(lo,isqrt(4*M-1)+1)

def costs(r,k):
    vals = sorted(j*j+(center(k*j,r)**2 if k else 0)
                  for j in range(-(r//2),r//2+1))
    return vals,list(accumulate(vals,initial=0))

def packed(n,C,table):
    vals,pre = table
    q,t = divmod(n,C)
    assert 0 <= n <= C*len(vals)
    return C*pre[q] + (t*vals[q] if t else 0)

def check_constants():
    assert Q(223,71)**2 > Q(493,50) > Q(49,5)
    assert exp_lower(Q(1733,2500)) > 2
    assert Q(1733,2500)*SCALE < 64*Q(493,50)
    assert Q(193,1000)**2*27 > 1
    assert Q(11,51) < Q(216,1000)
    assert Q(1,5)*(1+Q(1,29)) < Q(216,1000)
    assert Q(591,1000)**2 > Q(10,29)
    assert Q(5,6)**2 > Q(20,29)
    assert Q(5,8)-Q(1,5) > Q(2,5)
    assert Q(5,8)-Q(10,7*29) > Q(23,40)
    assert Q(23,40)**2*Q(29,10)+Q(23,40)>Q(3,2)
    assert Q(71,120)**2 > Q(10,29)
    x=Q(21,20)-Q(2,29)
    assert x*x*Q(29,40)+x/2 > 1
    assert Q(27,25)**2 > Q(16,15)**2*Q(50,49)
    for p,slo,shi,lp in ((29,Q(538,100),Q(539,100),Q(27,8)),
                         (31,Q(556,100),Q(557,100),Q(7,2))):
        assert slo*slo < p < shi*shi and exp_lower(lp) > p
        # All larger D in each class have smaller D/p^(D/2).
        for r,D,m0,R in ((p,4,Q(7,5)*p**2,Q(27,5)),
                         (p,5,Q(7,5)*p**2*slo,4+Q(7,5)*shi),
                         (p*p,6,Q(7,5)*p**3,4+Q(7,5)*p)):
            gap=Q(784,625)/R-Q(1,r)
            assert gap>0 and gap**2 > Q(27,25)**2*D*lp/m0,(p,D)

def check_d3(p):
    M=p**3
    units=tuple(range(1,9))
    tables={}
    for r in (p,p*p):
        ratios={abs(center(a*pow(b,-1,r),r)) for a in units for b in units if a!=b}
        tables[r]=(costs(r,0),[costs(r,k) for k in sorted(ratios)])
    rows=0
    for m in dense_rows(M):
        U=Q(0)
        n=m-p+2
        for r,count in ((p,p*p-1),(p*p,M-p*p)):
            C=M//(r*p)
            e0=packed(n,C,tables[r][0])
            e2=min(packed(n,C,t) for t in tables[r][1])
            U+=Q(count,len(units))*(eneg_upper(Q(493*e0,50*r*r))+
                          (len(units)-1)*eneg_upper(Q(493*e2,100*r*r)))
        d=min(M-1,F(m)-1)
        assert U<Q(M-d,d),(p,m,'eight-orbit Fourier')
        rows+=1
    return rows

def energy(M,r,m):
    d=min(M-1,F(m)-1)
    return min(2*r*r*clog((M-1)**64),r*r*clog(((M-1)*d)**64,(M-d)**64))

def weights(r,A,n):
    u=ceil_div(5*A,SCALE*n)
    J=min((r-1)//2,isqrt(u-1))
    s2=J*(J+1)*(2*J+1)//6
    s4=J*(J+1)*(2*J+1)*(3*J*J+3*J-1)//30
    W=(2*J+1)*u*u-4*u*s2+2*s4
    V=SCALE*n*u-A
    assert V>0 and W>0
    return V*V,SCALE*SCALE*W

def check_d4(p):
    M=p**4;h=r=p*p
    rows=0
    for m in dense_rows(M):
        ell=ceil_div(F(m),h)
        A=energy(M,r,m)
        for t in range(1,p+1):
            s=max(ceil_div(ell-1,F(t)-1),ceil_div(p-1,t))
            B=2*t*s
            if 4*B>m: continue
            n=m-(p-2)-B
            V,W=weights(r,A,n)
            if V>W*((t+1)//2)*n: break
        else: raise AssertionError((p,m,'partial oriented batches'))
        rows+=1
    return rows

if __name__=='__main__':
    check_constants()
    n3=n4=0
    for p in P:
        a,b=check_d3(p),check_d4(p)
        print(p,'D3',a,'D4',b,flush=True)
        n3+=a;n4+=b
    print('PASS',n3,n4,n3+n4)
