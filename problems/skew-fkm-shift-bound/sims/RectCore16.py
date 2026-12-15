#!/usr/bin/env python3
"""Exact diagnostics for rectangular-core attachment quotient and cap theorem."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations, product
from math import comb, factorial, prod


def rising(a,r): return prod(range(a,a+r))
def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z
def ev(p,t):
    z=0
    for a in reversed(p): z=z*t+a
    return z
def quot(r,b,s):
    """Integer numerator P=r!(b+s)_r Q_r."""
    d=b+s; D=rising(d,r); p=[0]*(r+1); L=[1]
    for k in range(1,r+1):
        w=comb(r,k)*rising(s,k)*rising(b,r-k)*rising(k,r-k)
        for i,a in enumerate(L): p[i]+=w*a; p[i+1]-=w*a
        L=mul(L,[k-1,1])
    for i,a in enumerate(L): p[i]+=D*a
    return p,factorial(r)*D

def bern(p,K):
    r=len(p)-1
    return [sum((-1)**(j-i)*comb(r-i,j-i)*p[i]*K**i for i in range(j+1)) for j in range(r+1)]
def macden(b,s): return prod(i+j-1 for i in range(1,b+1) for j in range(1,s+1))
def macmahon(t,b,s):
    f=F(prod(t+i+j-2 for i in range(1,b+1) for j in range(1,s+1)),macden(b,s))
    assert f.denominator==1
    return f.numerator

def unscaled(r,b,s):
    p,D=quot(r,b,s); scale=F(factorial(r+b*s),macden(b,s)*D)
    q=[scale*a for a in p]; assert all(a.denominator==1 for a in q)
    return list(map(int,q))

def verify_words(p,K,W):
    q=[0]*len(p)
    for shifts,m in W.items():
        assert len(shifts)==len(p)-1 and m>=0 and all(0<=a<=K for a in shifts)
        L=[1]
        for a in shifts: L=mul(L,[a,1])
        for i,v in enumerate(L): q[i]+=m*v
    assert q==p,(p,q,K,W)

def simple_carry(r,b,s):
    p=unscaled(r,b,s); K=b+s-2; W=Counter()
    if r==1:
        C,A=p; q,z=divmod(C,K)
        W[(K,)]+=q
        if z: W[(z,)]+=1
        W[(0,)]+=A-q-bool(z)
    elif K==1:
        assert (r,b,s)==(2,2,1) and p==[2,5,5]
        W.update({(1,1):2,(0,1):1,(0,0):2})
    else:
        C,B,A=p; q,z=divmod(C,4)
        W[(2,2)]+=q; W[(1,1)]+=z
        A-=q+z; B-=4*q+2*z
        assert 0<=B<=K*A
        u,v=divmod(B,K)
        W[(0,K)]+=u
        if v: W[(0,v)]+=1
        W[(0,0)]+=A-u-bool(v)
    verify_words(p,K,W)
    return W

def direct_carry(p,K):
    """Signed unitriangular basis, descending radix; None if final negative."""
    D=len(p)-1; q=p[:]; states=Counter(); W=Counter()
    for i in range(D+1):
        a=q[i]; states[(i,D-i,0)]=a
        for j in range(i,D+1): q[j]-=a*comb(D-i,j-i)
    assert not any(q)
    for b in range(D,0,-1):
        for a in range(D-b+1):
            c=D-b-a; m=states.pop((a,b,c),0); u,v=divmod(m,K)
            if v: W[(0,)*a+(1,)*b+(K,)*c]+=v
            states[(a+1,b-1,c)]+=u*(K-1)
            states[(a,b-1,c+1)]+=u
    if any(v<0 for v in states.values()): return None
    for (a,b,c),v in states.items():
        assert b==0
        if v: W[(0,)*a+(K,)*c]+=v
    verify_words(p,K,W);return W

def constant_carry(p,K):
    D=len(p)-1; N=p[0]; W=Counter(); q=p[:]
    if N<0:return None
    u,v=divmod(N,K**D)
    if u:W[(K,)*D]=u
    for i in range(D):
        v,d=divmod(v,K)
        if d:W[tuple(sorted((K,)*i+(d,)+(1,)*(D-i-1)))]+=1
    assert v==0
    for sh,m in W.items():
        L=[1]
        for a in sh:L=mul(L,[a,1])
        q=[a-m*b for a,b in zip(q,L)]
    assert q[0]==0
    W2=direct_carry(q[1:],K)
    if W2 is None:return None
    for sh,m in W2.items():W[(0,)+sh]+=m
    verify_words(p,K,W);return W

def literal_marker(b,s,t):
    """Enumerate all weak rectangular arrays by row-major recursion."""
    counts=[0]*(t+1); values=[0]*(b*s)
    def go(k):
        if k==b*s:
            counts[values[b-1]]+=1;return
        i,j=divmod(k,b);lo=max(1,values[k-1] if j else 1,values[k-b] if i else 1)
        for a in range(lo,t+1): values[k]=a;go(k+1)
    go(0);return counts

def check_marker():
    n=0;m=0
    for b,s,t in product(range(1,5),range(1,5),range(1,5)):
        a=literal_marker(b,s,t);B=macmahon(t,b,s);d=b+s;h=d-1
        assert sum(a)==B
        for q in range(1,t+1):
            assert a[q]*comb(t+h-1,h)==B*comb(q+b-2,b-1)*comb(t-q+s-1,s-1)
            n+=1
        for r in range(1,8):
            p,D=quot(r,b,s)
            literal=sum(a[q]*(comb(t+r-1,r)-comb(t-q+r-1,r)) for q in range(1,t+1))
            assert literal*D==B*ev(p,t),(r,b,s,t)
            m+=1
    print('literal marker entries',n,'attached evaluations',m,flush=True)

def cycles(pi):
    unseen=set(range(len(pi)));C=[]
    while unseen:
        v=min(unseen);cy=0
        while v in unseen: unseen.remove(v);cy|=1<<v;v=pi[v]
        C.append(cy)
    return C

def check_color(R=7):
    configurations=0;ratios=0
    for r in range(1,R+1):
        A=[[0]*(r+1) for _ in range(r+1)];B=[[0]*(r+1) for _ in range(r+1)]
        for pi in permutations(range(r)):
            C=cycles(pi);i=len(C)
            for red in range(1<<r):
                k=red.bit_count();u=[(red&cy).bit_count() for cy in C]
                if 0 in u:A[i][k]+=1
                else:B[i-1][k]+=u.count(1)
                configurations+=1
        for theta in (F(1,9),F(1,3),F(1,2),F(2,3),F(8,9)):
            w=[theta**k*(1-theta)**(r-k) for k in range(r+1)]
            a=[sum((x+y)*z for x,y,z in zip(A[i],B[i],w)) for i in range(r+1)]
            # Independent colored-polynomial closed form at fixed theta.
            L=[1];p=[F(0)]*(r+1)
            for k in range(1,r+1):
                v=comb(r,k)*w[k]*rising(k,r-k)
                for i,u in enumerate(L):p[i]+=v*u;p[i+1]-=v*u
                L=mul(L,[k-1,1])
            p=[u+v for u,v in zip(p,L)];assert p==a
            for i in range(1,r):
                assert (r-i+1)*a[i-1]<=4*r*r*a[i];ratios+=1
    print('colored permutations',configurations,'fixed-theta ratio checks',ratios,flush=True)

def check_bounds():
    n=0;interior=0;end=0
    for r in range(2,31):
        for K in (16*r*r,16*r*r+1,32*r*r):
            d=K+2
            for b in sorted({2,3,d//4,d//2,d-2,d-1}):
                s=d-b;p,D=quot(r,b,s);v=bern(p,K)
                assert min(p)>0
                for i in range(1,r):
                    assert (r-i+1)*p[i-1]<=4*r*r*p[i]
                    assert 3*v[i]>=2*p[i]*K**i
                    assert 2*r**(i+1)*p[i]>=D*comb(r-1,i-1)
                    interior+=1
                assert 3*factorial(r)*v[r]>=D*r*K**(r-1);end+=1
                if s==1 and r>=3:
                    assert p[1]>=r*p[0]
                    for i in range(2,r+1):assert v[i]>=D*((r-1)*K+1)
                if s>=2:
                    # Even a tiny certified lower extension mass is enough.
                    for i in range(1,r+1):assert 4*r**3*v[i]>=D*r*(K-1)
                n+=1
    print('quadratic-tail diagnostics',n,'interior',interior,'top',end,flush=True)

def check_small():
    n=0;words=0
    for r,b,s in product((1,2),range(2,23),range(1,23)):
        W=simple_carry(r,b,s);n+=1;words+=len(W)
    # Several genuinely unscaled large-threshold examples, including s=1.
    for r,b,s in ((3,2,144),(3,145,1),(3,4,142),(4,2,256),(4,257,1),(5,401,1)):
        p=unscaled(r,b,s);K=b+s-2
        W=direct_carry(p,K) if s>=2 else constant_carry(p,K)
        assert W is not None
        n+=1;words+=len(W)
    print('unscaled constructive certificates',n,'compressed words',words,flush=True)

if __name__=='__main__':
    check_marker();check_color();check_bounds();check_small()
