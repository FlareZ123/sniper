#!/usr/bin/env python3
"""Exact diagnostics of the reverse-beta half-integral gate; no search assumption."""
from fractions import Fraction as F
from math import comb, factorial, gcd, lcm, prod
import random


def val(x,p):
    x=F(x)
    if not x: return 1000000
    n,d=abs(x.numerator),x.denominator
    v=0
    while n%p==0: n//=p; v+=1
    while d%p==0: d//=p; v-=1
    return v


def choose(x,k):
    if k<0: return F(0)
    z=F(1)
    for i in range(k): z=z*(x-i)/(i+1)
    return z


def conv(x,y,limit=None):
    z=[0]*(len(x)+len(y)-1 if limit is None else min(limit+1,len(x)+len(y)-1))
    for i,a in enumerate(x[:len(z)]):
        if a:
            for j,b in enumerate(y[:len(z)-i]):
                if b: z[i+j]+=a*b
    return z


def tail_poly(tail,reverse=False):
    c=[1]
    for l in tail:
        c=conv(c,[1]+[0]*(l-1)+[(-1)**(l+1)])
    return c


def reverse_coeff(e,tail):
    d=[0]*(e+4)
    for j,w in ((0,1),(3,1),(e+1,2),(e+2,1),(e+3,-1)): d[j]+=w
    return conv(d,tail_poly(tail))


def gate(e,tail,a,co=None):
    C=sum(tail); D=e+4+C; b=F(2*D-a-4,2); d=F(2*D+a-2,2)
    if co is None: co=reverse_coeff(e,tail)
    g=sum(F(co[m]*(-1)**m)*(d-2*m)*choose(b-m,a-m) for m in range(a+1))
    power=a+val(factorial(a),2)+1
    G=g*2**power
    assert G.denominator==1 and G>0
    G=int(G)
    assert G<=2**(2*a+1)*4*D*comb(D,a)
    # Positive coefficient expression, independent of signed summation.
    ls=[*tail,3]
    factors=[[comb(l,k) for k in range(l)] for l in ls]
    prod_poly=[1]
    for x in factors: prod_poly=conv(prod_poly,x,a)
    H=[d*x for x in prod_poly]+[0]*(a+1-len(prod_poly))
    for i,l in enumerate(ls):
        if l>a: continue
        x=[1]
        for k,f in enumerate(factors):
            if k!=i: x=conv(x,f,a-l)
        for k,w in enumerate(x): H[k+l]+=2*l*w
    assert g==sum(choose(b-C-3,a-k)*h for k,h in enumerate(H))
    return g,G


def check_terms(e,tail,a,p,v,q):
    C=sum(tail); D=e+4+C; R=D-1
    assert q%2 and val(q,p)==v
    b=F(2*D-a-4,2); d=F(2*D+a-2,2)
    B=2*D-a-4; lam=0
    while p**(lam+1)<=B: lam+=1
    assert v>lam
    L=F(q-a-2,2)
    H=choose(b,a); V=F(1)
    co=reverse_coeff(e,tail)
    S=F(0); terms=0
    for m in range(R+1):
        actual=H*(d-2*m-F(q,2))*V
        expected=(-1)**m*(d-2*m)*choose(b-m,a-m) if m<=a else F(0)
        assert val(actual-expected,p)>=v-lam,(e,tail,a,p,v,m,actual,expected)
        S+=co[m]*actual
        if m<R: V*=F(q-a+m)/(F(q,2)+b-m)
        terms+=1
    g,G=gate(e,tail,a,co)
    assert val(S-g,p)>=v-lam
    return terms


def check_reversal(e,tail,L):
    C=sum(tail); D=e+4+C; R=D-1
    d=[0]*(e+4)
    for j,w in ((0,1),(1,-1),(2,-2),(e,-1),(e+3,-1)): d[j]+=w
    c=conv(d,tail_poly(tail)); b=reverse_coeff(e,tail)
    sigma=prod((-1)**(l+1) for l in tail)
    assert b==[-sigma*w for w in c[::-1]]
    T=F(1); f=F(0)
    for r in range(R+1):
        f+=c[r]*(L+D-2*r)*T
        if r<R: T*=F(L+r+1,2*L+D-r)
    V=F(1); g=F(0)
    for m in range(R+1):
        g+=b[m]*(L-D+2+2*m)*V
        if m<R: V*=F(2*L+m+2,L+D-m-1)
    assert f==-sigma*T*g


