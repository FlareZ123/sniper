#!/usr/bin/env python3
"""Independent exact finite diagnostics for the near-top ladder theorem.
No imported author checker.  Run with Python 3; all arithmetic integral.
"""
from itertools import combinations
from math import comb
import sys

def edges(n,t):
    # The paper's original coordinates (i,r) numbered 2*i+r.
    G=[set() for _ in range(2*n)]
    def add(a,b): G[a].add(b); G[b].add(a)
    for i in range(n):
        add(2*i,2*i+1)
        for r in range(2):
            add(2*i+r,2*((i+1)%n)+(r ^ (t if i==n-1 else 0)))
    return G

def disconnected(G,removed):
    alive=set(range(len(G)))-set(removed)
    frontier=[next(iter(alive))]; seen=set(frontier)
    while frontier:
        v=frontier.pop()
        for w in G[v]&alive-seen:
            seen.add(w);frontier.append(w)
    return seen != alive

def check(n,t):
    N=2*n; mu=(n+t)%2
    G=edges(n,t)
    P={tuple(sorted((v,w^1))) for v in range(N) for w in G[v] if w//2!=v//2}
    R={(2*i,2*i+1) for i in range(n)}
    H=P|R
    three={q for q in combinations(range(N),3) if disconnected(G,q)}
    assert three=={tuple(sorted(S)) for S in G}
    facets={q for q in combinations(range(N),4) if disconnected(G,q)}
    A={tuple(sorted(S|{w})) for v,S in enumerate(G) for w in range(N) if w!=v and w not in S}
    B=set()
    for e,f in combinations(H,2):
        if set(e)&set(f): continue
        ce={x//2 for x in e}; cf={x//2 for x in f}
        if e in R and f in R and (next(iter(ce))-next(iter(cf)))%n in (1,n-1): continue
        if e in P and f in P and ce&cf: continue
        B.add(tuple(sorted(e+f)))
    assert facets==A|B
    tri={q for F in facets for q in combinations(F,3)}
    pair={q for F in facets for q in combinations(F,2)}
    delta=(10 if n==5 else 4 if n==6 else 0) if not mu else 0
    assert (len(A),len(B),len(A&B))==(4*n*n-10*n,(9*n*n-23*n)//2,6*n)
    assert (len(pair),len(tri),len(facets))==(comb(N,2),10*n*(n-3)+delta,n*(17*n-55)//2)
    if not mu:
        # Cross-sheet gauge: s=r xor (i mod 2), with no seam twist when mu=0.
        def sheet(v):return (v%2)^((v//2)%2)
        def gap(i,j):return (j>i)-(j<i)
        def z(v):
            # Permute the two A vertices to the front, keeping order within them.
            if sum(sheet(x)==0 for x in v)!=2:return 0
            aa=[x//2 for x in v if sheet(x)==0]; b=next(x//2 for x in v if sheet(x)==1)
            inv=sum(sheet(v[i])==1 and sheet(v[j])==0 for i in range(3) for j in range(i+1,3))
            return (-1)**inv*(gap(aa[1],b)-gap(aa[0],b))
        def dz(v):return sum((-1)**i*z(v[:i]+v[i+1:]) for i in range(4))
        assert all(dz(F)==0 for F in facets)
        def Avertex(i):return 2*(i%n)+((i%n)%2)
        def Bvertex(i):return Avertex(i)^1
        assert all(dz((Avertex(i-1),Avertex(i),Bvertex(i),Bvertex(i+1)))==1 for i in range(n))
    return len(facets),len(tri)

if __name__=='__main__':
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 15
    total4=total3=0
    for n in range(5,limit+1):
        for t in (0,1):
            f3,f2=check(n,t);total4+=comb(2*n,4);total3+=comb(2*n,3)
            print(f'n={n} t={t} f2={f2} f3={f3} PASS',flush=True)
    print(f'PASS {2*(limit-4)} graphs; {total3} triple and {total4} quadruple deletion tests')
