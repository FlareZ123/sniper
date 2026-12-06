#!/usr/bin/env python3
"""Literal d0 regression tests for all-m arbitrary-graph high-grade theorem.
Exact mode: integral unit pivots followed by integer SNF. Modular mode:
independently compute cokernel lengths over prime powers (not an exclusion
of unchecked primes). Python 3 + SymPy. Uses original-j matrix construction
from check_chromatic_general_agent24.py, never the support quotient.
"""
from itertools import combinations
from random import Random
from collections import defaultdict
from heapq import heappop, heappush
import argparse
from sympy import Matrix, ZZ, factorint
from sympy.matrices.normalforms import smith_normal_form
from check_chromatic_general_agent24 import direct_matrix, counts

def rank2(rows):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)

def graph_stats(n,edges):
    E=set(edges)
    def clique(T):return all(e in E for e in combinations(T,2))
    V=tuple(range(n));Ts=[T for T in combinations(V,3) if clique(T)]
    Qs=[Q for Q in combinations(V,4) if clique(Q)]
    Ss=[S for S in combinations(V,5) if clique(S)]
    c4,k4,t=counts(n,edges)
    ti={T:i for i,T in enumerate(Ts)}
    z3=k4-rank2(sum(1<<ti[T] for T in combinations(Q,3)) for Q in Qs)
    # A4: project the boundary of each triangle-containing tetrahedron
    # onto the nontriangle faces of the full simplex.
    U=[Q for Q in combinations(V,4) if any(clique(T) for T in combinations(Q,3))]
    ni={T:i for i,T in enumerate(T for T in combinations(V,3) if not clique(T))}
    b4=len(U)-rank2(sum(1<<ni[T] for T in combinations(Q,3) if T in ni) for Q in U)
    return c4-k4,t,k4,len(Ss),z3,b4

def expected(n,edges,m):
    free,t,k4,k5,z3,b4=graph_stats(n,edges)
    if m==4:b=b4
    elif m%2:b=k4
    elif m==6:b=(n-3)*k4-k5+z3
    else:b=(n-3)*k4
    if m%2:
        c=min(t,b);tor=[2]*(b-c)+[m]*(t-c)+[2*m]*c
    else:tor=[2]*b+[m]*t
    return free,tor

def pivot_reduce(rows,prime=None,mod=None):
    """Use invertible pivots, by estimated fill. Integer: only +/-1.
    Modular: units modulo p^k. Keep zero rows, since they are free generators.
    Each pivot deletes one row and column by invertible operations.
    """
    active=set(range(len(rows)));cols=defaultdict(set)
    for i,r in enumerate(rows):
        for j in r:cols[j].add(i)
    heap=[]
    def unit(a):return abs(a)==1 if prime is None else a%prime!=0
    def push(i,j):
        if unit(rows[i].get(j,0)):
            a,b=len(rows[i]),len(cols[j]);heappush(heap,((a-1)*(b-1),a+b,i,j))
    for i,r in enumerate(rows):
        for j in r:push(i,j)
    while heap:
        cost,ab,i,j=heappop(heap)
        if i not in active or not unit(rows[i].get(j,0)):continue
        a,b=len(rows[i]),len(cols[j]);nc=(a-1)*(b-1)
        if (nc,a+b)!=(cost,ab):heappush(heap,(nc,a+b,i,j));continue
        row=rows[i];inv=row[j] if prime is None else pow(row[j],-1,mod)
        for l in list(cols[j]-{i}):
            f=rows[l][j]*inv
            if mod:f%=mod
            for c,b in row.items():
                old=rows[l].get(c,0);new=old-f*b
                if mod:new%=mod
                if new:rows[l][c]=new;cols[c].add(l)
                elif old:del rows[l][c];cols[c].discard(l)
            for c in rows[l]:push(l,c)
        for c in row:cols[c].discard(i)
        active.remove(i)
    return [rows[i] for i in sorted(active)]

def smith_exact(rows):
    rows=pivot_reduce(rows);n=len(rows);rows=[r for r in rows if r]
    js=sorted({j for r in rows for j in r})
    if not rows:return n,[]
    M=Matrix([[r.get(j,0) for j in js] for r in rows]);D=smith_normal_form(M,domain=ZZ)
    diag=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
    return n-len(diag),[x for x in diag if x>1]

def length_pk(rows,p,k):
    """log_p |coker(A mod p^k)|, exact for every tested p,k."""
    mod=p**k;rows=[{j:a%mod for j,a in r.items() if a%mod} for r in rows]
    result=0
    for _ in range(k):
        rows=pivot_reduce(rows,p,mod);result+=len(rows)
        # Every remaining entry is divisible by p. Factoring it out adds
        # one p-length per remaining row, then reduces the modulus exponent.
        assert all(a%p==0 for r in rows for a in r.values())
        rows=[{j:a//p for j,a in r.items()} for r in rows];mod//=p
    return result

def valuation(n,p):
    v=0
    while n%p==0:v+=1;n//=p
    return v

def test(n,G,m,mode,verbose=False):
    G=tuple(sorted(G));j=(m-1)*(n-2)+1
    rows=direct_matrix(n,G,m,j);free,tor=expected(n,G,m)
    if mode=='exact':
        got=smith_exact(rows);assert got==(free,tor),(n,G,m,got,(free,tor),graph_stats(n,G))
    else:
        primes=[(p,valuation(2*m,p)+1) for p in factorint(2*m)]+[(101,1),(103,1)]
        for p,k in primes:
            got=length_pk(rows,p,k);want=k*free+sum(min(k,valuation(a,p)) for a in tor)
            assert got==want,(n,G,m,p,k,got,want,graph_stats(n,G))
    if verbose:print('PASS',mode,n,len(G),m,'stats',graph_stats(n,G),'free',free,'torsion',{a:tor.count(a) for a in set(tor)},flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument('--mode',choices=['exact','modular'],default='exact');p.add_argument('--exhaustive',type=int,default=4);p.add_argument('--min-n',type=int,default=2);p.add_argument('--max-n',type=int,default=4);p.add_argument('--m',type=int,nargs='+',default=[4,5,6,7,8]);p.add_argument('--complete-only',action='store_true');p.add_argument('--limit-eight',action='store_true');a=p.parse_args()
    count=0;rng=Random(20261206)
    for n in range(a.min_n,a.max_n+1):
        E=tuple(combinations(range(n),2))
        if a.complete_only:graphs=[E]
        elif n<=a.exhaustive:graphs=[tuple(e for i,e in enumerate(E) if mask>>i&1) for mask in range(1<<len(E))]
        else:
            graphs=[E,tuple(e for e in E if e!=(0,1)),tuple(e for e in E if e[0]//2!=e[1]//2)]
            for pp in [0.2,0.5,0.8]:graphs.append(tuple(e for e in E if rng.random()<pp))
        for G in graphs:
            for m in a.m:
                if a.limit_eight and n>=8 and m>6:continue
                test(n,G,m,a.mode,verbose=n>a.exhaustive or a.complete_only);count+=1
        print('n',n,'cumulative cases',count,flush=True)
    print('ALL-M',a.mode,'PASS',count,flush=True)
if __name__=='__main__':main()
