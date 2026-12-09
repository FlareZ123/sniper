#!/usr/bin/env python3
"""Exact certificates for the free-involution density construction."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction

def gp(n):
    return ([(i,(i+1)%n) for i in range(n)] +
            [(i,n+i) for i in range(n)] +
            [(n+i,n+(i+2)%n) for i in range(n)])

def flow_poly(n,edges):
    m=len(edges); C=Counter()
    for mask in range(1<<m):
        parent=list(range(n)); c=n
        def find(i):
            while parent[i]!=i: i=parent[i]
            return i
        for j,(u,v) in enumerate(edges):
            if mask>>j&1:
                x,y=find(u),find(v)
                if x!=y: parent[x]=y; c-=1
        k=mask.bit_count()
        C[k-n+c]+=(-1)**(m-k)
    return [C[i] for i in range(max(C)+1)]

def poly_value(coeff,x):
    y=0
    for a in reversed(coeff): y=y*x+a
    return y

P=flow_poly(10,gp(5))
assert P==[240,-620,624,-325,95,-15,1]
# Directly check the quotient is GP(5,2) and the edge action is free.
def pair(e): return tuple(sorted(e))
def sigma(i): return (i//10)*10+(i%10+5)%10
def proj(i): return (i//10)*5+i%5
D={pair(e) for e in gp(10)}
assert len(D)==30 and all(pair((sigma(u),sigma(v))) in D and pair((sigma(u),sigma(v)))!=(u,v) for u,v in D)
assert {pair((proj(u),proj(v))) for u,v in D}=={pair(e) for e in gp(5)}
# The explicit planar embedding has 10 five-sided faces and two pentagon caps.
faces=[[i,(i+1)%10,(i+2)%10,10+(i+2)%10,10+i] for i in range(10)]
faces += [[10+i for i in range(0,10,2)],[10+i for i in range(1,10,2)]]
inc={e:[] for e in D}
for i,f in enumerate(faces):
    for u,v in zip(f,f[1:]+f[:1]): inc[pair((u,v))].append(i)
assert all(len(z)==2 for z in inc.values())
I={pair(tuple(z)) for z in inc.values()}; assert len(I)==30
# Independent-set partition DP gives chromatic polynomial in falling-factorial basis.
n=12; adj=[0]*n
for i,j in I: adj[i]|=1<<j; adj[j]|=1<<i
ind=[True]*(1<<n)
for M in range(1,1<<n):
    bit=M&-M;i=bit.bit_length()-1
    ind[M]=ind[M^bit] and not (adj[i]&M)
@lru_cache(None)
def partitions(M):
    if not M: return (1,)
    bit=M&-M;rest=M^bit; S=rest;c=[0]*(M.bit_count()+1)
    while True:
        if ind[S|bit]:
            for k,x in enumerate(partitions(M^(S|bit))): c[k+1]+=x
        if S==0:break
        S=(S-1)&rest
    return tuple(c)
C=partitions((1<<n)-1)
assert C==(0,0,0,0,10,660,4908,10008,7900,2800,470,36,1)
# Divide the chromatic polynomial by x, using (x)_k/x = product_{i=1}^{k-1}(x-i).
def dodeca_value(x):
    v=0; term=1
    for k in range(1,n+1):
        if k>1:term*=x-(k-1)
        v+=C[k]*term
    return v

def value(x,a,b):
    F=(x-1)**a*(x-2)*(x-3)**b
    return dodeca_value(x)**2*F+poly_value(P,x)

brackets=0;maxA=0;maxB=0
for interval in range(4):
    for j in range(1,9):
        lo=Fraction(10*interval+j,10);hi=lo+Fraction(1,10)
        # For this finite certificate, check any sign crossing of the bracket in (2).
        for b in range(1,150):
            for a in range(1,150):
                if value(lo,a,b)*value(hi,a,b)<0:break
            else:continue
            break
        else:raise AssertionError((lo,hi))
        assert value(lo,a,b)*value(hi,a,b)<0
        brackets+=1; maxA=max(maxA,a);maxB=max(maxB,b)
        print(lo,hi,a,b)
print('Petersen:',P,'dual partition counts:',C)
print('brackets',brackets,'max a,b',maxA,maxB)
