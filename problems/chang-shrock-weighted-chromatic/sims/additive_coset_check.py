"""Exact diagnostics for additive-coset arrangement realization.
No experimental inequality is used in the theorem proof.
"""
from fractions import Fraction as F
from itertools import product, combinations
from random import Random

def mul(p,q):
    z=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z

def poly(n, edges, w, B):
    s=len(w[0]) if n else 0
    z=[F(0)]*(n+1)
    for mask in range(1<<len(edges)):
        par=list(range(n)); c=F(1)
        def root(i):
            while par[i]!=i: i=par[i]
            return i
        for i,(u,v,p) in enumerate(edges):
            if mask>>i&1:
                c*=-F(p,B); par[root(u)]=root(v)
        if not c: continue
        groups={}
        for i in range(n): groups.setdefault(root(i),[]).append(i)
        t=[c]
        for C in groups.values():
            off=F(-s)
            for k in range(s):
                f=F(1)
                for i in C: f*=F(w[i][k],B)
                off+=f
            t=mul(t,[off,F(1)])
        for i,x in enumerate(t): z[i]+=x
    return z

def value(P,x): return sum(c*x**i for i,c in enumerate(P))

def count_arr(n,edges,w,B,q):
    # Each integer encodes the binary-vector additive group of a finite field.
    # The low coordinates are the H fiber; the high coordinates label colors.
    b=B**(len(edges)+1); Q=b*q; s=len(w[0]) if n else 0
    domain=[[x for x in range(Q) if x//b>=s or x%B<w[v][x//b]] for v in range(n)]
    N=0; powers=[B**(i+1) for i in range(len(edges))]
    for xs in product(*domain):
        if all(xs[u]//b!=xs[v]//b or ((xs[u]^xs[v])//powers[i])%B>=p
               for i,(u,v,p) in enumerate(edges)):
            N+=1
    return N,b

def check(n,edges,w,B,qs):
    P=poly(n,edges,w,B)
    a=[(-1)**j*P[n-j] for j in range(n+1)]
    assert a[0]==1 and all(x>=0 for x in a), (edges,w,a)
    for j in range(1,n):
        assert j*a[j]**2>=(j+1)*a[j-1]*a[j+1],(edges,w,j,a)
    seen_zero=False
    for x in a:
        assert not(seen_zero and x>0)
        seen_zero |= x==0
    for q in qs:
        N,b=count_arr(n,edges,w,B,q)
        assert N==b**n*value(P,q),(edges,w,B,q,N,P)
    return len(qs),max(0,n-1)

def main():
    rng=Random(99); cases=ident=lc=0
    for n in range(1,4):
        all_edges=list(combinations(range(n),2))
        # Every binary graph support; 2-coordinate vertex weights; 3 penalty levels.
        for pp in product(range(3),repeat=len(all_edges)):
            edges=[(u,v,p) for (u,v),p in zip(all_edges,pp) if p]
            for s in (0,1,2):
                for _ in range(3):
                    w=[[rng.randrange(3) for _ in range(s)] for v in range(n)]
                    qs=[2] if len(edges)>1 else [2,4]
                    x,y=check(n,edges,w,2,qs); cases+=1;ident+=x;lc+=y
    # Denominator 4, cases small enough for independent point enumeration.
    for _ in range(30):
        edges=[(0,1,rng.randrange(5))]
        w=[[rng.randrange(5) for _ in range(2)] for v in range(2)]
        x,y=check(2,edges,w,4,[2,4]); cases+=1;ident+=x;lc+=y
    # Broader exact coefficient-only checks, up to 6 vertices and 15 edges.
    for _ in range(200):
        n=rng.randrange(1,7); B=8
        edges=[(u,v,rng.randrange(B+1)) for u,v in combinations(range(n),2) if rng.random()<.45]
        s=rng.randrange(4); w=[[rng.randrange(B+1) for _ in range(s)] for v in range(n)]
        x,y=check(n,edges,w,B,[]); cases+=1;ident+=x;lc+=y
    print(f'PASS: {cases} polynomials, {ident} direct point-count identities, {lc} factorial-LC inequalities')
if __name__=='__main__': main()
