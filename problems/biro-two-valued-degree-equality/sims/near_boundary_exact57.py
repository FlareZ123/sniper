#!/usr/bin/env python3
"""Exact positive-defect reconstruction, using normalized residual constants.
All coefficients are in F_p. No external dependencies. See manuscript.
The self-test checks the two recurrences and a literal F_19 equality fiber;
it is not a census of positive-defect indicators.
"""
from itertools import product
from math import gcd
from random import Random


def trim(a):
    a = list(a)
    while a and a[-1] == 0:
        a.pop()
    return a


def coef(a, i):
    return a[i] if 0 <= i < len(a) else 0


def add(a, b, p, k=1):
    return trim([(coef(a, i)+k*coef(b, i)) % p for i in range(max(len(a),len(b)))])


def scale(a, k, p):
    return trim([k*x % p for x in a])


def mul(a, b, p, n=None):
    if not a or not b:
        return []
    m = len(a)+len(b)-1 if n is None else min(n,len(a)+len(b)-1)
    z = [0]*m
    for i, x in enumerate(a[:m]):
        for j, y in enumerate(b[:m-i]):
            z[i+j] = (z[i+j]+x*y) % p
    return trim(z)


def power(a, k, p, n):
    z = [1]
    for _ in range(k):
        z = mul(z,a,p,n)
    return z


def delta(a,p):
    return trim([i*x%p for i,x in enumerate(a)])


def series_div(a,b,p,n):
    z=[]
    inv=pow(b[0],-1,p)
    for i in range(n):
        z.append((coef(a,i)-sum(b[j]*z[i-j] for j in range(1,min(i+1,len(b)))))*inv%p)
    return z


def divrem(a,b,p):
    a=trim(a); b=trim(b)
    if not b:
        raise ZeroDivisionError
    q=[0]*max(0,len(a)-len(b)+1)
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        d=len(a)-len(b); c=a[-1]*inv%p; q[d]=c
        for i,x in enumerate(b):
            a[d+i]=(a[d+i]-c*x)%p
        a=trim(a)
    return trim(q),a


def wronskian(t5,t6,p):
    return add(scale(mul(t5,delta(t6,p),p),5,p),scale(mul(t6,delta(t5,p),p),6,p),p,-1)


def ode_coeff(s,A,B,h,p,n):
    # Coefficient n of S^4(A S-B)(delta S+h S), no C term.
    return coef(mul(mul(power(s,4,p,n+1),add(mul(A,s,p,n+1),B,p,-1),p,n+1),add(delta(s,p),scale(s,h,p),p),p,n+1),n)


def prefix(A,B,C,w,h,p,M):
    """A[0]=B[0]=1, C is the polynomial after dividing C1 by x^w."""
    assert A[0]==B[0]==1 and w>0
    s=[1]; ih=pow(h,-1,p)
    for n in range(1,M+1):
        s.append(-(ode_coeff(s,A,B,h,p,n)+coef(C,n-w))*ih%p)
    return s


def gamma_from_z(z0,e,h,p):
    num=-z0*(5*h+e)*(6*h+e)
    den=10*e*h*(h+e)*(16*h+3*e)
    return num*pow(den%p,-1,p)%p


def high_completion(slow,gamma,e,h,p):
    """Use N_A coefficients zero from e onward; slow has length e."""
    assert len(slow)==e and slow[0]==1
    s=list(slow); c=(h+e)*pow(3,-1,p)%p
    inv5=pow(5,-1,p)
    for n in range(e,h):
        known=coef(power(s,5,p,n+1),n)
        corr=gamma*(c-(n-e))*s[n-e]*5*h*pow((5*h+n)%p,-1,p)%p
        s.append(-(known+corr)*inv5%p)
    return s


