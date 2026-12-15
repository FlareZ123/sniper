#!/usr/bin/env python3
"""Literal finite-dimensional diagnostics for perpendicular Schur incidence."""
from itertools import product
from random import Random
from collections import Counter
from functools import lru_cache as cache
from test_pencil_descent49 import dot,lin,transpose,span,basis,pencil_nullity
from perp_spectral49 import (possible_types,sym_rank_count,radical_cells,witness_cells,
                            bound_fixed,elementary,combined)

@cache(None)
def spaces(n):
    levels=[{frozenset((0,))}]
    for k in range(n):
        nxt=set()
        for S in levels[-1]:
            for x in range(1,1<<n):
                if x not in S:nxt.add(S|frozenset(x^y for y in S))
        levels.append(nxt)
    return levels

def dim(S):
    assert len(S)>0 and len(S)&(len(S)-1)==0
    return len(S).bit_length()-1

def restrict(h,B):
    return [sum(dot(x,lin(h,y))<<i for i,y in enumerate(B)) for x in B]
def rk(h):return len(basis(h))
def symrows(n,alt):
    return [1<<(i^1 if alt else i) for i in range(n)]
def isalt(h):return not any(row>>i&1 for i,row in enumerate(h))
def omega(n,x,y):
    mask=(1<<n)-1
    return dot(x&mask,y>>n)^dot(x>>n,y&mask)

def check_symmetric():
    total=0
    for d in range(7):
        for alt in possible_types(d):
            h=symrows(d,alt)
            for v,level in enumerate(spaces(d)):
                hist=Counter(rk(restrict(h,basis(sorted(S)))) for S in level)
                for b in range(v+1):
                    assert hist[b]==sym_rank_count(d,alt,v,b),(d,alt,v,b,hist)
                    total+=1
    for r in range(6):
        for rho in range(r+1):
            for alt in possible_types(rho):
                h=[0]*(r-rho)+[x<<(r-rho) for x in symrows(rho,alt)]
                for s in range(r-rho+1):
                    C=set(range(1<<s))
                    for j,level in enumerate(spaces(r)):
                        hist=Counter((dim(set(S)&C),rk(restrict(h,basis(sorted(S))))) for S in level)
                        exp={(i,b):num for i,b,num in radical_cells(r,s,rho,alt,j)}
                        assert dict(hist)==exp,(r,s,rho,alt,j,hist,exp)
                        total+=1
    return total

@cache(None)
def graphs(n):
    out=[]
    ij=[(i,j) for i in range(n) for j in range(i,n)]
    for bits in product(range(2),repeat=len(ij)):
        M=[0]*n
        for (i,j),x in zip(ij,bits):
            if x:M[i]|=1<<j;M[j]|=1<<i
        out.append(frozenset(span([(1<<i)|(M[i]<<n) for i in range(n)])))
    return out

def sample(n,rng):
    N=2*n;d=rng.randrange(N+1)
    Wset=rng.choice(tuple(spaces(N)[d]))
    W=basis(sorted(Wset));coord={v:i for i,v in enumerate(span(W))}
    def inW(S):return basis(sorted(coord[x] for x in S))
    O=[sum(omega(n,x,y)<<i for i,y in enumerate(W)) for x in W]
    h=[rng.randrange(1<<d) for _ in range(d)]
    for i in range(d):
        for j in range(i):
            h[i]=(h[i]&~(1<<j))|((((h[j]>>i)&1)^((O[i]>>j)&1))<<j)
    ht=transpose(h,d)
    R={x for x in range(1<<d) if lin(O,x)==0}
    C={x for x in R if lin(h,x)==0 and lin(ht,x)==0}
    a=d-rk(h);r=dim(R);s=dim(C);c=N-d
    hr=restrict(h,basis(sorted(R)));rho=rk(hr);alt=isalt(hr)
    wp={x for x in range(1<<N) if all(omega(n,x,w)==0 for w in W)}
    wb=basis(sorted(wp));wpvec=span(wb)
    for z,level in enumerate(spaces(c)):
        hist=Counter()
        for Zc in level:
            Z={wpvec[x] for x in Zc};Zb=basis(sorted(Z))
            if any(omega(n,x,y) for x in Zb for y in Zb):continue
            A=set(coord[x] for x in Z&set(Wset))
            j=dim(A);i=dim(A&C);b=rk(restrict(h,basis(sorted(A))))
            hist[j,i,b]+=1
        assert dict(hist)=={(j,i,b):cnt for j,i,b,cnt in witness_cells(c,r,s,rho,alt,z)},(n,W,h,z,hist)
    vals=[]
    for g in (1,2):
        bad=0
        for L in graphs(n):
            U=L&Wset;t=dim(U)
            bad+=rk(restrict(h,inW(U)))<=2*t-d+g-1
        # Maximal safe spectral cap for arbitrary h (not necessarily signed).
        K=max(0,d-c)
        for cap in (elementary,combined):
            val=bound_fixed(n,d,r,g,a,s,rho,alt,K,cap,sizes=lambda k:range(k+1))
            assert bad<=val,(n,W,h,g,bad,val,a,s,rho,alt,K)
            vals.append(val)
    return len(vals)

def main():
    print('PASS symmetric rank and radical profiles:',check_symmetric(),flush=True)
    rng=Random(49491);tests=0
    for n in range(1,4):
        for _ in range(100):tests+=sample(n,rng)
    print('PASS literal external witness / graph upper counts:',tests,flush=True)
if __name__=='__main__':main()
