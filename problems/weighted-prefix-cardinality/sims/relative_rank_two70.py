#!/usr/bin/env python3
"""Exact rank-two diagonal gap and squarefree-compensation diagnostics."""
from collections import defaultdict, Counter
from itertools import product, combinations_with_replacement
from math import factorial, prod
from random import Random
from relative_aligned70 import ud, prefix_free

def split(C,S):
    M=defaultdict(list);D=defaultdict(lambda:defaultdict(list))
    for w in C:
        I=[i for i,c in enumerate(w) if c not in S]
        if not I:
            assert w in S;continue
        assert len(I)<=2
        l,r=w[:I[0]],w[I[-1]+1:]
        if len(I)==1:M[w[I[0]]].append((l,r))
        else:D[(w[I[0]],w[I[1]])][w[I[0]+1:I[1]]].append((l,r))
    return M,D

def contains(g,l,r):return len(g)>=len(l)+len(r) and g.startswith(r) and g.endswith(l)
def diagonal(g,ctx):return [c for c in ctx if contains(g,*c)]
def comp(a,b,suffix):return (a.endswith(b) or b.endswith(a)) if suffix else (a.startswith(b) or b.startswith(a))
def local(C,S):
    M,D=split(C,S)
    for (t,u),by in D.items():
        for g,ctx in by.items():
            at,au=diagonal(g,M[t]),diagonal(g,M[u]);assert len(at)<=1 and len(au)<=1
            for a,b in ctx:
                if t==u:
                    if any(not (comp(a,l,True) and comp(b,r,False)) for l,r in at):return False
                else:
                    if any(not(l.endswith(a) and r.startswith(b)) for l,r in at+au):return False
                    if at and au and not contains(g,au[0][0],at[0][1]):return False
    return True

def exteriorfree(D,t,u):return all(not a and not b for by in (D[(t,u)],D[(u,t)]) for ctx in by.values() for a,b in ctx)
def mcoef(alpha,pad,S,power):
    b=[a-pad.count(s) for a,s in zip(alpha,S)]
    if min(b,default=0)<0:return 0
    k=sum(b)
    return factorial(k+power-1)//prod(map(factorial,b))

def check(C,S,T,stats,N=5):
    assert ud(C);M,D=split(C,S);islocal=local(C,S);stats['UD']+=1;stats['local']+=islocal
    for n in range(N+1):
        for alpha in product(range(n+1),repeat=len(S)):
            if sum(alpha)!=n:continue
            G2=mcoef(alpha,'',S,2)
            for t in T:
                a=mcoef(alpha,'',S,1)-sum(mcoef(alpha,l+r,S,1) for l,r in M[t])
                assert a>=0
            for t,u in combinations_with_replacement(T,2):
                pairs=[(t,u)] if t==u else [(t,u),(u,t)]
                mono=[(l,r) for v in ([t] if t==u else [t,u]) for l,r in M[v]]
                actual=len(pairs)*G2-sum(mcoef(alpha,l+r,S,2) for l,r in mono)
                base=actual;correction=0
                for pair in pairs:
                    for g,ctx in D[pair].items():
                        demand=sum(mcoef(alpha,g+l+r,S,1) for l,r in ctx)
                        # G*F_dim ≤ G*sum_g x^g: for stock at rare degree two
                        # the dimer demand uses G, not G², so strip to G*F_gap.
                        upper=mcoef(alpha,g,S,1)
                        # Context disjointness says G F_ctx ≤ G (not G²).
                        assert demand<=upper
                        actual-=demand;base-=upper;correction+=upper-demand
                assert actual==base+correction and correction>=0
                stats['coefficients']+=1
                if islocal:assert base>=0 and actual>=0
                # Independent squarefree case: ignore monomers ineligible at alpha.
                if t!=u and max(alpha,default=0)<=1 and exteriorfree(D,t,u):
                    elig=lambda v:[(l,r) for l,r in M[v] if mcoef(alpha,l+r,S,2)>0]
                    if len(elig(t))<=1 and len(elig(u))<=1:
                        assert actual>=0;stats['squarefree_coefficients']+=1
                        if not islocal:stats['squarefree_beyond_local']+=1
                if actual<0:stats['unrestricted_negative']+=1
                if base<0 and actual>=0:stats['compensated_negative']+=1
    # Direct pointwise disjointness and bounds through tested gap length.
    for n in range(N+1):
        for g in map(''.join,product(S,repeat=n)):
            for t in T:assert len(diagonal(g,M[t]))<=1
            for (t,u),by in list(D.items()):
                for ctx in by.values():assert len(diagonal(g,ctx))<=1
            if islocal:
                for t,u in combinations_with_replacement(T,2):
                    m=int(bool(diagonal(g,M[t])))+int(g in D[(t,u)])
                    if t!=u:m+=int(bool(diagonal(g,M[u])))+int(g in D[(u,t)])
                    assert m<=(1 if t==u else 2)

def main():
    r=Random(7020261214);stats=Counter()
    examples=[('ab','tu',['a','b','ata','btb','aua','bub','atua','auta']),('abc','t',['a','b','c','bata','cata','atta']),('ab','t',['a','b','ata','btb','tt']),('ab','tu',['a','b','ta','au','tu','tau'])]
    for S,T,C in examples:check(C,S,T,stats,6)
    assert not local(examples[-1][2],examples[-1][0])
    # Seeded small family: two free symbols, two rare labels, exterior-free
    # dimers, at most one monomer per rare label, all padding squarefree.
    S='ab';T='tu';M={t:['']+[l+t+r for l in ['','a','b','ab','ba'] for r in ['','a','b','ab','ba'] if len(set(l+r))==len(l+r)] for t in T}
    G=['','a','b','ab','ba'];Ds=[t+g+u for t in T for u in T for g in G]
    for _ in range(1600):
        C=list(S)+[w for w in [r.choice(M['t']),r.choice(M['u'])] if w]
        for w in r.sample(Ds,r.randrange(1,len(Ds)+1)):
            if ud([*C,w]):C.append(w)
        check(C,S,T,stats,3)
    for _ in range(1600):
        S='abc'[:r.choice([2,3])];T='tuv'[:r.choice([1,2,3])];C=list(S)
        for _ in range(r.randrange(4,16)):
            k=r.randrange(1,3);v=[r.choice(T) for _ in range(k)]
            p=[''.join(r.choices(S,k=r.randrange(4))) for _ in range(k+1)]
            w=p[0]+''.join(t+s for t,s in zip(v,p[1:]))
            if w not in C and ud([*C,w]):C.append(w)
        check(C,S,T,stats,3)
    print(dict(stats));print('PASS: all local and squarefree coefficient checks')
if __name__=='__main__':main()
