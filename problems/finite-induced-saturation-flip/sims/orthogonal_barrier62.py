#!/usr/bin/env python3
"""Exact finite regression for the all-field paired-incidence rank and
odd-characteristic fixed-norm host obstruction. General proof is analytic.
No external dependencies; all arithmetic below is modulo a prime or integer.
"""
from itertools import combinations

S0=(3,7,11,12,13,14)
T0=(0,1,2,7,12)
PAIRS=((1,2),(0,7),(7,12),(0,12),(1,12),(2,12))
assert tuple(a^b for a,b in PAIRS)==S0
assert all(a in T0 and b in T0 for a,b in PAIRS)

def chi(x,u):
    return 1-2*((x&u).bit_count()%2)

def support_value(x,s,b):
    return ((x&s).bit_count()+b)%2

def columns(t):
    return [(s<<(4*j),b) for j in range(t) for s in S0 for b in (0,1)]

def pair_cover(t):
    T={0}|{u<<(4*j) for j in range(t) for u in T0 if u}
    edges={s<<(4*j):(a<<(4*j),b<<(4*j)) for j in range(t) for s,(a,b) in zip(S0,PAIRS)}
    assert len(T)==4*t+1
    assert all(a^b==s and a in T and b in T for s,(a,b) in edges.items())
    return T,edges

def gram(a,b,N,p):
    return (N*sum(v*b.get(u,0) for u,v in a.items()))%p

def evaluate(c,x,p):
    return sum(v*chi(x,u) for u,v in c.items())%p

def validate_support(t,p,C):
    d=4*t; N=1<<d
    for (s,b),coeff in zip(columns(t),C):
        assert all(bool(evaluate(coeff,x,p))==bool(support_value(x,s,b)) for x in range(N))

def ternary(t):
    d=4*t; N=1<<d; S={s for s,_ in columns(t)}
    w=1|(1<<4)|(1<<8)
    assert w not in ({0}|S|{a^b for a in S for b in S})
    assert N%3==1
    C=[{0:1,s:-1} if b==0 else {w:1,w^s:1} for s,b in columns(t)]
    validate_support(t,3,C)
    for i,((_,b),a) in enumerate(zip(columns(t),C)):
        for j,((_,bp),c) in enumerate(zip(columns(t),C)):
            assert (gram(a,c,N,3)+(2 if b==bp else 0))%3==(i==j)
    print('F3 residual form exact support/Gram PASS',t,N,len(C))

def odd_prime(t,p):
    assert p>=5 and all(p%d for d in range(2,int(p**0.5)+1))
    d=4*t; N=1<<d; sq={x*x%p:x for x in range(1,p)}
    if 2*N%p in sq: coeff=[1]
    elif p==5: coeff=[1,1,1]
    else:
        r=next(r for r in range(2,p-1) if 2*N*(1+r*r)%p in sq)
        coeff=[1,r]
    norm=2*N*sum(c*c for c in coeff)%p
    scale=pow(sq[norm],-1,p)
    used=set(); C=[]
    for s,b in columns(t):
        c={}
        for a in coeff:
            u=next(u for u in range(N) if u not in used and u^s not in used)
            v=u^s; used.update((u,v))
            c[u]=a*scale%p; c[v]=(a*scale if b else -a*scale)%p
        C.append(c)
    validate_support(t,p,C)
    for i,a in enumerate(C):
        for j,b in enumerate(C):
            assert gram(a,b,N,p)==(i==j)
    print(f'F{p} norm-one exact support/Gram PASS t={t} N={N} columns={len(C)} frequencies={len(used)}')

def five_exceptional_rows(t):
    N=1<<(4*t); neg=(0,1,2,4,8)
    for s,b in columns(t):
        c=sum(support_value(x,s,b) for x in neg)
        assert c in (0,2,3,5) and (N//2-2*c)%3
    print('F3 nonsquare diagonal signature, all column norms nonzero PASS',t)

def mul4(a,b):
    v=0
    for _ in range(2):
        if b&1: v^=a
        b>>=1; a<<=1
        if a&4: a^=7  # x^2+x+1
    return v

def trace4(a):
    v=a^mul4(a,a)
    assert v in (0,1)
    return v

def conditional_phase_checks():
    for a in (1,2):
        for b in range(3):
            for c in range(3):
                counts=[0,0,0]
                for x in (1,2):
                    for y in (1,2):
                        counts[(a*x*y+b*x+c*y)%3]+=1
                j,k,l=counts
                assert j*j+k*k+l*l-j*k-j*l-k*l<=7
    for a in (1,2,3):
        for b in range(4):
            for c in range(4):
                v=sum((-1)**trace4(mul4(a,mul4(x,mul4(y,y)))^mul4(b,x)^mul4(c,y))
                      for x in (1,2,3) for y in (1,2,3))
                assert abs(v)<=5
    for t in (5,7,9):
        assert (1<<(4*t))>2304*t*t
    print('F3/F4 exact conditional phase bounds and Fourier capacity PASS')

if __name__=='__main__':
    for t in (1,3,5): pair_cover(t)
    print('difference-cover PASS for t=1,3,5')
    ternary(3)
    for p in (5,7,11,13,17,19,23,29,31): odd_prime(3,p)
    for t in (3,5,7): five_exceptional_rows(t)
    conditional_phase_checks()
