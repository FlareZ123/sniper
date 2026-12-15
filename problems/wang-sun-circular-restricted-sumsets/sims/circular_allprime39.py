#!/usr/bin/env python3
r"""Exact finite affine-branch proof for the residual saturated (2,4,3,p-2)
circular problem. No numerical solver, external package, or probabilistic step.

The six unknowns are z0,z1,z2,e,f,s after A={0,1}; C={z0,z1,z2},
D=F_p\{e,f}. Missing s iff each b in B belongs to each of six lists
L(x,z)={x,z,s-x-z-e,s-x-z-f,s-2*x-z,s-x-2*z}, x=0,1, z in C.
Since B has four distinct elements, choose four of L(0,z0) as B.
The remaining twenty membership conditions are disjunctions of linear
equalities; B, C and {e,f} must each be pairwise distinct.

In the rational branch tree every row scaling/division is recorded.
The same reductions and contradiction leaves are valid modulo any prime
not dividing one of the recorded nonzero integers. Every discarded
nonzero constant is normalized by its absolute value, also recorded.
Thus a rational UNSAT tree excludes all primes outside a finite set.
Each exceptional prime is checked independently by exact field branching
and exhaustive free-variable assignment with inequality pruning.
"""
from functools import lru_cache, reduce
from itertools import combinations
from math import gcd
from fractions import Fraction
import json

N=6
ZERO=(0,)*(N+1)
def con(x):
    return ZERO[:-1]+(x,)
def var(i):
    return tuple(int(i==j) for j in range(N+1))
def add(*rs):
    return tuple(sum(c) for c in zip(*rs))
def scale(a,r):
    return tuple(a*x for x in r)
def sub(a,b):
    return add(a,scale(-1,b))

@lru_cache(None)
def prime_factors(n):
    n=abs(n)
    out=[]
    k=2
    while k*k<=n:
        if n%k==0:
            out.append(k)
            while n%k==0:
                n//=k
        k=3 if k==2 else k+2
    if n>1:
        out.append(n)
    return tuple(out)

