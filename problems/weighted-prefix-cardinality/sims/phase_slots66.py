#!/usr/bin/env python3
"""Exact diagnostics for phase-slot charging; analytic proof is separate."""
from collections import Counter
import random


def ud(code):
    """Complete Sardinas-Patterson reachability, not bounded concatenation."""
    code=tuple(code)
    seen={v[len(u):] for u in code for v in code if u!=v and v.startswith(u)}
    todo=list(seen)
    while todo:
        r=todo.pop()
        for w in code:
            if w.startswith(r): s=w[len(r):]
            elif r.startswith(w): s=r[len(w):]
            else: continue
            if not s: return False
            if s not in seen: seen.add(s);todo.append(s)
    return True


def triples(C):
    return [tuple(map(len,w.split('b'))) for w in C if w.count('b')==2]


def rows(m,T):
    """Necessary direct-row and three-b constraints used by the proof.
    No claim that these imply full row functionality or UD.
    """
    keys=set()
    for i,t,j in T:
        key=(i%m,t)
        if key in keys or (i%m==0 and t%m==0):return False
        keys.add(key)
    for i,t,j in T:
        if i%m==0:
            for I,u,J in T:
                if I%m==t%m and I<=t and u>=j and u%m==j%m:return False
    return True


def count_slots(m,S):
    return sum(max(0,S-r+1) for r in range(1,m))


def charge(m,T):
    assert rows(m,T)
    for S in sorted({i+t+j for i,t,j in T}):
        Q=[(i,t,j) for i,t,j in T if i+t+j<=S]
        for r in range(1,m):
            for e in range(m):
                Z=[(i,t,j) for i,t,j in Q if i%m==0 and t%m==r and j%m==e]
                if not Z:continue
                i,t,j=max(Z,key=lambda x:x[1])
                L=(t-r)//m+1
                slots=[u for u in range(S-r+1) if u%m==e][-L:]
                assert len(slots)==L>=len(Z)
                for u in slots:
                    assert u>=j
                    assert not any(I%m==r and g==u for I,g,J in Q)
        assert len(Q)<=count_slots(m,S)


def replacement(C,m):
    """Theorem's explicit sorted-slot matching, including m=2 monomer."""
    rank1=[w for w in C if w.count('b')==1 and w!='b']
    T=sorted((w.count('a') for w in C if w.count('b')==2))
    assert not rank1 or (m==2 and len(rank1)==1)
    P=['b','a'*m]
    if rank1:
        A=rank1[0].count('a')
        assert len(T)<A
        P.append('ab'+'a'*(A-1))
        for k,s in enumerate(T,1):
            assert s>=k
            P.append('ab'+'a'*(k-1)+'b'+'a'*(s-k))
    else:
        slots=((r,n-r) for n in range(1,max(T,default=0)+1)
                         for r in range(1,min(m-1,n)+1))
        for s in T:
            r,t=next(slots)
            assert r+t<=s
            P.append('a'*r+'b'+'a'*t+'b'+'a'*(s-r-t))
    assert len(set(P))==len(C)==len(P)
    assert Counter((w.count('a'),w.count('b')) for w in P)==Counter((w.count('a'),w.count('b')) for w in C)
    assert all(not v.startswith(u) for u in P for v in P if u!=v)
    return P


def candidates(K,monomers):
    ans=[]
    for s in range(1,K+1):
        if monomers: ans.extend('a'*i+'b'+'a'*(s-i) for i in range(s+1))
        ans.extend('a'*i+'b'+'a'*t+'b'+'a'*(s-i-t) for i in range(s+1) for t in range(s-i+1))
    return ans


def check(C,m):
    T=triples(C)
    if not rows(m,T): T=[(j,t,i) for i,t,j in T]
    assert rows(m,T)
    charge(m,T)
    replacement(C,m)


def exhaustive_m2(K=4):
    cand=candidates(K,True);n=nonprefix=0
    def rec(C,start):
        nonlocal n,nonprefix
        n+=1
        nonprefix+=any(v.startswith(u) for u in C for v in C if u!=v)
        check(C,2)
        for j in range(start,len(cand)):
            D=C+[cand[j]]
            if ud(D):rec(D,j+1)
    rec(['b','aa'],0)
    print('exhaustive m=2 A<=',K,'UD codes',n,'nonprefix',nonprefix,'PASS',flush=True)


def random_cases():
    rng=random.Random(660217);n=0;both=0;unoriented=0
    for m in range(2,9):
        V=candidates(10, m==2)
        for q in range(70):
            rng.shuffle(V);C=['b','a'*m]
            if q%3==0:V.sort(key=lambda w:w.count('a')+rng.uniform(0,5))
            for w in V:
                if ud(C+[w]):C.append(w)
            T=triples(C)
            if not rows(m,T) and not rows(m,[(j,t,i) for i,t,j in T]):
                assert m>=4
                unoriented+=1;continue
            check(C,m);n+=1
            both+=any(i%m==0 for i,t,j in T) and any(i%m!=0 for i,t,j in T)
    print('random exact UD with necessary orientation',n,'mixed rows',both,'unoriented outside proof',unoriented,'PASS',flush=True)


def large_families():
    for m in [2,3,7,23,100]:
        # Every nonzero-residue inter-b gap uniquely marks one dimer; all
        # monomers b and pure marker factors give only zero-residue gaps.
        C=['b','a'*m]+['b'+'a'*t+'b' for t in range(1,301) if t%m]
        check(C,m)
    print('five unbounded-style dimer gap families PASS',flush=True)


if __name__=='__main__':
    exhaustive_m2()
    random_cases()
    large_families()