def recover(A,B,C,p,t,h,k):
    """Return every literal root polynomial from one normalized residual tuple.
    The necessary-condition filters can only reject non-witness tuples.
    """
    e=t-4*h; w=2*e-h; eps=int(t==p-1); J=e-w
    assert w>0 and e>11*w+14 and e-w<=k and 2*k<=2*e+w
    assert (4*e+w-3*k)%2==0
    q5=(4*e+w-3*k)//2; q6=(2*e+w-k)//2; dw=(5*k-4*e+w)//2
    d5=k-e+2*w; d6=2*(k-e+w); dz=2*e+w-2*k
    A=trim(A); B=trim(B); C=trim(C)
    if len(A)!=d5+1 or len(B)!=d6+1 or A[0]!=1 or B[0]!=1 or not C or not C[0] or len(C)>dz+w+eps+1:
        return []
    m=max(q5,q6); s=prefix(A,B,C,w,h,p,m)
    t5=power(s,5,p,q5+1); t6=power(s,6,p,q6+1)
    if len(t5)!=q5+1 or len(t6)!=q6+1:
        return []
    W=wronskian(t5,t6,p)
    if len(W)!=e+dz+1 or any(W[:e]) or not W[e]:
        return []
    Z=W[e:]
    slow=series_div(t6,t5,p,e)
    if slow[:m+1]!=s or power(slow,5,p,e)!=t5 or power(slow,6,p,e)!=t6:
        return []
    # Recover common scalar and both small residual factors, using exact identities.
    D=add(mul(A,t6,p),mul(B,t5,p),p,-1)
    if len(D)<=w or any(D[:w]) or not D[w]:
        return []
    c=-Z[0]*pow(30*h*D[w]%p,-1,p)%p
    N,rem=divrem(scale(D[w:],-30*h*c,p),Z,p)
    if rem or len(N)!=dw+1 or N[0]!=1:
        return []
    E,rem=divrem(scale(C,30*c,p),Z,p)
    if rem or not E or E[0]!=1 or len(E)>w+eps+1:
        return []
    for j,T,Pj in [(5,t5,A),(6,t6,B)]:
        Nj=add(T,scale(delta(T,p),pow(j*h%p,-1,p),p),p)
        if add(mul(N,Nj,p),mul(E,T,p),p,-1)!=[0]*J+scale(Pj,c,p):
            return []
    gamma=gamma_from_z(Z[0],e,h,p)
    S=trim(high_completion(slow,gamma,e,h,p))
    a=(4*e-w-k)//2; b=a+h; rho=(2*e+k-w)//2
    if len(S)!=a+1 or len(power(S,4,p,h))>e+eps+1 or len(power(S,2,p,h))!=rho+1:
        return []
    # Check the other high reciprocal identity as a cheap further filter.
    S2=power(S,2,p,h); S6=power(S,6,p,h)
    NR=add(S6,scale(delta(S6,p),pow(6*h%p,-1,p),p),p)
    correction=scale(add(scale(S2,2*(h+e)*pow(3,-1,p),p),delta(S2,p),p,-1),gamma,p)
    NR=trim(add(NR,[0]*e+correction,p,-1)[:h])
    if NR!=add(t6,scale(delta(t6,p),pow(6*h%p,-1,p),p),p):
        return []
    # Exact unreversed remainder constant gives beta itself, without root extraction.
    v=t-b; u=v-b
    nr_top=coef(NR,q6)
    beta=-3*nr_top*pow(((v-4*u)*gamma*S[-1]**2)%p,-1,p)%p
    if not beta or pow(beta,4,p)!=(-4*h*gamma)*pow(12*S[-1]**4%p,-1,p)%p:
        return []
    na_top=t5[-1]*(1+q5*pow(5*h%p,-1,p))%p
    if na_top!=-pow(beta,-2,p)*b*gamma*S[-1]*pow(3,-1,p)%p:
        return []
    origA=scale(S[::-1],-pow(S[-1],-1,p),p)
    f=scale(origA,pow(beta,-1,p),p)+[0]*(b-a-1)+[1]
    if divrem([p-1]+[0]*(t-1)+[1],f,p)[1]:
        return []
    d=t
    for i,x in enumerate(f):
        if x:d=gcd(d,i)
    return [f] if d==1 else []


