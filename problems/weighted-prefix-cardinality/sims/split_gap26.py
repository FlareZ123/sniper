#!/usr/bin/env python3
"""Exact diagnostics for two-sided suffix-code gap expansion (Agent 26)."""
from collections import Counter, defaultdict
from itertools import product
import random
from extended_spine26 import ud, prefix_free
from gap_swap26 import words, sp_tuple, stock


def split(g,V):
    p='';q=g
    while True:
        hit=[v for v in V if q.endswith(v)]
        assert len(hit)<=1
        if not hit:return q,p
        v=hit[0];q=q[:-len(v)];p=v+p


def stable(r,V):
    return not any(r.endswith(v[:i]) for v in V for i in range(1,len(v)+1))


def parse(w,S,V):
    idx=[i for i,c in enumerate(w) if c not in S]
    assert idx
    L=w[:idx[0]];R=w[idx[-1]+1:]
    assert split(L,V)[0]=='' and split(R,V)[1]==''
    out=[]
    for i,k in enumerate(idx):
        if i+1<len(idx):q,p=split(w[k+1:idx[i+1]],V)
        else:q,p=R,''
        out.append((L,w[k],q));L=p
    assert ''.join(l+t+r for l,t,r in out)==w
    return tuple(out)


def expand(C,S,V,N):
    free=list(words(S,N))
    L=[w for w in free if split(w,V)[0]=='']
    Q=[w for w in free if split(w,V)[1]=='']
    out=set()
    for w in C-S:
        for p,q in product(L,Q):
            if len(p)+len(q)>N:continue
            g=parse(p+w+q,S,V)
            assert g not in out
            out.add(g)
    return out


def series_identity(C,S,V,N):
    A=''.join(sorted(set(''.join(C))))
    typ=lambda w:tuple(w.count(a) for a in A)
    z=(0,)*len(A)
    free=list(words(S,N))
    L=[w for w in free if split(w,V)[0]=='']
    Q=[w for w in free if split(w,V)[1]=='']
    cnt=Counter(typ(q+p) for q,p in product(Q,L) if len(q)+len(p)<=N)
    assert cnt==Counter(typ(w) for w in free)
    T=set(A)-S
    atoms=Counter(typ(l+t+q) for l,t,q in product(L,T,Q) if len(l)+1+len(q)<=N)
    demand=Counter(typ(''.join(l+t+q for l,t,q in g)) for g in expand(C,S,V,N)
                   if sum(len(l)+1+len(q) for l,t,q in g)<=N)
    def quotient(alpha,beta):
        levels=[defaultdict(int) for _ in range(N+1)];levels[0][z]=1
        for k in range(N+1):
            for b,n in beta.items():
                if sum(b)==k: levels[k][b]-=n
            for u,n in list(levels[k].items()):
                for v,m in alpha.items():
                    h=k+sum(v)
                    if h<=N:levels[h][tuple(i+j for i,j in zip(u,v))]+=n*m
        return {k:v for row in levels for k,v in row.items() if v}
    orig=quotient(Counter(typ(a) for a in A),Counter(typ(w) for w in C if len(w)<=N))
    projected=quotient(atoms,demand)
    assert orig==projected


def suffix_basis(U):
    V=set(U)-{''}
    while True:
        hit=next(((w,v) for w in sorted(V) for v in sorted(V)
                  if w!=v and w.endswith(v)),None)
        if hit is None:return V
        w,v=hit;V.remove(w);V.add(w[:-len(v)])


def basis_tests(rng):
    def antichains(p,n):
        if n==0:return [set(),{p}]
        a=antichains(p+'a',n-1);b=antichains(p+'b',n-1)
        return [{p}]+[x|y for x,y in product(a,b)]
    choices=[{w[::-1] for w in V} for V in antichains('',3) if '' not in V]
    allw=list(words({'a','b'},3)); cnt=0;good=0
    for _ in range(1000):
        U=set(rng.choices(allw,k=rng.randrange(1,6)))
        R=set(rng.choices(allw,k=rng.randrange(1,6)))
        V=suffix_basis(U)
        assert all(split(u,V)[0]=='' for u in U)
        feasible=all(stable(r,V) for r in R)
        brute=any(all(split(u,W)[0]=='' for u in U) and
                  all(stable(r,W) for r in R) for W in choices)
        assert feasible==brute
        good+=feasible;cnt+=1
    return cnt,good,len(choices)


def main():
    rng=random.Random(262956);stats=Counter();example=None
    S={'a','b'};T='hk'
    for trial in range(1600):
        V=rng.choice([['a'],['ab'],['ab','ba'],['aab','abb']])
        tails=[r for r in words(S,5) if stable(r,V)]
        assert tails
        C=set(S)
        for _ in range(rng.randrange(10,26)):
            r=rng.randrange(1,5)
            L=''.join(rng.choices(V,k=rng.randrange(4)))
            R=rng.choice(tails)
            w=L+''.join(rng.choice(T)+''.join(rng.choices(sorted(S),k=rng.randrange(4)))
                        for _ in range(r-1))+rng.choice(T)+R
            if w not in C and ud(C|{w}):C.add(w)
        assert ud(C)
        stats['cases']+=1
        if not prefix_free(C):stats['nonprefix']+=1
        two=any(w[0] in S for w in C-S) and any(w[-1] in S for w in C-S)
        stats['neither_orientation']+=two
        overlap=False
        for w in C-S:
            k=next(i for i,c in enumerate(w) if c not in S)
            j=max(i for i,c in enumerate(w) if c not in S)
            if set(w[:k])&set(w[j+1:]):overlap=True
        stats['overlapping_exterior_alphabets']+=overlap
        if overlap and two and not prefix_free(C) and example is None:example=(V,sorted(C))
        if trial<100:
            E=expand(C,S,V,3);assert sp_tuple(E);stats['expanded_SP']+=1
        if trial<50:
            series_identity(C,S,V,7);stats['identity_replays']+=1
        if trial<400:
            stock(C,'abhk',10);stats['stock_replays']+=1
    print(dict(stats));print('witness',example)
    print('basis exact comparisons',basis_tests(rng))

if __name__=='__main__':main()
