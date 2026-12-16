#!/usr/bin/env python3
"""Exact finite diagnostics for Agent12's rooted-gadget/polymer/path proof.
No external dependencies. These checks are not a proof of the asymptotic theorem.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, exp, log, sqrt


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b))))


def scale(a,c):
    return tuple(c*x for x in a)


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return tuple(c)


def prod(ps):
    a=(1,)
    for p in ps:
        a=mul(a,p)
    return a


def moment(p):
    return sum(i*c for i,c in enumerate(p))


def tree(root, edges):
    counts=[[0]*10 for _ in range(2)]
    for mask in range(1<<9):
        if any((mask>>u&1) and (mask>>v&1) for u,v in edges):
            continue
        counts[mask>>root&1][mask.bit_count()]+=1
    return tuple(map(tuple,counts))


A=tree(5,[(0,5),(0,1),(1,2),(2,3),(2,4),(5,6),(6,7),(6,8)])
B=tree(0,[(0,6),(0,1),(1,2),(1,4),(1,5),(2,3),(6,7),(7,8)])
require(tuple((sum(t[0]),moment(t[0]),sum(t[1]),moment(t[1])) for t in (A,B))==
        ((70,185,36,124),(70,185,36,120)), 'rooted counts and moments')


def subsets(m):
    return [frozenset(i for i in range(m) if b>>i&1) for b in range(1<<m)]


def components(S,H):
    S=set(S); out=[]
    while S:
        Q=[S.pop()]; C=set(Q)
        while Q:
            for v in H[Q.pop()]&S:
                C.add(v); Q.append(v); S.remove(v)
        out.append(frozenset(C))
    return out


def value(p,z):
    v=F(0)
    for x in reversed(p):
        v=v*z+x
    return v


def sites(m,k):
    # Endpoint weight ratio 2/3 is rational; use (3,2) for absent/present.
    # Multiplication by a common 3 for each of the two marks changes neither law.
    ans=[]
    for t in (A,B):
        b,a=t; p=add(b,a)
        arr=[]
        for i in range(m):
            Bi=prod([scale(b,3) if i==0 and j==0 else b for j in range(k)])
            Pi=prod([add(scale(b,3),scale(a,2)) if i==0 and j==0 else p
                     for j in range(k)])
            Ai=add(Pi,scale(Bi,-1))
            arr.append((Bi,Ai,Pi))
        ans.append(arr)
    return ans


def phase_checks(m,k,J,cap):
    ss=subsets(m); S=sites(m,k)
    neigh=[frozenset(j for j in range(m) if (i,j) in J) for i in range(m)]
    require(all((j,i) in J for i,j in J),'symmetric J')
    H=[frozenset(j for j in range(m) if j!=i and neigh[i]&neigh[j])
       for i in range(m)]
    polymers=[s for s in ss if 0<len(s)<=cap and len(components(s,H))==1]
    families=[]
    def enum(start,used,acc):
        families.append(tuple(acc))
        for q in range(start,len(polymers)):
            g=polymers[q]
            if used&g or any(H[v]&used for v in g):
                continue
            enum(q+1,used|g,acc+[g])
    enum(0,frozenset(),[])
    phase_totals=[]; checks=0
    for M in (0,1):
        maj,minr=S[M],S[1-M]
        direct=(0,)
        for T,U in product(ss,repeat=2):
            if any(neigh[i]&T for i in U):
                continue
            if any(len(g)>cap for g in components(U,H)):
                continue
            direct=add(direct,prod([maj[i][int(i in T)] for i in range(m)]+
                                  [minr[i][int(i in U)] for i in range(m)]))
        aggregate=(0,)
        for fam in families:
            U=frozenset().union(*fam)
            N=frozenset().union(*(neigh[i] for i in U))
            aggregate=add(aggregate,prod([maj[i][0 if i in N else 2] for i in range(m)]+
                                          [minr[i][int(i in U)] for i in range(m)]))
        require(direct==aggregate,('full phase polynomial',m,k,cap,M))
        phase_totals.append(sum(direct)); checks+=1
        for z in (F(1,2),F(1),F(2)):
            w={g:prod_scalar([value(minr[i][1],z)/value(minr[i][0],z) for i in g]+
                             [value(maj[j][0],z)/value(maj[j][2],z)
                              for j in frozenset().union(*(neigh[i] for i in g))])
               for g in polymers}
            Xi={V:sum(prod_scalar([w[g] for g in f]) for f in families
                      if all(g<=V for g in f)) for V in ss}
            for V in ss:
                for v in V:
                    rhs=Xi[V-{v}]
                    for g in polymers:
                        if v in g and g<=V:
                            N=g|frozenset().union(*(H[i] for i in g))
                            rhs+=w[g]*Xi[V-N]
                    require(rhs==Xi[V],('deletion identity',m,k,cap,M,z,V,v))
                    checks+=1
            pref=prod_scalar([value(p[2],z) for p in maj]+[value(p[0],z) for p in minr])
            require(pref*Xi[frozenset(range(m))]==value(direct,z),'ratio polymer identity')
            checks+=1
    require(phase_totals[0]==phase_totals[1],'exact phase symmetry')
    return checks+1


def prod_scalar(xs):
    ans=F(1)
    for x in xs:
        ans*=x
    return ans


checks=0; cases=0
for m in (2,3,4):
    rels=[{(i,i) for i in range(m)},
          {(i,j) for i in range(m) for j in range(m) if (i-j)%m in (0,1,m-1)},
          {(i,j) for i in range(m) for j in range(m)}]
    for J in rels:
        for k in (1,2):
            for cap in range(1,m+1):
                checks+=phase_checks(m,k,J,cap); cases+=1


def path(l):
    return tuple(comb(l-j+1,j) for j in range((l+1)//2+1))


paths=0
for L in range(2,15):
    for a,b in product((0,1),repeat=2):
        counts=[0]*(L+1)
        for mask in range(1<<L):
            if mask&(mask<<1) or (a and mask&1) or (b and mask>>(L-1)&1):
                continue
            counts[mask.bit_count()]+=1
        q=path(L-a-b)
        require(tuple(counts[:len(q)])==q and not any(counts[len(q):]),'path polynomial')
        paths+=1

binomial_checks=0
for p in range(8,81,4):
    for j in range(p//4,p//2):
        for k in range(p+1):
            require(comb(p,k)<=3**abs(k-j)*comb(p,j),'binomial weight ratio')
            require(2*abs(2*(k-j)-1)>=abs(k-j)+1,'distance inequality')
            binomial_checks+=1

# Explicit degree/analytic constants. Exact rational checks where possible;
# elementary transcendental margins are generous and can be verified separately.
eps=F(1,4); D=51; d=D*D; k=25; delta=F(1,100*(d+1)); eta=F(16,10**9)
R=F(106,70)**k; phi=(1+sqrt(5))/2
require(R>32000 and 16/R**2<eta<=min(delta/8,F(1,8*d*d)),'polymer constants')
require(2*eta/(1-2*d*d*eta)<=delta,'deletion bound')
require(400*delta<F(1,500),'mean correction')
require(25*51+5==1280,'degree')
require(exp(4)*3**21/4**20<.52 and 24/16>log(4),'expansion constants')
require(exp(.09)-1<.095 and phi*1.095/.905<2,'complex ratios')
require(-log(1-.095)<.1,'normalized log')
H=-float(eps)*log(float(eps))-(1-float(eps))*log(1-float(eps))
require(2*H+2*float(eps)*log(2*float(R))-log(float(R))+log(phi)<-3,'both-low')
require(log(2)+float(eps)*log(float(eta))<-3,'minority tail')
print('PASS: 2 rooted trees; %d phase cases, %d exact phase/deletion/symmetry checks; %d path polynomials; %d binomial checks; explicit degree 1280' % (cases,checks,paths,binomial_checks))
