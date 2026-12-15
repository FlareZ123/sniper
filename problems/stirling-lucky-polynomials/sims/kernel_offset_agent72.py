#!/usr/bin/env python3
"""Exact diagnostics for offset polynomiality and the diagonal Laguerre obstruction."""
from functools import lru_cache
from fractions import Fraction as Q
from math import comb, factorial, prod

N=40
BITS=5*(N+1)*(2*N+2).bit_length()+16
MASK=(1<<BITS)-1

def decode(v):
    p=[]
    while v:
        p.append(v&MASK);v>>=BITS
    return p or [0]

def W(c,t):
    return prod(range(c-2*t+1,c,2))

@lru_cache(None)
def prefix(a,r):
    if a<2*r:return 0
    return K(a,1,r)+prefix(a-1,r)

@lru_cache(None)
def S(a,b,r):
    ans=K(a,b+1,r)
    for t in range(b//2+1):
        for e in range(r+1):
            k=t+e
            if 2*k>a+b-1:break
            ans+=W(b,t)*comb(k,e)*K(a-2*e,b-2*t,r-e)*prefix(a+b-1,k)
    return ans

@lru_cache(None)
def K(a,c,r):
    assert a>=2*r>=0 and a+c<=N
    if not c:return int(r==0)
    return (K(a,c-1,r)<<BITS)+((c-1)*S(a,c-2,r) if c>=2 else 0)+(S(a-2,c,r-1) if r else 0)

# Independent literal phase, including admissibility of every intermediate state.
@lru_cache(None)
def literal(a,J,r):
    if not J:return int(r==0)
    b=len(J);ans=literal(a,J[:-1],r)<<BITS
    for u in range(J[-1],a+b-1):
        for v in set(J):
            m=J.count(v)
            if m<2:continue
            j=J.index(v);child=J[:j]+J[j+2:]+(u,)
            if all(w<=a+i for i,w in enumerate(child)):
                ans+=(m-1)*literal(a,child,r)
        if r:
            child=J+(u,)
            if all(w<=a-2+i for i,w in enumerate(child)):
                ans+=literal(a-2,child,r-1)
    return ans

def newton(values):
    values=list(values);d=[]
    while values:
        d.append(values[0]);values=[v-u for u,v in zip(values,values[1:])]
    return d

def offset(c,r):
    d=(c+2*r)//2
    rows=[decode(K(x+2*r,c,r)) for x in range(d+1)]
    assert all(len(p)==c+r+1 and p[0]==0 and p[1]>0 for p in rows)
    return [newton([p[j] for p in rows]) for j in range(c+r+1)]

def evaluate(P,x):
    return [sum(a*comb(x,i) for i,a in enumerate(p)) for p in P]

def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]

def mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):p[i+j]+=x*y
    return p

@lru_cache(None)
def D(c):
    if not c:return [Q(1)]
    p=[0]+D(c-1)
    for l in range(1,c//2+1):
        gamma=Q(comb(2*l-2,l-1),2**(l-1)*l)
        p=add(p,[0]*l+[W(c,l)*gamma*x for x in D(c-2*l)])
    return p

def lag(P,x):
    p=evaluate(P,x);q=-9*x
    f=sum(a*q**i for i,a in enumerate(p))
    d=sum(i*a*q**(i-1) for i,a in enumerate(p) if i)
    dd=sum(i*(i-1)*a*q**(i-2) for i,a in enumerate(p) if i>=2)
    return d*d-f*dd

def main():
    count=0
    for a in range(8):
        for c in range(1,9-a):
            for r in range(a//2+1):
                assert K(a,c,r)==literal(a,(0,)*c,r),(a,c,r)
                count+=1
    print('literal phase comparisons',count)
    count=0
    for c in range(1,22):
        for r in range((21-c)//2+1):
            L=c+2*r;d=L//2;P=offset(c,r)
            assert all(v>=0 and (i<=L-j or v==0) for j,p in enumerate(P) for i,v in enumerate(p))
            assert all(P[j][min(d,L-j)]>0 for j in range(1,c+r+1))
            assert evaluate(P,d+2)==decode(K(d+2+2*r,c,r))
            leading=[Q(p[d],factorial(d)) for p in P]
            if c in (1,2):
                expected=[0,Q(1,factorial(r))]
                for j in range(1,r+1):expected=mul(expected,[j,2*r+c-2*j])
                assert leading[:len(expected)]==expected and not any(leading[len(expected):])
            diagonal=[Q(p[L-j],factorial(L-j)) if L-j<=d else 0 for j,p in enumerate(P)]
            scale=Q(prod(c+2*i for i in range(r)),factorial(r))
            assert diagonal==[0]*r+[scale*x for x in D(c)],(c,r)
            count+=1
    print('offset degree, Newton positivity, leading/diagonal product diagnostics',count)
    P=offset(21,0)
    coeff=[int(256*x) for x in D(21)[11:]]
    assert all(256*x==y for x,y in zip(D(21)[11:],coeff))
    assert coeff==[382569215743575,355370566118400,123657633467046,22749386096640,2524663612240,179610762240,8387749216,255897600,4910208,53760,256]
    vals=(sum(a*(-9)**i for i,a in enumerate(coeff)),sum(i*a*(-9)**(i-1) for i,a in enumerate(coeff) if i),sum(i*(i-1)*a*(-9)**(i-2) for i,a in enumerate(coeff) if i>=2))
    assert vals==(-241184273139,31009400532,-974206252980)
    assert vals[1]**2-vals[0]*vals[2]==-234001644091096050821196
    cert=newton(lag(P,299+i) for i in range(41))
    assert len(cert)==41 and all(v<0 for v in cert)
    print('diagonal P(-9), derivatives:',vals)
    print('all 41 Laguerre forward differences at x=299 strictly negative')
    print('PASS offset and diagonal certificates')

if __name__=='__main__':main()