class Engine:
    def __init__(self,p=None):
        self.p=p
        self.exceptions=set()
        self.stats=dict(nodes=0,zero_neq=0,empty_or=0,branches=0,terminal=0)
        self.max_depth=0

    def track(self,a):
        assert a != 0
        self.exceptions.update(prime_factors(a))

    def norm(self,r):
        if self.p is not None:
            r=tuple(a%self.p for a in r)
            a=next((x for x in r if x),0)
            if not a:
                return ZERO
            return tuple(x*pow(a,-1,self.p)%self.p for x in r)
        g=reduce(gcd,r,0)
        if not g:
            return ZERO
        self.track(g)
        r=tuple(a//g for a in r)
        if next(a for a in r if a)<0:
            r=scale(-1,r)
        return r

    def eliminate(self,r,basis):
        r=self.norm(r)
        for i,b in basis:
            if not r[i]:
                continue
            if self.p is None:
                self.track(b[i])
            r=self.norm(sub(scale(b[i],r),scale(r[i],b)))
        return r

    def solve_free(self,basis,neq):
        # neq rows have zero coefficients on the pivot variables. Exhaust all
        # possible free variables modulo p; over Q the finite union of proper
        # hyperplanes cannot cover the whole space.
        piv={i for i,_ in basis}
        free=[i for i in range(N) if i not in piv]
        values=[0]*N
        last=[max((i for i in free if r[i]),default=-1) for r in neq]
        def eval_row(r):
            v=r[-1]+sum(a*x for a,x in zip(r[:-1],values))
            return v if self.p is None else v%self.p
        if any(last[j]==-1 and eval_row(r)==0 for j,r in enumerate(neq)):
            return None
        def dfs(k):
            if k==len(free):
                return True
            i=free[k]
            choices=range(self.p if self.p is not None else len(neq)+1)
            for x in choices:
                values[i]=x
                if any(last[j]==i and eval_row(r)==0 for j,r in enumerate(neq)):
                    continue
                if dfs(k+1):
                    return True
            return False
        if not dfs(0):
            return None
        for i,b in reversed(basis):
            v=-(b[-1]+sum(b[j]*values[j] for j in range(i+1,N)))
            values[i]=(Fraction(v,b[i]) if self.p is None else v*pow(b[i],-1,self.p)%self.p)
        assert all(eval_row(b)==0 for _,b in basis)
        assert all(eval_row(r)!=0 for r in neq)
        return values

    def search(self,ors,neq,basis=()):
        self.stats["nodes"]+=1
        self.max_depth=max(self.max_depth,len(basis))
        # Every recursive branch adds an independent equation; depth <= N.
        nr=tuple(sorted(set(self.eliminate(r,basis) for r in neq)))
        if ZERO in nr:
            self.stats["zero_neq"]+=1
            return None
        best=None
        residual=[]
        for choices in ors:
            rr=set(self.eliminate(r,basis) for r in choices)
            if ZERO in rr:
                continue
            rr=tuple(sorted(r for r in rr if any(r[:-1])))
            if not rr:
                self.stats["empty_or"]+=1
                return None
            residual.append(rr)
            if best is None or len(rr)<len(best):
                best=rr
        if best is None:
            self.stats["terminal"]+=1
            return self.solve_free(basis,nr)
        # Equivalent canonical rows may be merged: normalization factors
        # were tracked, and all substitutions are reversible off those primes.
        remaining=list(residual)
        remaining.remove(best)
        for r in best:
            i=next(i for i,a in enumerate(r[:-1]) if a)
            assert all(i!=j for j,_ in basis)
            self.stats["branches"]+=1
            got=self.search(remaining,nr,tuple(sorted((*basis,(i,r)))))
            if got is not None:
                return got
        return None

def allowed(x,z,e,f,s):
    return (x,z,sub(sub(sub(s,x),z),e),sub(sub(sub(s,x),z),f),
            sub(sub(s,scale(2,x)),z),sub(sub(s,x),scale(2,z)))

def eval_form(r,values,p):
    x=r[-1]+sum(a*v for a,v in zip(r[:-1],values))
    return x if p is None else x%p

def classify(p):
    z0,z1,z2,e,f,s=map(var,range(N))
    cs=(z0,z1,z2)
    a0,a1=con(0),con(1)
    pool=allowed(a0,z0,e,f,s)
    eng=Engine(p)
    for indices in combinations(range(6),4):
        bs=tuple(pool[i] for i in indices)
        neq=[sub(a,b) for group in (bs,cs,(e,f)) for a,b in combinations(group,2)]
        ors=[]
        for x in (a0,a1):
            for z in cs:
                if x==a0 and z==z0:
                    continue
                choices=allowed(x,z,e,f,s)
                for b in bs:
                    ors.append(tuple(sub(b,c) for c in choices))
        vals=eng.search(ors,neq)
        if vals is not None:
            B=[eval_form(b,vals,p) for b in bs]
            C=[eval_form(z,vals,p) for z in cs]
            E=[eval_form(z,vals,p) for z in (e,f)]
            S=eval_form(s,vals,p)
            assert len(set(B))==4 and len(set(C))==3 and len(set(E))==2
            # Verify against the original literal forbidden-residue condition.
            for x in (0,1):
                for b in B:
                    for z in C:
                        d=S-x-b-z
                        if p is not None:
                            d%=p
                        assert b==x or b==z or d==x or d==z or d in E
            if p is not None:
                D=set(range(p))-set(E)
                img={(x+b+z+d)%p for x in (0,1) for b in B for z in C for d in D
                     if x!=b and b!=z and z!=d and d!=x}
                assert S not in img
            model=dict(B=list(map(str,B)),C=list(map(str,C)),E=list(map(str,E)),s=str(S))
            return eng,model
    return eng,None

def main():
    eng,model=classify(None)
    print("RATIONAL",json.dumps(dict(model=model,stats=eng.stats,
          max_depth=eng.max_depth,exception_primes=sorted(eng.exceptions))),flush=True)
    if model is not None:
        print("Rational feasible branch; no all-prime exclusion asserted")
        return
    exceptional=sorted(p for p in eng.exceptions if p>=5)
    result={}
    for p in exceptional:
        pe,pm=classify(p)
        result[p]=pm
        print("PRIME",p,json.dumps(dict(model=pm,stats=pe.stats,max_depth=pe.max_depth)),flush=True)
    assert 7 in result and result[7] is not None, "Known p=7 example must be recovered"
    print("POSSIBLE_PRIMES_GE_5",sorted(p for p,m in result.items() if m is not None),flush=True)
    assert result[5] is None
    assert [p for p,m in result.items() if m is not None]==[7]

    # For p=7 enumerate the *entire* literal saturated size class, including
    # all larger sizes, with A normalized to {0,1}. Keep B<=D by reflection.
    p=7
    U=range(p)
    found=[]
    for b in range(2,p+1):
        for d in range(b,p+1):
            if b+d<p+2:
                continue
            for B in combinations(U,b):
                for C in combinations(U,3):
                    for D in combinations(U,d):
                        T={(x+y+z+w)%p for x in (0,1) for y in B for z in C for w in D
                           if x!=y and y!=z and z!=w and w!=x}
                        if len(T)<p:
                            found.append((B,C,D,tuple(sorted(set(U)-T))))
    print("ALL_NORMALIZED_P7_SATURATED_FAILURES",json.dumps(found),flush=True)
    assert len(found)==2
    assert all(len(B)==4 and len(C)==3 and len(D)==5 and len(M)==1 for B,C,D,M in found)


if __name__=="__main__":
    main()
