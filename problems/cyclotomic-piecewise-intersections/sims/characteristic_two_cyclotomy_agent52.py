#!/usr/bin/env python3
"""Exact finite diagnostic for the char-2 grouped quadratic/affine law.
Only Python standard library. Run: python3 characteristic_two_cyclotomy_agent52.py
No empirical assertion is used in the asymptotic proof.
"""
from collections import Counter, defaultdict
from itertools import product
from math import gcd
from random import Random

# Primitive binary field polynomials (verified by generator orbit).
POLY = {2:0b111, 3:0b1011, 4:0b10011, 6:0b1000011,
        8:0b100011101, 10:0b10000001001}

class Field:
    def __init__(self,n):
        self.n=n; self.q=1<<n; self.poly=POLY[n]
        self.exp=[]; x=1
        for _ in range(self.q-1):
            self.exp.append(x)
            x <<= 1
            if x & self.q: x ^= self.poly
        assert x==1 and len(set(self.exp))==self.q-1
        self.log={x:i for i,x in enumerate(self.exp)}
        self.trace=[self.tr(x) for x in range(self.q)]
    def mul(self,a,b):
        return self.exp[(self.log[a]+self.log[b])%(self.q-1)] if a and b else 0
    def div(self,a,b):
        assert b
        return self.exp[(self.log[a]-self.log[b])%(self.q-1)] if a else 0
    def tr(self,x):
        z=0
        for _ in range(self.n):
            z ^= x; x=self.mul(x,x)
        assert z in (0,1)
        return z
    def cl(self,x,m): return self.log[x]%m

def groups(pieces):
    out=defaultdict(set)
    for i,p in enumerate(pieces): out[p].add(i)
    return list(out.items())

def relation_space(F,Q):
    out=[]
    for e in product(range(2),repeat=len(Q)):
        d=defaultdict(int); c=defaultdict(int)
        for bit,((A,B,C),I) in zip(e,Q):
            if bit: d[B]^=A; c[B]^=F.mul(A,C)
        if not any(d.values()) and not any(c.values()): out.append(e)
    return out

def conv(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): r[i+j]+=a*b
    return r

def model(F,m,pieces):
    G=groups(pieces); Q=[z for z in G if z[0][0]]; L=[z for z in G if not z[0][0]]
    R=relation_space(F,Q)
    H=[g for g in product(range(2),repeat=len(Q)) if all(sum(a*b for a,b in zip(g,r))%2==0 for r in R)]
    assert len(R)*len(H)==2**len(Q)
    C=sorted({p[2] for p,I in G}); B=sorted({p[1] for p,I in L})
    sums=Counter(); M=0
    for pot in product(range(m),repeat=len(C)+len(B)):
        t=dict(zip(C,pot)); u=dict(zip(B,pot[len(C):]))
        hits=sum((t[c]-u[b])%m in I for (a,b,c),I in L)
        ps=[]
        for (a,b,c),I in Q:
            h=[0,0,0]; s=(t[c]-F.cl(a,m))%m
            for v in range(m): h[int(v in I)+int((s-v)%m in I)]+=1
            assert sum(h)==m and h[1]+2*h[2]==2*len(I)
            ps.append(h)
        M=max(M,hits+sum(2 if p[2] else 1 for p in ps))
        for g in H:
            p=[0]*hits+[1]
            for bit,h in zip(g,ps): p=conv(p,[m] if bit else h)
            for k,v in enumerate(p): sums[k]+=v
    denom=len(H)*m**(len(C)+len(B)+len(Q))
    assert sum(sums.values())==denom
    assert max(k for k,v in sums.items() if v)==M
    return Q,L,R,H,sums,denom,M

def check(F,m,pieces,tag):
    Q,L,R,H,p,denom,M=model(F,m,pieces)
    q=F.q; f=[0]*q
    for x in range(1,q):
        A,B,C=pieces[F.cl(x,m)]; f[x]=F.mul(A,F.mul(x,x))^F.mul(B,x)^C
    exceptions={(B,C) for (A,B,C),I in L if B and C}
    hist=Counter(); max_all=0; max_regular=0; E=0; nreg=0; nrel=0
    for a in range(1,q):
        counts=[0]*q
        for x in range(1,q): counts[f[x]^F.mul(a,x)]+=1
        for b in range(1,q):
            n=counts[b]; hist[n]+=1; max_all=max(max_all,n)
            if (a,b) in exceptions:
                group=next(I for (A,B,C),I in L if (B,C)==(a,b))
                assert n >= len(group)*(q-1)//m
                E=max(E,n)
            else:
                assert n<=M,(q,m,tag,a,b,n,M)
                max_regular=max(max_regular,n); nreg+=1
            if all(a!=B and b!=C for (A,B,C),I in Q):
                g=tuple(F.trace[F.div(F.mul(A,b^C),F.mul(a^B,a^B))] for (A,B,C),I in Q)
                assert g in H
                nrel+=1
    assert max_all<=max(M,E)
    assert sum(hist.values())==(q-1)**2
    tv=sum(abs(hist[k]*denom-p[k]*(q-1)**2) for k in set(hist)|set(p))/(2*denom*(q-1)**2)
    print(f'{tag:20s} q={q:4} m={m:2} groups={len(Q)+len(L):2} rank={len(H).bit_length()-1:2} M={M:2} max={max_all:2} E={E:2} TV={tv:.5f} trace-checks={nrel}')
    return (q-1)**2,nrel

def main():
    rng=Random(5207); tests=0; lines=trace_checks=0
    for n,m in [(2,3),(4,3),(6,3),(8,3),(10,3),(4,5),(8,5),(3,7),(6,7),(6,9),(4,15),(8,15)]:
        F=Field(n); e=(F.q-1)//m
        P=[(F.exp[e*i],0,0) for i in range(m)]
        a,b=check(F,m,P,'monomial'); tests+=1;lines+=a;trace_checks+=b
        assert model(F,m,P)[-1]==m+gcd(m,e+2)
    for n in (4,6,8):
        F=Field(n); q=F.q
        for rep in range(8):
            m=3
            if rep==0: P=[(1,1,1),(2,1,1),(3,1,1)] # dependent trace bits
            elif rep==1: P=[(1,1,1),(2,1,2),(3,1,3)]
            elif rep==2: P=[(1,1,1),(1,1,1),(0,1,1)] # grouped and matching
            elif rep==3: P=[(0,1,1),(0,2,1),(0,2,2)] # affine graph
            elif rep==4: P=[(1,0,0),(2,0,0),(0,0,1)]
            else: P=[(rng.randrange(q),rng.randrange(4),rng.randrange(4)) for i in range(m)]
            a,b=check(F,m,P,f'mixed-{rep}'); tests+=1;lines+=a;trace_checks+=b
    print(f'PASS {tests} configurations, {lines} off-axis lines, {trace_checks} trace vectors')

if __name__=='__main__': main()