def enumerate_factors(p,t,h,k):
    e=t-4*h; w=2*e-h; eps=int(t==p-1)
    d5=k-e+2*w; d6=2*(k-e+w); dz=2*e+w-2*k
    for aa in product(range(p),repeat=d5):
        if d5 and not aa[-1]:continue
        for bb in product(range(p),repeat=d6):
            if d6 and not bb[-1]:continue
            for cc in product(range(p),repeat=dz+w+eps+1):
                if cc[0]:yield from recover([1,*aa],[1,*bb],cc,p,t,h,k)


def selftest():
    rng=Random(5719)
    # Recurrence synthetic tests: C=-ODE to required precision; force ord C>=w.
    for _ in range(120):
        p=1009; h=53; w=rng.randrange(1,5); M=20
        s=[1]+[rng.randrange(p) for _ in range(M)]
        A=[1]+[rng.randrange(p) for _ in range(5)]
        B=(mul(A,s,p,w)+[0]*w)[:w]+[rng.randrange(p) for _ in range(4)]
        C=[-ode_coeff(s,A,B,h,p,n)%p for n in range(w,M+1)]
        assert prefix(A,B,C,w,h,p,M)==s
    # High-precision identity at a real equality fiber, even though its e is small.
    p=19;t=18;h=4;e=2;fiber=[1,4,16,14,9,17,15];b=len(fiber);v=t-b;u=v-b
    F=[1]
    for a in fiber:F=mul(F,[-a%p,1],p)
    G,rem=divrem([p-1]+[0]*(t-1)+[1],F,p);assert not rem
    P0=F[:-1];Q0=G[:-1];R=add(Q0,[0]*u+P0,p)
    beta=R[0];alpha=pow(beta,-2,p);r=scale(R,pow(beta,-1,p),p);A=scale(P0,beta,p)
    T=add(scale(mul(r,A,p),2*u-v,p),scale(mul(r,delta(A,p),p),2,p),p)
    T=add(T,mul(A,delta(r,p),p),p,-1)
    K=scale(add(T,[2*u-v],p),pow(3,-1,p),p);gamma=pow(K[-1],-1,p)
    LA=add(delta(A,p),mul(K,A,p),p);LR=add(delta(r,p),mul(K,r,p),p,-1)
    assert not any(LA[:u]) and not any(LR[:u]);LA=LA[u:];LR=LR[u:]
    assert LA[0]==alpha*b*pow(3,-1,p)%p and LR[0]==alpha*(v-4*u)*pow(3,-1,p)%p
    NA=scale(LA[::-1],pow(LA[-1],-1,p),p);NR=scale(LR[::-1],pow(LR[-1],-1,p),p)
    t5=[a*5*h*pow((5*h+i)%p,-1,p)%p for i,a in enumerate(NA)]
    t6=[a*6*h*pow((6*h+i)%p,-1,p)%p for i,a in enumerate(NR)]
    W=wronskian(t5,t6,p);assert not any(W[:e]) and W[e]
    assert gamma_from_z(W[e],e,h,p)==gamma
    S=scale(A[::-1],pow(A[-1],-1,p),p)
    assert trim(high_completion(series_div(t6,t5,p,e),gamma,e,h,p))==S
    assert (-4*h*gamma)*pow(12*S[-1]**4%p,-1,p)%p==pow(beta,4,p)
    assert -3*NR[-1]*pow(((v-4*u)*gamma*S[-1]**2)%p,-1,p)%p==beta
    assert NA[-1]==-pow(beta,-2,p)*b*gamma*S[-1]*pow(3,-1,p)%p
    print('PASS 120 synthetic normalized ODE prefixes and literal F19 equality-fiber high completion')

if __name__=='__main__':selftest()
