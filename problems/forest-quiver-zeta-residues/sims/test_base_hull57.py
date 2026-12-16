#!/usr/bin/env python3
"""Independent literal-face and rational-norm diagnostics for forest_base_hull57."""
from fractions import Fraction as F
from random import Random
from math import gcd,lcm
from forest_leaf_parent57 import literal_faces,cut_counts,composition,direct_three,three_rows,expand
from forest_leaf_mass75 import factor,primes_to,phi,vp
from forest_base_hull57 import base_cap,iso_cap,weights,base_bound,iso_bound,base_witnesses,iso_nonprimitive,refine_row,tail_need

def tailcut(w,arcs,R):
    n=len(w);adj=[[] for _ in w]
    for a,b in arcs:adj[a].append(b);adj[b].append(a)
    e=0
    for a,b in arcs:
        seen={b};stack=[a];val=0
        while stack:
            u=stack.pop()
            if u in seen:continue
            seen.add(u);val+=w[u];stack.extend(adj[u])
        e+=val%R==0
    return e

def random_core(rng):
    while True:
        n=rng.randrange(4,10)
        und=[(i,rng.randrange(i)) for i in range(1,n)]
        adj=[[] for _ in range(n)]
        for a,b in und:adj[a].append(b);adj[b].append(a)
        ls={i for i in range(n) if len(adj[i])==1}
        if len(ls)>=3:break
    ins=set(range(n))-ls;root=rng.choice(sorted(ins));arcs=[];seen={root};q=[root]
    for a in q:
        for b in adj[a]:
            if b not in seen:seen.add(b);q.append(b);arcs.append((a,b))
    for j,(a,b) in enumerate(arcs):
        if b in ins and rng.randrange(2):
            cand=arcs[:];cand[j]=(b,a)
            if {a for a,b in cand}==ins:arcs=cand
    return arcs,sorted(ls),sorted(ins)

