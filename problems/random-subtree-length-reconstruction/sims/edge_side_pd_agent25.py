"""Exact subset-hull diagnostics for observable internal edge-side reconstruction.
All input statistics calculated from direct hulls, not an edge-side recursion.
Python 3 + SymPy. Run beside rooted_pd_eisenstein_agent25.py.
"""
from collections import Counter, defaultdict
from itertools import combinations
from fractions import Fraction
from math import comb, gcd
from random import Random
import sympy as sp
from rooted_pd_eisenstein_agent25 import z, q, reconstruct


def data(edges,n):
    adj=defaultdict(list)
    for i,(a,b,w) in enumerate(edges):
        adj[a].append((b,i));adj[b].append((a,i))
    paths={}
    for a in adj:
        todo=[(a,-1,0)]
        while todo:
            v,p,M=todo.pop()
            if v<n: paths[a,v]=M
            for u,i in adj[v]:
                if u!=p: todo.append((u,v,M|(1<<i)))
    labels={m:[x for x in range(n) if m>>x&1] for m in range(1<<n)}
    def length(M):return sum(w for i,(_,_,w) in enumerate(edges) if M>>i&1)
    hull={}
    for m,L in labels.items():
        M=0
        for x,y in combinations(L,2):M|=paths[x,y]
        hull[m]=length(M)
    X=(1<<n)-1;total=hull[X]
    pend={x:total-hull[X^(1<<x)] for x in range(n)}
    bysize=defaultdict(list)
    for m,L in labels.items():bysize[len(L)].append(m)
    def subs(m):
        j=m
        while True:
            yield j
            if not j:break
            j=(j-1)&m
    def U(m):
        return sp.Poly(sum(z**j.bit_count()*q**hull[j] for j in subs(m)),z,q)
    def rootF(v,m):
        C=Counter()
        for j in subs(m):
            M=0
            for x in labels[j]:M|=paths[v,x]
            C[j.bit_count(),length(M)]+=1
        return sp.Poly(sum(c*z**k*q**h for (k,h),c in C.items()),z,q)
    sides={}
    for i,(u,v,w) in enumerate(edges):
        if u<n or v<n:continue
        C=sum(1<<x for x in range(n) if paths[u,x]>>i&1)
        sides[C]=(i,u,v,w) # C on v side, u complement endpoint
        sides[X^C]=(i,v,u,w)
    return locals()


def root_sig(d,v,m):
    return reconstruct(d['rootF'](v,m))


def unique_omissions(d):
    n=d['n'];X=d['X'];total=d['total'];h=d['hull'];by=d['bysize'];p=d['pend'];L=d['labels'];U=d['U'];sides=d['sides'];subs=d['subs']
    solved=nonterminal=0
    for k in range(2,n-1):
        buckets=defaultdict(list)
        for C in by[k]:buckets[total-h[X^C]].append(C)
        for b,cs in buckets.items():
            if len(cs)!=1:continue
            C=cs[0];D=X^C
            # Conditional nested suffix statistics; do not use side list.
            mu=Fraction(sum(p[x] for x in L[C]),k)
            lam={}
            for j in range(2,k+1):
                avg=Fraction(sum(total-h[X^S] for S in subs(C) if S.bit_count()==j),comb(k,j))
                lam[j]=comb(k,j)*(avg-j*mu)-sum(comb(k-s,j-s)*lam[s] for s in range(2,j))
            assert all(v>=0 and v.denominator==1 for v in lam.values())
            assert bool(lam[k])==(C in sides)
            if not lam[k]:continue
            a=int(lam[k]);solved+=1;nonterminal+=any(lam[j] for j in range(2,k))>0
            P=sp.Poly(sum(z**J.bit_count()*q**(h[D|J]-h[D]) for J in subs(C)),z,q)
            f=sp.Poly(sp.cancel(1+(P.as_expr()-1)/q**a),z,q)
            # Independently reconstruct the C component by factorization.
            i,u,v,w=sides[C];assert a==w
            assert f==d['rootF'](v,C)
            assert reconstruct(f)==root_sig(d,v,C)
            # U_C follows from that reconstructed rooted component; the direct
            # subset polynomial below is independent of root and is its check.
            cross=U(X)-U(C)-U(D)+sp.Poly(1,z,q)
            g=sp.Poly(sp.cancel(1+cross.as_expr()/((f.as_expr()-1)*q**a)),z,q)
            assert g==d['rootF'](u,D)
            assert reconstruct(g)==root_sig(d,u,D)
    return solved,nonterminal


