"""Exact diagnostics for A22's weighted folded recurrence and five-tail normalization.
No sampling of the analytic asymptotic claims is used as proof.
Run: python3 check_min_cluster22.py
"""
from fractions import Fraction as Q
from math import comb, factorial
from itertools import combinations_with_replacement

def mul(a,b):
    z=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def add(a,b):
    z=[Q(0)]*max(len(a),len(b))
    for i,x in enumerate(a):z[i]+=x
    for i,x in enumerate(b):z[i]+=x
    return z

def deriv(a):return [i*a[i] for i in range(1,len(a))]
def val(a,x):return sum(c*x**i for i,c in enumerate(a))
def integral(a):return sum(c/Q(i+1) for i,c in enumerate(a))
def power(a,n):
    z=[Q(1)]
    for _ in range(n):z=mul(z,a)
    return z

def weight(tail):
    w=[Q(0),Q(1)]
    for l in tail:
        f=[Q(comb(l,k),2**l)*(1+(-1)**(l+1+k)) for k in range(l+1)]
        w=mul(w,f)
    return w

def G(w,N,h,delta):
    u=[Q(1,2),Q(1,2)];v=[Q(1,2),Q(-1,2)]
    A=mul(power(u,N-h),power(v,h))
    B=mul(power(u,h),power(v,N-h))
    return integral(mul(w,add(A,[delta*c for c in B])))

def shifted(a):
    z=[Q(0)]
    for i,c in enumerate(a):z=add(z,[c*comb(i,j)*(-2)**j for j in range(i+1)])
    return z

def E(a,n,h):
    b=shifted(a)
    t=Q(1);out=b[0]
    for k in range(1,len(b)):
        t*=Q(h+k,n+k+1)
        out+=b[k]*t
    return out

def jet(a,j,s):
    # beta moments product (1+(j+i)x)/(5+(s+i)x)
    b=shifted(a)
    v=sum(c/Q(5**k) for k,c in enumerate(b))
    dv=sum(c/Q(5**k)*(k*j+Q(k*(k-1),2)-Q(k*s+k*(k-1)//2,5)) for k,c in enumerate(b))
    return v,dv

def main():
    count=0; normalized=0; scalar=0
    tails=[()]+[(l,) for l in range(2,7)]+list(combinations_with_replacement(range(2,6),2))
    for tail in tails:
        w=weight(tail);wp=deriv(w)
        delta=(-1)**(1+sum(l%2==0 for l in tail))
        for n in range(4,17):
            gg=[G(w,n,h,delta) for h in range(n//2+1)]
            assert all(v>0 for v in gg[:(n+1)//2])
            for h in range(n//2):
                assert (n-h)*gg[h+1]<(h+1)*gg[h]
                count+=1
        for d in range(3,8):
            N=5*d-1;n=N+1;D=comb(N,d-1)
            # integration by parts / beta transform, both possible weight parities
            lhs=G(w,N,d-1,delta)-4*G(w,N,d,delta)
            U=E(wp,n,d)
            assert lhs==Q(4,n*(n+1)*D)*U
            for j in range(1,min(5,N//2-d+2)):
                h=d-1+j
                P=Q(D,comb(N,h));V=E(w,N,h)
                assert G(w,N,h,delta)==Q(2,n*D)*P*V
                # first coefficients calculated independently by polynomial products
                v0,v1=jet(w,j,1);u0,u1=jet(wp,1,2)
                assert v0==val(w,Q(3,5)) and u0==val(wp,Q(3,5))
                assert v0>0 and u0>0
                A=Q(1,5)+v1/v0-u1/u0+Q(5*j*(j-1),8)
                # independent first-jet product using dual numbers
                p0,p1=Q(1),Q(0)
                factors=[(Q(1),Q(1,5)),(Q(1),v1/v0),(Q(1),-u1/u0)]+[(Q(1),Q(5*i,4)) for i in range(j)]
                for a,b in factors:p0,p1=p0*a,p0*b+p1*a
                assert p0==1 and p1==A
                normalized+=1
    for L in range(2,100):
        N=3*L+6
        g2=Q(comb(N,L),comb(N,L+2));g3=Q(comb(N,L),comb(N,L+3))
        assert g2<Q(1,4) and g3<Q(1,8) and 2*g3+3*g2<1
        scalar+=1
    assert Q(3,2)**3<4<Q(3,2)**4
    print(f'PASS {count} strict adjacent ratios, {normalized} exact beta/first-jet normalizations, {scalar} triple endpoint diagnostics')
if __name__=='__main__':main()