def check_faces():
    rng=Random(571212);nb=ni=faces=strong=0
    for trial in range(320):
        arcs,ls,ins=random_core(rng);L=len(ls);n=len(ls)+len(ins)
        r=rng.randrange(1,5);rank=r+1
        k=rng.choice([d for d in range(1,rank+1) if rank%d==0])
        ell=rng.choice([p for p in primes_to(31) if (p-1)%k==0]);U=ell**rng.randrange(1,3)
        M=U*rng.randrange(max(1,(n+U-1)//U),max(2,(n+U-1)//U+4))
        S=rng.randrange(L,M-len(ins)+1)
        c=composition(S,ls,rng);c.update(composition(M-S,ins,rng));w=[c[i] for i in range(n)]
        R=M//U*k
        G,nf=literal_faces(w,arcs,r,R);faces+=nf
        e=tailcut(w,arcs,R);d=G-1-e;cap=base_cap(L,k,U,F(S,M))
        assert d<=cap,(w,arcs,r,R,d,cap)
        assert cap<=min(U-2,(U-1)//k+L-3)
        strong+=cap<min(U-2,(U-1)//k+L-3);nb+=1
        # All prime-primary scales at the isolated all-leaf order; includes
        # many nonprimitive scales and R|nM, with independent R|K check.
        K=(r*(L-1)-1)*M+S;C=F(K,M)
        for ell,u in factor(K):
            for j in range(1,u+1):
                U=ell**j;R=K//U
                G,nf=literal_faces(w,arcs,r,R);faces+=nf
                _,_,cut,e=cut_counts(w,arcs,r,R)
                d=G-1-e;cap=iso_cap(L,r,C,U,F(S,M),rank*M%R==0)
                assert d<=cap,(w,arcs,r,R,d,cap)
                ni+=1
    print('LITERAL FACE CHECK PASS',nb,'base',ni,'isolated',faces,'face visits',strong,'strict scalar base improvements',flush=True)

def H_poly(w,arcs,r):
    import sympy as sp
    X=sp.Symbol('X');n=len(w);M=sum(w);E=[w[i]+M*r for i in range(n)]
    for a,b in arcs:E[a]-=M*r
    valid=[m for m in range(1,2**n-1) if all(not (m>>b&1) or m>>a&1 for a,b in arcs)]
    Z={0:sp.Integer(1)}
    for m in sorted(valid,key=int.bit_count):
        e=sum(E[i] for i in range(n) if m>>i&1)
        assert e!=0
        v=-1/(1-X**e) if e>0 else X**(-e)/(1-X**(-e)) # z=X^-e
        Z[m]=sp.cancel(v*sum(z for m0,z in Z.items() if m0&m==m0))
    H=sp.cancel(sum(Z.values()));N,D=map(lambda z:sp.Poly(z,X,domain='ZZ'),sp.fraction(H))
    return X,N,D

def norm_tests():
    import sympy as sp
    fixtures=[([7,1,1,1],[(0,1),(0,2),(0,3)],1),
              ([12,1,1,1],[(0,1),(0,2),(0,3)],1),
              ([10,2,2,1],[(0,1),(0,2),(0,3)],1),
              ([4,3,2,1,1,1],[(0,2),(0,3),(1,2),(1,4),(2,5)],1),
              ([2,3,1,1,1],[(0,1),(1,2),(1,3),(0,4)],1),
              ([3,1,1,1],[(0,1),(0,2),(0,3)],2)]
    count=delta_count=0
    for w,arcs,r in fixtures:
        M=sum(w);ls,_,_,_=cut_counts(w,arcs,r,1);L=len(ls);S=sum(w[i] for i in ls);K=(r*(L-1)-1)*M+S
        X,N,D=H_poly(w,arcs,r);pk=sp.Poly(sp.cyclotomic_poly(K,X),X,domain='ZZ')
        assert D.rem(pk).is_zero and not D.exquo(pk).rem(pk).is_zero and not N.rem(pk).is_zero
        norm=abs(int(N.resultant(pk)));assert norm
        for ell,u in factor(K):
            s=F(0)
            for j,a in enumerate(weights(ell,u),1):
                R=K//ell**j;pR=sp.Poly(sp.cyclotomic_poly(R,X),X,domain='ZZ')
                DD=D;d=0
                while DD.rem(pR).is_zero:d+=1;DD=DD.exquo(pR)
                _,_,_,e=cut_counts(w,arcs,r,R);delta=int((r+1)*M%R==0)
                s+=a*(d-1-e+delta);delta_count+=delta
            assert s==F(vp(norm,ell),phi(K)),(w,arcs,r,K,ell,s,F(vp(norm,ell),phi(K)))
            count+=1
    print('EXACT RATIONAL NORM CHECK PASS',count,'prime-primary valuations',delta_count,'full-factor corrections',flush=True)

def direct_refinement():
    N=3000
    old,exc,loops=direct_three(N)
    new=[refine_row(row,N) for rs in three_rows(N)[1:] for row in rs]
    param=expand([x[:13] for x in new if x],N)
    valid=set()
    for row in old|exc:
        p,f,n,g,M,L,S,t,v=row;sig=F(S,M);C=F(t,g*v);K=int(C*M);Q=p**(f//g)
        ok=True
        for ell,k,k0,V in base_witnesses(p,f,n,g):
            u=vp(M,ell)
            if base_bound(L,k0,ell,u,sig)<V or M-S<tail_need(lambda U:base_cap(L,k0,U,sig),ell,V,u):ok=False
        for ell,V in iso_nonprimitive(Q,t):
            u=vp(K,ell)
            if iso_bound(L,n-1,C,ell,u,sig)<V or M-S<tail_need(lambda U:iso_cap(L,n-1,C,U,sig,(n*F(U)/C).denominator==1),ell,V,u):ok=False
        if ok:valid.add(row)
    assert valid==param,(valid-param,param-valid)
    print('DIRECT REFINED MASS CHECK',loops,'old',len(old|exc),'direct valid',len(valid),'param',len(param),flush=True)

if __name__=='__main__':
    check_faces();norm_tests();direct_refinement()
