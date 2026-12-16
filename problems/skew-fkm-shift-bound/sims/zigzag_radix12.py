#!/usr/bin/env python3
"""Exact diagnostics for A12's positive Q expansion and variable-radix transport.
The large-m theorem is analytic; this is not a census of its finite exceptions.
"""
import argparse
from math import comb, factorial


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def acc(a,b,k=1):
    for i,x in enumerate(b): a[i]+=k*x


def half(a):
    assert all(x%2==0 for x in a)
    return [x//2 for x in a]


def recurrences(M):
    P=[[1],[0,1]]; R=[[1],[0,1]]
    for m in range(2,M+1):
        p=[0]*(m+1); r=p.copy()
        acc(p,mul(P[m-1],[(2*m-1)*(m-1),2*(2*m-1)]))
        acc(p,mul(R[m-1],[1,4]))
        acc(r,mul(R[m-1],[2*m*m,8*m]))
        for j in range(1,m-1):
            k=m-1-j
            acc(p,mul([1,4],mul(R[j],P[k])),comb(2*m-1,2*j+1))
            acc(r,mul([1,4],mul(R[j],R[k])),comb(2*m,2*j+1))
        P.append(half(p)); R.append(half(r))
    return P,R


def secants(M):
    E=[1]
    for m in range(1,M+1):
        E.append(sum((-1)**(m-j+1)*comb(2*m,2*j)*E[j] for j in range(m)))
    return E


def tpoly(p):
    out=[0]*(2*len(p)-1)
    for i,c in enumerate(p):
        for j in range(i+1): out[i+j]+=c*comb(i,j)
    return out


def q_identity(P,E,m):
    f=[1]
    for r in range(1,m): f=mul(f,[(2*r-1)**2,1])
    f=mul(f,[-(2*m-1),1])
    q=[x*y for x,y in zip(f,E)]
    transformed=[sum((-1)**(j-i)*comb(j,i)*P[j]*4**(m-j)
                     for j in range(i,m+1)) for i in range(m+1)]
    assert q==transformed and sum(q)==0 and q[0]<0<q[-1]
    pos=False
    for x in q:
        if x>0: pos=True
        if pos: assert x>=0
    C=[sum(q[j+1:]) for j in range(m)]
    assert min(C)>0
    G=tpoly(P[1:]); d=2*m-2
    for i,c in enumerate(G):
        assert 4**(m-1)*c==2**i*sum(C[j]*comb(2*j,i) for j in range(m))
        assert c>=0
        assert c*2**(d-i)>=G[-1]*comb(d,i)
    assert G[0]==factorial(m)*factorial(m-1) and G[-1]==E[m]
    return G


def endpoint_num(g,A):
    d=len(g)-1
    return [sum((-1)**(j-i)*comb(d-i,j-i)*A**i*g[i]
                for i in range(j+1)) for j in range(d+1)]


def iroot(n,k):
    assert n>=1 and k>=1
    lo=1; hi=1 << ((n.bit_length()+k-1)//k+1)
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**k<=n: lo=mid
        else: hi=mid
    return lo


def carry(g,A):
    """Three-shift exact carry; returns positive words or raises AssertionError."""
    d=len(g)-1
    v={(j,d-j):x for j,x in enumerate(endpoint_num(g,1))}
    for b in range(d,0,-1):
        for a in range(d-b+1):
            q,r=divmod(v.get((a,b),0),A)
            v[a,b]=r
            v[a,b-1]=v.get((a,b-1),0)+q
            v[a+1,b-1]=v.get((a+1,b-1),0)+q*(A-1)
    assert all(x>=0 for x in v.values())
    # (multiplicity, zeros, number of 1s, number of high shifts, high shift)
    return [(x,a,b,d-a-b,A) for (a,b),x in v.items() if x]


def word_poly(a,b,c,A):
    return [0]*a+mul([comb(b,j) for j in range(b+1)],
                     [comb(c,j)*A**(c-j) for j in range(c+1)])


def radix_transport(g,A,I):
    """Extract first I ordinary coefficients using adaptive radix, then carry.
    Uses exact actual residual inequalities, not the conservative large-size estimates.
    """
    d=len(g)-1; rem=g[:]; words=[]; nonpure=0
    for i in range(I):
        r=rem[i]; k=d-i
        assert r>=0
        if not r: continue
        b=min(A,iroot(r,k))
        if b==1:
            groups=[(r,k)]
        else:
            q,r0=divmod(r,b**k); groups=[(q,k)]
            for s in range(k):
                r0,v=divmod(r0,b); groups.append((v,s))
            assert r0==0
        for x,s in groups:
            if not x: continue
            w=(x,i,k-s,s,b)
            words.append(w)
            if b!=A or s!=k: nonpure+=x
            acc(rem,word_poly(*w[1:]),-x)
        assert rem[i]==0 and all(x==0 for x in rem[:i])
    # Exact check of the conductor hypothesis on the remaining polynomial.
    g1=rem[I:]; d1=len(g1)-1
    assert min(endpoint_num(g1,A)) >= (A-1)*d1*A**d1
    for x,a,b,c,A1 in carry(g1,A): words.append((x,a+I,b,c,A1))
    # Polynomial equality follows from the carry identities; check all coefficients too.
    out=[0]*(d+1)
    for w in words: acc(out,word_poly(*w[1:]),w[0])
    assert out==g and all(0<=w[4]<=A and w[0]>0 for w in words)
    return nonpure,len(words)


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-m',type=int,default=80)
    args=ap.parse_args(); M=args.max_m
    P,R=recurrences(M); E=secants(M)
    gs={m:q_identity(P[m],E,m) for m in range(1,M+1)}
    print('PASS positive-Q identities, exact tails, coefficient lower bounds:',M)
    # The variable-radix construction at near-rational cap, where the direct
    # uniform conductor may fail at early coordinates. These are finite samples.
    done=0
    for m in [8,12,16,24,32,48,64,80,100,128,160]:
        if m>M: continue
        g=gs[m]; d=len(g)-1
        B=max(4,(4*m*m-m-1+2*(3*m-1)-1)//(2*(3*m-1)))
        A=B+1
        e=endpoint_num(g,A); threshold=(6*m**3+2*m*m)*A**d
        I=1+max([-1]+[j for j,x in enumerate(e) if x<threshold])
        assert 0<=I<d
        nonpure,words=radix_transport(g,A,I)
        print('PASS radix m=%d cap=%d extracted=%d nonpure=%d words=%d' %
              (m,A,I,nonpure,words))
        done+=1
    print('PASS variable-radix finite samples:',done)


if __name__=='__main__': main()
