#!/usr/bin/env python3
"""Independent exact check of the 19-vertex graph; standard library only."""
from math import comb

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def binom_poly(k,sgn):
    return [sgn]+[0]*(k-1)+[1]

def shifted_coeffs(p):
    return [sum(p[j]*comb(j,i) for j in range(i,len(p))) for i in range(len(p))]

def witness():
    n=19
    C,U,V,X,Y=set(range(4)),{4},{5,6},{7,8,9},{10,11,12,13,14}
    facets=[C|U|V|X,C|U|V|Y,C|U|X|Y,C|V|X|Y]
    H=[0]*n
    for i,F in enumerate(facets,15):
        for j in F:
            H[i]|=1<<j
            H[j]|=1<<i
    allv=(1<<n)-1
    N=[allv^h for h in H]
    cover=[0]*(1<<n)
    counts=[0]*(n+1)
    for s in range(1,1<<n):
        bit=s&-s
        cover[s]=cover[s^bit]|N[bit.bit_length()-1]
        if cover[s]==allv:
            counts[s.bit_count()]+=1
    P=mul(mul(binom_poly(8,1),binom_poly(6,-1)),binom_poly(5,-1))
    assert counts==shifted_coeffs(P)
    assert counts==[0,0,60,510,2540,8850,22902,45578,71458,89716,91102,75141,50284,27117,11627,3876,969,171,19,1]
    # Independent inclusion-exclusion on the four complement facets:
    q=[0]*(n+1)
    for s in range(1,16):
        I=set(range(15))
        for i,F in enumerate(facets):
            if s>>i&1:I &= F
        q[len(I)]+=1 if s.bit_count()%2 else -1
    q[4]+=1
    q[0]-=1
    p2=[-x for x in q]
    p2[n]+=1
    assert P==p2
    print("19-vertex witness: all 524288 subsets checked; shifted factorization exact")
    print("dominating counts",counts)

def family(u,v,c):
    s,t=u+v,u+2*v
    n=2*c+u+v+s+t
    p=[0]*(n+1);p[n]=1;p[0]=1;p[c]-=1
    p[c+u+v+s]-=1;p[c+u+v+t]-=1;p[c+u+v]+=1
    for a,h in [(s+t,1),(s,-1),(t,-1),(0,1)]:
        for b,k in [(u,1),(v,1),(0,-1)]:
            p[c+a+b]-=h*k
    if c==2*v: d,e=u+2*v,3*v
    else:
        assert c==u
        d,e=2*u,u+v
    a=2*u+3*v
    assert a>d and a>e
    assert p==mul(mul(binom_poly(a,1),binom_poly(d,-1)),binom_poly(e,-1))

if __name__=="__main__":
    witness()
    for u in range(1,12):
        for v in range(1,12):
            if v>=2:family(u,v,2*v)
            if u>=4:family(u,v,u)
    print("parameter spot checks passed; general identities in analytic manuscript")
