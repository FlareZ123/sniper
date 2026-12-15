#!/usr/bin/env python3
"""Exact long-middle-chain non-NW one-cell erosion certificates; stdlib only."""
from collections import Counter
from functools import lru_cache
from math import comb, factorial, prod
from itertools import combinations_with_replacement
import sys

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return z

def linprod(vals):
    p=[1]
    for v in vals:p=mul(p,[v,1])
    return p

def ev(p,c):
    a=0
    for v in reversed(p):a=a*c+v
    return a

def shift(p,h):
    q=[0]*len(p)
    for j,v in enumerate(p):
        for i in range(j+1):q[i]+=v*comb(j,i)*h**(j-i)
    return q

@lru_cache(None)
def basis_scaled(d):
    return tuple(tuple(x*(factorial(d)//factorial(k)) for x in linprod(range(-1,-k-1,-1))) for k in range(d+1))

def tinterp(vals):
    """Return d! times coefficients of degree <=d interpolant at 1,...,d+1."""
    d=len(vals)-1; out=[0]*(d+1); row=list(vals)
    for b in basis_scaled(d):
        for i,v in enumerate(b):out[i]+=v*row[0]
        row=[y-x for x,y in zip(row,row[1:])]
    return out

def q_at_t_poly(r,s,t):
    d=r+s
    top=[comb(t+r-1,r)-comb(t-z+r-1,r) for z in range(t+1)]
    sums=[sum(min(b,u)*comb(t-u+s-2,s-2)*(t-max(b,u)+1) for u in range(1,t+1)) for b in range(t+1)]
    # (t-1)! times the literal Omega(t), as a polynomial in c.
    a=[0]*t
    for delta in range(t):
        w=sum(top[b+delta]*sums[b] for b in range(1,t-delta+1))
        term=linprod(range(-1,delta-1)) # (c-1)c...(c+delta-2), empty at delta=0
        m=w*(factorial(t-1)//factorial(delta))
        for j,v in enumerate(term):a[j]+=m*v
    return mul(a,linprod(range(t+1,d+2)))

@lru_cache(None)
def qpolys(r,s):
    d=r+s
    v=[q_at_t_poly(r,s,t) for t in range(1,d+2)]
    assert all(len(p)==d+1 for p in v)
    trans=[tinterp([p[j] for p in v]) for j in range(d+1)]
    a=[tuple(row) for row in zip(*trans)]
    # q0(c)= (c+d+1)s! product(c+i,i=1..r-1)
    target=mul(linprod(range(1,r)),[d+1,1]);target=[x*factorial(s)*factorial(d) for x in target]
    assert a[0]==tuple(target+[0]*(d+1-len(target)))
    assert a[1][-1]==0 and a[1][-2]>0 and all(p[-1]>0 for p in a[2:])
    return tuple(a)

def coeff(r,s,c):
    den=factorial(r+s); vals=[ev(p,c) for p in qpolys(r,s)]
    assert all(x%den==0 for x in vals)
    return [x//den for x in vals]

def literal(r,s,c,t):
    # independent direct sum over first, second, last middle-chain labels,
    # and first remaining left-column label.
    return sum((comb(t+r-1,r)-comb(t-z+r-1,r))*comb(c+z-b-2,z-b)*sum(comb(t-u+s-2,s-2)*(t-max(b,u)+1) for u in range(a,t+1)) for a in range(1,t+1) for b in range(a,t+1) for z in range(b,t+1))

def check_literal(r,s,c):
    q=coeff(r,s,c);N=c+r+s+1
    for t in range(1,r+s+3):
        assert factorial(N)*literal(r,s,c,t)==ev(q,t)*prod(t+i for i in range(c+1)),(r,s,c,t)
    return r+s+2

def construct(q,K):
    d=len(q)-1; rem=list(q); words=Counter()
    for j in range(d):
        a=rem[j];ell=d-j
        if a<0:return None
        w,a=divmod(a,K**ell)
        terms=[]
        if w:terms.append(((0,)*j+(K,)*ell,w))
        for i in range(ell):
            a,digit=divmod(a,K)
            if digit:terms.append(((0,)*j+(1,)*(ell-i-1)+(digit,)+(K,)*i,1))
        assert a==0
        for sh,m in terms:
            words[tuple(sorted(sh))]+=m
            for k,v in enumerate(linprod(sh)):rem[k]-=m*v
        assert rem[j]==0
    if rem[-1]<0:return None
    if rem[-1]:words[(0,)*d]+=rem[-1]
    check_words(q,K,words)
    return words

def check_words(q,K,words):
    d=len(q)-1; a=[0]*(d+1)
    for sh,m in words.items():
        assert len(sh)==d and all(0<=i<=K for i in sh) and isinstance(m,int) and m>=0
        for k,v in enumerate(linprod(sh)):a[k]+=m*v
    assert a==q

def divlin(q,k):
    z=[0]*(len(q)-1);z[-1]=q[-1]
    for i in range(len(z)-2,-1,-1):z[i]=q[i+1]-k*z[i+1]
    assert q[0]==k*z[0]
    return z

def radix(a,n,K):
    if n==0:
        return [((),a)] if a else []
    q,a=divmod(a,K**n);out=[]
    if q:out.append(((K,)*n,q))
    for i in range(n):
        a,g=divmod(a,K)
        if g:out.append(((1,)*(n-i-1)+(g,)+(K,)*i,1))
    assert a==0
    return out

def two_side(q,K,debug=False):
    q=list(q);d=len(q)-1;out=Counter();fixed=[]
    while True:
        n=len(q)-1
        if n==0:
            if q[0]<0:return None
            out[tuple(sorted(fixed))]+=q[0];break
        if n==1:
            # a*t+b, use q1 shifts in 0..K
            b,a=q
            if not 0<=b<=K*a:return None
            w,z=divmod(b,K)
            if w:out[tuple(sorted(fixed+[K]))]+=w
            if z:out[tuple(sorted(fixed+[z]))]+=1
            out[tuple(sorted(fixed+[0]))]+=a-w-bool(z);break
        A=q[0];B=(-1)**n*ev(q,-K)
        if min(A,B)<0:return None
        terms=[]
        # resolve endpoint congruence with an internal-shift word; choose
        # one of <=K-1 copies of a word minimizing relative endpoint cost.
        if A%K:
            best=None
            for sh in combinations_with_replacement(range(1,K),n):
                a=prod(sh);b=prod(K-i for i in sh)
                for m in range(1,K):
                    if (m*a-A)%K or m*a>A or m*b>B:continue
                    key=(max(m*a*B,m*b*A),m*(a+b),sh,m)
                    if best is None or key<best[0]:best=(key,sh,m,a,b)
            if best is None:return None
            _,sh,m,a,b=best;terms.append((sh,m));A-=m*a;B-=m*b
        assert A%K==B%K==0
        for sh,m in radix(A//K,n-1,K):terms.append((sh+(K,),m))
        for sh,m in radix(B//K,n-1,K):terms.append((tuple(K-i for i in sh)+(0,),m))
        for sh,m in terms:
            for i,v in enumerate(linprod(sh)):q[i]-=m*v
            out[tuple(sorted(tuple(fixed)+sh))]+=m
        assert q[0]==ev(q,-K)==0
        q=divlin(divlin(q,0),K);fixed+=[0,K]
        if debug:print('step',n,'endpoints',A,B,'remaining',len(q)-1,q[0],(-1)**(n-2)*ev(q,-K),flush=True)
    return out


def tail_bounds(r,s):
    """Scaled polynomial margins for sufficient greedy radix budgets."""
    q=qpolys(r,s);d=r+s;den=factorial(d);bounds=[]
    for k in range(1,d+1):
        # Multiply the margin by d! c^(k-1). q already scaled by d!.
        z=[0]*(2*d+1)
        for i in range(d+1):z[i+k-1]+=q[k][i]-comb(d,k)*q[0][i]
        for j in range(1,k):
            B=comb(d-j,k-j)
            for i,v in enumerate(q[j]):z[i+j-1]-=B*v
            z[d-1]-=B*(d-j)*den
        while len(z)>1 and z[-1]==0:z.pop()
        assert z[-1]>0,(r,s,k,z)
        bounds.append(tuple(z))
    return bounds

def threshold(r,s):
    p=tail_bounds(r,s)
    h=max(2,r-1,s-1)
    # Doubling guarantees termination because all polynomials have positive leading terms.
    while not all(min(shift(z,h))>=0 for z in p):h*=2
    return h

def cap(r,s,c):
    h=max(r,s,c+1)
    obstruction=(c%2==0 and (r==s==h or r==c+1==h))
    return h if obstruction else h-1,obstruction

def run(R=8,S=8):
    total=lit=balanced=0; failures=[];maxH=0; fallbacks=Counter()
    for r in range(2,R+1):
        for s in range(2,S+1):
            h=threshold(r,s);maxH=max(maxH,h)
            for c in range(2,h):
                k,o=cap(r,s,c);balanced+=o
                q=coeff(r,s,c)
                if o:
                    P=mul(q,linprod(range(c+1)))
                    assert ev(P,-(k-1))==0
                    assert (-1)**(len(P)-2)*ev([i*v for i,v in enumerate(P)][1:],-(k-1))<0
                w=construct(q,k)
                if w is None:
                    a=q[:];f=[]
                    for i in range(k+1):
                        while len(a)>1 and ev(a,-i)==0:a=divlin(a,i);f.append(i)
                    w=construct(a,k)
                    if w is not None:fallbacks['factored']+=1
                    else:
                        # Bounded deterministic exact endpoint search; no solver result is trusted.
                        if comb(k+len(a)-3,len(a)-1)<=250000:
                            w=two_side(a,k)
                        if w is not None:fallbacks['two-sided']+=1
                    if w is not None:
                        w={tuple(sorted(tuple(f)+sh)):m for sh,m in w.items()};check_words(q,k,w)
                if w is None:failures.append((r,s,c,k,o))
                total+=1
            lit+=check_literal(r,s,2)+check_literal(r,s,h)+check_literal(r,s,h+1)
    print(dict(R=R,S=S,finite=total,balanced=balanced,independent_literal=lit,maxH=maxH,fallbacks=dict(fallbacks),failures=failures),flush=True)
if __name__=='__main__':run(*(int(x) for x in sys.argv[1:]))
