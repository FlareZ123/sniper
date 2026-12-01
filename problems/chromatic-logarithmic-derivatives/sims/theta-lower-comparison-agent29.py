#!/usr/bin/env python3
"""Independent exact jets for the lower comparison and tree-ratio limit."""
from fractions import Fraction as Q
from math import comb, factorial


def mul(u, v):
    n = len(u)
    return tuple(sum(u[i] * v[j-i] for i in range(j+1)) for j in range(n))


def add(u, v):
    return tuple(a+b for a,b in zip(u,v))


def scale(u, c):
    return tuple(c*a for a in u)


def power(u, n):
    r = (1,) + (0,)*(len(u)-1)
    for _ in range(n):
        r = mul(r,u)
    return r


def var(q,k):
    return (q,1)+(0,)*(k-1)


def theta_jet(q,s,k):
    a,b=(0,)*(k+1),(1,)+(0,)*k
    for _ in range(1,s):
        a,b=mul(var(q-1,k),b),add(a,mul(var(q-2,k),b))
    return mul(var(q,k),add(power(a,3),mul(var(q-1,k),power(b,3))))


def log_derivative(jet):
    """k-th logarithmic derivative, real log of absolute value locally."""
    k=len(jet)-1
    h=[Q(z)/jet[0] for z in jet]
    L=[0]
    for j in range(1,k+1):
        L.append(j*h[j]-sum(h[j-i]*L[i] for i in range(1,j)))
    return factorial(k-1)*L[k]


def tree_difference(q,s,k):
    g=theta_jet(q,s,k)
    t=mul(var(q,k),power(var(q-1,k),3*s-2))
    return log_derivative(g)-log_derivative(t)


def at_zero(s,k):
    # H/y^2 has no zero at y=0.  In x=-y coordinates its coefficients
    # have alternating signs; subtract log (1-x)^(3s-2).
    c=tuple((-1)**i*(comb(3*s,i+2)-3*(comb(s+1,i+2) if i+2<=s+1 else 0)+(i==0)) for i in range(k+1))
    return log_derivative(c)+(3*s-2)*factorial(k-1)


def main():
    assert at_zero(19,3)==Q(-9557299026,1083206683)
    assert at_zero(7,4)==Q(-10950961194,260144641)
    s,p,q=20,1,500
    a=p+q;b=p+2*q
    C0=a**60-3*q**39*a**21+q**58*a*b
    C1=-60*a**59+63*q**39*a**20-q**58*(a+b)
    C2=1770*a**58-630*q**39*a**19+q**58
    C3=-34220*a**57+3990*q**39*a**18
    N=(3*C3*C0*C0-3*C1*C2*C0+C1**3+2*C0**3)*a**3+58*C0**3
    den=C0**3*a**3
    assert C0>0 and 2*q**3*N < -den
    D=tree_difference(Q(-1,q),s,3)
    assert D==Q(2*q**3*N,den)<-1
    print('finite lower comparison: T_20, x=-1/500, k=3; difference=',float(D))
    print('removable x=0 limits:',at_zero(19,3),at_zero(7,4))
    # Exact positivity of tree comparison at order 2, diagnostic only.
    count=0
    for s in range(2,31):
        for y in (Q(1,100),Q(1,11),Q(1,2),Q(1),Q(4),Q(10)):
            assert tree_difference(-y,s,2)>0
            count+=1
    print(count,'exact second-order positive diagnostics; witness PASS')


if __name__=='__main__':main()