def side_spectrum(d):
    n=d['n'];X=d['X'];h=d['hull'];by=d['bysize'];p=d['pend'];L=d['labels'];total=d['total'];subs=d['subs'];sides=d['sides']
    # D[k,j,h] = count-weighted B_k-k A moment for disjoint prefix J and
    # suffix C; replace uniform last-leaf A by its conditional mean.
    D=defaultdict(Counter)
    for k in range(2,n-1):
        for C in by[k]:
            deficit=total-h[X^C]-sum(p[x] for x in L[C])
            if not deficit:continue
            for J in subs(X^C):D[k,J.bit_count()][h[J]]+=deficit
    V=defaultdict(Counter)
    for k in range(2,n-1):
        for j in range(n-k+1):
            v=D[k,j].copy()
            for s in range(2,k):
                a=comb(n-s-j,k-s)
                for r,b in V[s,j].items():v[r]-=a*b
            V[k,j]=+v
            assert all(x>=0 for x in v.values())
            want=Counter()
            for C,(_,_,_,w) in sides.items():
                if C.bit_count()!=k:continue
                for J in subs(X^C):
                    if J.bit_count()==j:want[h[J]]+=w
            assert V[k,j]==want
    # Unique size split and coprime Hensel root allocation: verify cross-term
    # and disjoint mod(q-1) roots after removing z, for every eligible side.
    cases=0
    for s in range(2,n-1):
        if gcd(s,n-s)!=1 or sum(V[s,0].values())!=1:continue
        C=next(C for C in sides if C.bit_count()==s)
        Dm=X^C;i,u,v,w=sides[C];assert w==1
        F=d['rootF'](v,C);G=d['rootF'](u,Dm)
        cross=d['U'](X)-d['U'](C)-d['U'](Dm)+sp.Poly(1,z,q)
        assert sp.expand(cross.as_expr()-q*(F.as_expr()-1)*(G.as_expr()-1))==0
        f0=sp.cancel(((1+z)**s-1)/z);g0=sp.cancel(((1+z)**(n-s)-1)/z)
        assert sp.gcd(f0,g0)==1
        cases+=1
    return cases


def random_tree(n,rng,unit):
    es=[(i,n) for i in range(3)];nxt=n+1
    for i in range(3,n):
        if rng.randrange(3):
            j=rng.randrange(len(es));a,b=es.pop(j)
            es.extend([(a,nxt),(b,nxt),(i,nxt)]);nxt+=1
        else:es.append((i,rng.randrange(n,nxt)))
    pend=rng.randrange(1,4)
    return [(a,b,1 if unit else pend if min(a,b)<n else rng.randrange(1,7)) for a,b in es]


def main():
    rng=Random(20261203);tests=solved=nonterminal=split=0
    # Three size-2 terminal groups with equal pendants and unequal stems.
    ex=[(0,6,1),(1,6,1),(2,7,1),(3,7,1),(4,8,1),(5,8,1),
        (6,9,1),(7,9,2),(8,9,3)]
    d=data(ex,6);a,b=unique_omissions(d);assert a>=3
    solved+=a;nonterminal+=b;split+=side_spectrum(d);tests+=1
    for n in range(4,10):
        for _ in range(8):
            for unit in (False,True):
                d=data(random_tree(n,rng,unit),n)
                a,b=unique_omissions(d);solved+=a;nonterminal+=b
                split+=side_spectrum(d);tests+=1
    print(f'{tests} trees: exact edge-side spectra PASS; {solved} unique omission edge-side reconstructions ({nonterminal} nonterminal); {split} coprime singleton split checks PASS')

if __name__=='__main__':main()
