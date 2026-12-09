#!/usr/bin/env python3
"""Exact all-k Hermite certificate for Fernando--Kousik Q6.3, e=4.
No external libraries.  All computations are integer/XOR.
The optional finite check independently evaluates the literal reduced polynomial.
"""
from itertools import product
from collections import defaultdict
import sys

def require(b,msg):
    if not b: raise ValueError(msg)

def xoradd(S,a):
    if a in S: S.remove(a)
    else: S.add(a)

def unit(i): return tuple(int(j==i%4) for j in range(4))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def conv(A,B):
    C=set()
    for a in A:
        for b in B: xoradd(C,add(a,b))
    return C

def support(I,full=False):
    # I: the two selected exponent bits in a column; J: trace-term selection;
    # K: bits of the reduced exponent of D.  full=True restricts K to 15.
    S=set(); V={unit(j) for j in range(4)}
    for J in range(16):
        if J&~I: continue
        for K in ([15] if full else range(16)):
            m=tuple(((J>>((j-1)%4))&1)-((J>>j)&1)-((K>>j)&1) for j in range(4))
            N={tuple(((I>>((j-1)%4))&1)-((J>>((j-1)%4))&1) for j in range(4))}
            for _ in range(J.bit_count()): N=conv(N,V)
            for j in range(4):
                if K>>j&1: N=conv(N,{unit(j+2),unit(j+3)})
            for n in N:
                require(sum(m)+sum(n)==2 and min(m)>=-2 and max(m)<=1 and min(n)>=0 and max(n)<=4,'digit bounds')
                xoradd(S,m+n)
    return S

def parity(c): return sum((a&1)<<i for i,a in enumerate(c))
def rot(c): return c[3:4]+c[:3]+c[7:8]+c[4:7]
# Pair of cyclic carry vectors: first carry is -1 or 0, second is 0..3.
C=[c for c in product(*([range(-1,1)]*4+[range(4)]*4)) if sum(c)==2]
ix={c:j for j,c in enumerate(C)}
rotindex=[ix[rot(c)] for c in C]
require(len(C)==480,'state count')

def graph(I,full):
    S=support(I,full);p=defaultdict(list)
    for m in sorted(S): p[parity(m)].append(m)
    return [[ix[d] for m in p[parity(c)] if (d:=tuple((x+y)//2 for x,y in zip(c,m))) in ix] for c in C]

def xor_sum(vals):
    s=0
    for x in vals: s^=x
    return s

def step(G,F): return tuple(xor_sum(F[d] for d in ds) for ds in G)
def moment(G,H,F):
    T=step(G,step(G,step(H,F))) # prefix column masks 3,3,5; rest 3
    return xor_sum((T[r]>>i)&1 for i,r in enumerate(rotindex))

def check():
    for full,a,b,expected in [(False,3,15,0),(True,2,3,1)]:
        G,H=graph(3,full),graph(5,full)
        F=[tuple(1<<i for i in range(len(C)))]
        for _ in range(b): F.append(step(G,F[-1]))
        require(F[a]==F[b],('whole transfer identity',full,a,b))
        require(all(moment(G,H,F[t])==expected for t in range(b)),('all initial moments',full))
        print('PASS flag',int(full),'supports',len(support(3,full)),len(support(5,full)),
              'edges',sum(map(len,G)),sum(map(len,H)),'period',a,b-a,'moment',expected)
    print('PASS every k>=3: exact Hermite power sum 1')

def finite():
    for k,poly in [(3,4179),(4,65581),(5,1048585)]:
        q=1<<k;Q=q**4;N=Q-1;d=5*q*q-4*q-1
        e=[0]*(2*N);l=[-1]*Q;x=1
        for i in range(N):
            require(l[x]==-1,'primitive cycle');e[i]=x;l[x]=i
            x<<=1
            if x&Q:x^=poly
        require(x==1 and all(i>=0 for i in l[1:]),'complete multiplicative cycle')
        e[N:]=e[:N]
        def fr(x): return e[(l[x]*q)%N] if x else 0
        s=0
        for x in range(Q):
            a=fr(x);b=fr(a);c=fr(b);t=x^a^b^c;D=b^c
            g=a^(e[l[t]+(l[D]*(q-1))%N] if t and D else 0)
            if g:s^=e[(l[g]*d)%N]
        require(s==1,('literal finite field moment',k));print('PASS literal k',k,'d',d,'sum',s)
if __name__=='__main__':
    check()
    if '--finite' in sys.argv: finite()