def main():
    rng=random.Random(202612100203)
    count=0; termcount=0
    for i in range(600):
        e=2*rng.randint(1,35)
        tail=[rng.randint(2,15) for _ in range(rng.randint(0,10))]
        a=rng.choice(list(range(1,2*e//3+1,2)))
        p=rng.choice([3,5,7,11,13,17,19,23,29,31,37,43,59,101,103,127,211])
        B=2*(e+4+sum(tail))-a-4
        lam=0
        while p**(lam+1)<=B: lam+=1
        v=lam+rng.randint(1,4)
        cofactor=2*rng.randint(1,15)+1
        while cofactor%p==0: cofactor+=2
        q=p**v*cofactor
        termcount+=check_terms(e,tail,a,p,v,q);count+=1
        if i<100: check_reversal(e,tail,rng.randint(e+5,e+500))
    print('PASS',count,'reverse bands,',termcount,'normalized terms; 100 reversal identities')
    for i in range(500):
        e=2*rng.randint(1,100)
        tail=[rng.randint(2,30) for _ in range(rng.randint(0,15))]
        a=rng.choice(list(range(1,2*e//3+1,2)))
        gate(e,tail,a)
    print('PASS 500 additional exact positive-coefficient and height tests')
    # Independent synthetic band aggregation, all odd primes.
    for i in range(300):
        J=rng.randint(0,35); q0=2*rng.randrange(10**3,10**8)+1
        Q=[q0+2*j for j in range(J+1)]
        B=rng.randint(5,70); lam=lcm(*range(1,B+1))
        K=[q//gcd(q,lam)*rng.randint(1,20) for q in Q]
        assert (factorial(J)*lam*lcm(*K))%prod(Q)==0
    print('PASS 300 synthetic band product divisibilities')

if __name__=='__main__': main()

# Integral reverse diagonals. The second surviving endpoint has a smaller
# degree, and both singular factors are cancelled before p-adic reduction.
def forward_coeff(e,tail):
    d=[0]*(e+4)
    for i,w in ((0,1),(1,-1),(2,-2),(e,-1),(e+3,-1)): d[i]+=w
    return conv(d,tail_poly(tail))


def int_gate(e,tail,j):
    C=sum(tail); D=e+4+C; a=2*j; b=D-j-2; d=D+j-1
    assert e>=6*j+2
    rev=reverse_coeff(e,tail); fwd=forward_coeff(e,tail)
    lo=sum(rev[m]*(-1)**m*(d-2*m)*comb(b-m,a-m) for m in range(a+1))
    hi=sum(fwd[r]*(-1)**r*(D-1-j-2*r)*comb(D-2*j-2-r,j-r) for r in range(j+1))
    sigma=prod((-1)**(l+1) for l in tail)
    K=abs(lo+2*sigma*(-1)**j*hi)
    assert lo>0 and hi>0 and K>0
    assert lo>2*hi if j else lo==hi==D-1
    assert K<=8*D*comb(D,a)
    # Positive coefficient expressions for the two endpoints.
    P=[1]
    factors=[[comb(l,k) for k in range(l)] for l in tail]
    for f in factors: P=conv(P,f,a)
    S=[0]*(a+1)
    for i,l in enumerate(tail):
        if l>a: continue
        H=[1]
        for k,f in enumerate(factors):
            if k!=i: H=conv(H,f,a-l)
        for k,h in enumerate(H): S[k+l]+=l*h
    B=conv(P,[d,3*d,3*d,6],a);B += [0]*(a+1-len(B))
    for k,h in enumerate(conv(S,[2,6,6],a)): B[k]+=h
    assert lo==sum(B[k]*comb(e-j-1,a-k) for k in range(a+1))
    if j:
        d1=D-1-j
        B=conv(P,[d1,3*d1-2,6],j);B += [0]*(j+1-len(B))
        for k,h in enumerate(conv(S,[2,6],j)): B[k]+=h
        assert hi==sum(B[k]*comb(e-2*j,j-k) for k in range(j+1))
    return lo,hi,K


def int_terms(e,tail,j,p,v,z):
    C=sum(tail); D=e+4+C; R=D-1; a=2*j; b=D-j-2; d=D+j-1
    lam=0
    while p**(lam+1)<=D: lam+=1
    assert v>lam and val(z,p)==v
    V=F(1); H=comb(b,a); co=reverse_coeff(e,tail)
    S=F(0); S0=0
    for m in range(R+1):
        actual=H*(d-2*m-z)*V
        if m<=a: expected=(-1)**m*(d-2*m)*comb(b-m,a-m)
        elif m<=b: expected=0
        else: expected=2*(-1)**(a+m-b-1)*(d-2*m)*comb(m-a-1,b-a)
        assert val(actual-expected,p)>=v-lam,(e,tail,j,p,v,m,actual,expected)
        S+=co[m]*actual;S0+=co[m]*expected
        if m<R: V*=F(2*z-a+m,z+b-m)
    lo,hi,K=int_gate(e,tail,j)
    sig=prod((-1)**(l+1) for l in tail)
    assert S0==lo+2*sig*(-1)**j*hi and abs(S0)==K
    assert val(S-S0,p)>=v-lam
    return R+1


def main_integral():
    rng=random.Random(202612100204)
    count=0
    for i in range(600):
        e=2*rng.randint(1,45); tail=[rng.randint(2,15) for _ in range(rng.randint(0,10))]
        j=rng.randrange((e-2)//6+1); p=rng.choice([2,3,5,7,11,13,17,19,23,29,31,37,43,59,101,103,127,211])
        D=e+4+sum(tail);lam=0
        while p**(lam+1)<=D: lam+=1
        v=lam+rng.randint(1,4);cofactor=rng.randint(1,15)
        while cofactor%p==0:cofactor+=1
        count+=int_terms(e,tail,j,p,v,p**v*cofactor)
    print('PASS 600 integral reverse bands (including p=2),',count,'normalized terms; exact two-endpoint identities and height')
    for i in range(500):
        e=2*rng.randint(1,160);tail=[rng.randint(2,30) for _ in range(rng.randint(0,15))];j=rng.randrange((e-2)//6+1)
        int_gate(e,tail,j)
    print('PASS 500 additional integral endpoint dominance and height tests')

if __name__=='__main__': main_integral()
