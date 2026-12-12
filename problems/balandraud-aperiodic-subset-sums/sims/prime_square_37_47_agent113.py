#!/usr/bin/env python3
"""Exact scalar closure of the p=37,41,43,47 prime-square cases."""
from fractions import Fraction
from math import isqrt
from itertools import accumulate

def need(m): return (m+1)**2//4+1
def ceil_div(a,b): return (a+b-1)//b
def clog(n,d=1): return (ceil_div(n,d)-1).bit_length()
def energy(M,r,b):
    D=min(M-1,need(b)-1)
    return min(2*r*r*clog((M-1)**64),r*r*clog(((M-1)*D)**64,(M-D)**64))
SCALE=910

def weights(r,A,n):
    u=ceil_div(5*A,SCALE*n)
    J=min((r-1)//2,isqrt(u-1))
    s2=J*(J+1)*(2*J+1)//6
    s4=J*(J+1)*(2*J+1)*(3*J*J+3*J-1)//30
    W=(2*J+1)*u*u-4*u*s2+2*s4
    V=SCALE*n*u-A
    assert V>0 and W>0
    return V*V,SCALE**2*W

def intervals(M):
    lo=isqrt(2*(M+1))-2
    while need(lo)<=(M+1)//2: lo+=1
    assert need(lo-1)<=(M+1)//2
    hi=isqrt(4*M-1)
    width=max(1,isqrt(M)//1000)
    for a in range(lo,hi+1,width):
        yield a,min(hi,a+width-1)

def center(j,r): return (j+r//2)%r-r//2

def sorted_costs(r,k):
    v=sorted(j*j+(center(k*j,r)**2 if k else 0)
             for j in range(-(r//2),r//2+1))
    return v,list(accumulate(v,initial=0))

def packed(n,C,costs):
    v,s=costs
    q,t=divmod(n,C)
    assert q<len(v) or (q==len(v) and t==0)
    return C*s[q]+(t*v[q] if t else 0)

def exp_negative_upper(x):
    # Positive Taylor terms give a rational lower bound on exp(x).
    v=s=Fraction(1)
    for j in range(1,81):
        v=v*x/j
        s+=v
    return 1/s

def test_d3(p):
    M=p**3
    tables={r:[sorted_costs(r,k) for k in (0,2,4)] for r in (p,p*p)}
    count=0
    for a,b in intervals(M):
        n=a-p+2
        U=Fraction(0)
        for r,num in ((p,p*p-1),(p*p,M-p*p)):
            E0,E2,E4=[packed(n,M//(r*p),t) for t in tables[r]]
            v=exp_negative_upper(Fraction(49*E0,5*r*r))
            w=exp_negative_upper(Fraction(49*min(E2,E4),10*r*r))
            U+=Fraction(num,3)*(v+2*w)
        D=min(M-1,need(b)-1)
        assert U<Fraction(M-D,D),(p,a,b,'triple orbit')
        count+=1
    return count

def test_d4(p):
    M=p**4;h=p*p;r=p*p
    count=0
    for a,b in intervals(M):
        A=energy(M,r,b)
        for t in range(1,p+1):
            s=(h-1)//(need(t)-1)+1; B=2*t*s
            if 8*B>3*a: continue
            n=a-B;V,W=weights(r,A,n)
            if V>W*((t+1)//2)*n: break
        else: raise AssertionError((p,a,b,'oriented batches'))
        count+=1
    return count

def main():
    n3=n4=0
    for p in (37,41,43,47):
        c3=test_d3(p);c4=test_d4(p)
        print(p,'D3',c3,'D4',c4,flush=True)
        n3+=c3;n4+=c4
    print('PASS',n3,n4,n3+n4)
if __name__=='__main__':main()
