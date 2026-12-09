#!/usr/bin/env python3
"""Literal weighted multi-tag constructors for A4's sparse mixed-core theorem.
Standard-library only; imports the earlier literal SP/prefix checker.
Tests are diagnostics, not the proof of the unbounded statements.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
from random import Random
import argparse
from typed_hole_tags_agent4 import pf, ud


def wt(w): return 1 << w.count('a')
def prof(w): return len(w), w.count('a')
def mass_profile(C):
    z=Counter()
    for w in C: z[len(w)]+=wt(w)
    return z

def triple(n):
    """Three incomparable tags of length n for the all-heavy mass 2**n."""
    if n < 3: raise ValueError('n<3')
    return ['a'*(n-1)+'b','b'+'a'*(n-2)+'b','ab'+'a'*(n-3)+'b']

def check_tags(budgets,tags,root=''):
    assert budgets.keys()==tags.keys()
    flat=[t for ts in tags.values() for t in ts]
    assert pf(flat) and len(flat)==len(set(flat))
    for k,(A,B) in budgets.items():
        ts=tags[k]
        assert ts and all(len(t)==A+B and t.startswith(root) for t in ts)
        assert sum(map(wt,ts))==2**A


def sparse_triples(budgets,root='a'):
    """Any root prefix h; one group per profile; A>=A(h)+4, B>=B(h)."""
    ar,br=root.count('a'),root.count('b')
    tags={}; seen=set()
    for k,(A,B) in budgets.items():
        if (A,B) in seen or A<ar+4 or B<br: return None
        seen.add((A,B))
        p=root+'b'*(B-br)+'a'
        tags[k]=[p+t for t in triple(A-ar-1)]
    check_tags(budgets,tags,root)
    return tags


def pure_triples(budgets,root='a'):
    """Distinct pure-a residual lengths n>=3 after a fixed prefix."""
    ar,br=root.count('a'),root.count('b')
    tags={};seen=set()
    for k,(A,B) in budgets.items():
        if B!=br or A-ar<3 or A in seen: return None
        seen.add(A)
        tags[k]=[root+t for t in triple(A-ar)]
    check_tags(budgets,tags,root)
    return tags


def last_b_headers(j):
    """Enumerate all headers with j b's, last letter b, increasing length.
    Number with length <= n is binom(n,j). Distinct headers are incomparable.
    """
    if j<1: raise ValueError('j<1')
    L=j
    while True:
        for prev in combinations(range(L-1),j-1):
            v=['a']*L
            for i in prev:v[i]='b'
            v[-1]='b'
            yield ''.join(v)
        L+=1


def sparse_fixed_flips(budgets,j,root='a'):
    """Exact deadline criterion with j b-flips, grouped by original B."""
    ar,br=root.count('a'),root.count('b')
    byB=defaultdict(list)
    for k,(A,B) in budgets.items():
        n=A-ar-1
        if n<j or B<br:return None
        byB[B].append((n,k))
    out={}
    for B,rows in byB.items():
        rows.sort(key=lambda t:(t[0],str(t[1])))
        stock=last_b_headers(j)
        p=root+'b'*(B-br)+'a'
        for n,k in rows:
            h=[next(stock) for _ in range(1<<j)]
            if any(len(x)>n for x in h):return None
            out[k]=[p+x+'a'*(n-len(x)) for x in h]
    check_tags(budgets,out,root)
    return out


def bounded_internal_b(budgets,R,root='a',jextra=2):
    """Make all tags have exactly R+jextra b's, including the root's b's.
    For the manuscript use root='a'; general fixed root also works when
    A>=A(root), B>=B(root), and sufficient stock remains.
    """
    ar,br=root.count('a'),root.count('b')
    J=R+jextra
    if J<=br:return None
    stock=last_b_headers(J-br)
    out={}
    for k,(A,B) in sorted(budgets.items(),key=lambda x:(sum(x[1]),str(x[0]))):
        if not (br<=B<=R and A>=ar and A+B>=len(root)+J-br):return None
        n=A+B-len(root)
        hs=[next(stock) for _ in range(1<<(J-B))]
        if any(len(x)>n for x in hs):return None
        out[k]=[root+x+'a'*(n-len(x)) for x in hs]
    check_tags(budgets,out,root)
    return out


def dominant_core_tags(budgets):
    """Uniform eight tags for the a-dominant unbounded-internal-b theorem.
    Partition by original b-count; use header a^(B+1)b and B+2
    additional b's in the tail. Source counts are distinct-core budgets.
    """
    byB=defaultdict(list)
    for k,(A,B) in budgets.items():
        if A<max(2*(B+1)**2+1,17*B+35):return None
        byB[B].append((A,k))
    out={}
    for B,rows in byB.items():
        stock=last_b_headers(B+2)
        p='a'*(B+1)+'b'
        for A,k in sorted(rows,key=lambda t:(t[0],str(t[1]))):
            hs=[next(stock) for _ in range(8)]
            if any(len(x)>A-2 for x in hs):return None
            out[k]=[p+x+'a'*(A-2-len(x)) for x in hs]
    check_tags(budgets,out,'a')
    return out

def trim(w,x='b'):
    i=len(w)-len(w.lstrip(x))
    if i==len(w):return None
    j=len(w)-len(w.rstrip(x))
    return i,w[i:len(w)-j if j else len(w)],j


def aux_one_a(E,marker=None):
    """Small diagnostic implementation of A81's exact greedy theorem.
    E contains one-a literal words. Exponential frontier, used only at
    bounded auxiliary lengths; the mathematical theorem is unbounded.
    """
    C=list(E)+([marker] if marker is not None else [])
    assert ud(C)
    demands=mass_profile(C)
    active=[''];out=[]
    for d in range(1,max(demands,default=0)+1):
        active=[u+x for u in active for x in 'ab']
        remaining=demands[d];left=[]
        for v in sorted(active,key=lambda u:(-wt(u),u)):
            if remaining>=wt(v):
                out.append(v);remaining-=wt(v)
            else:left.append(v)
        assert remaining==0,(E,marker,d,remaining)
        active=left
    assert pf(out) and mass_profile(out)==demands
    if marker is not None:assert marker in out;out.remove(marker)
    assert all('a' in w for w in out) and len(out)<=len(E)
    return out


def slice_replace(C,mode='sparse',borrow=False):
    """Full light-exterior weighted slice assembly using new tag families."""
    marker=None;groups=defaultdict(list)
    for w in C:
        row=trim(w)
        if row is None:
            assert marker is None;marker=w
        else:
            i,u,j=row;groups[u].append((i,j))
    borrowed={u:(min(i for i,j in rows),min(j for i,j in rows)) if borrow else (0,0)
              for u,rows in groups.items()}
    budgets={u:(u.count('a'),u.count('b')+sum(borrowed[u])) for u in groups}
    if mode=='pure': tags=pure_triples(budgets)
    elif mode=='sparse': tags=sparse_triples(budgets)
    elif mode=='four':tags=sparse_fixed_flips(budgets,2)
    else:raise ValueError(mode)
    if tags is None:return None
    out=[]
    for u,rows in groups.items():
        l,r=borrowed[u]
        E=['b'*(i-l)+'a'+'b'*(j-r) for i,j in rows]
        Q=aux_one_a(E,marker)
        for v in Q:
            s=v.index('a')
            out.extend(v[:s]+t+v[s+1:] for t in tags[u])
    if marker is not None:out.append(marker)
    assert len(out)==len(set(out)) and pf(out)
    assert mass_profile(C)==mass_profile(out)
    assert len(out)<=(4 if mode=='four' else 3)*len(C)
    if marker is not None:assert marker in out
    return out


def run_tests(seed,n):
    rng=Random(seed)
    # Universal n>=3 construction, including exact masses and literal PF.
    for root in ('','a','abb','bba'):
        b={k:(root.count('a')+k,root.count('b')) for k in range(3,503)}
        pure_triples(b,root)
    print('triple pure-length reservoirs: 2000 groups PASS')
    # Uniform bounded-multiplicity and arbitrary b-class profiles.
    for q in range(1,13):
        for root in ('a','ba'):
            b={};ar,br=root.count('a'),root.count('b')
            for B in range(br,br+4):
                for n0 in range(4*q+1,4*q+31):
                    for d in range(q): b[(B,n0,d)]=(ar+1+n0,B)
            assert sparse_fixed_flips(b,2,root) is not None
    print('four-tag bounded density: 24 exact families PASS')
    # Arbitrary many pure cores in a UD family with no common borrowed exterior.
    for L in range(4,20):
        C=['bb','a'*L+'b','b'+'a'*L]+['b'+'a'*(L*r)+'b' for r in range(3,25)]
        assert ud(C) and not pf(C) and not pf([w[::-1] for w in C])
        assert slice_replace(C,'pure') is not None
    print('strict unary-borrowing counterfamilies: 16 PASS')
    # Random full literal UD codes; both multiple-row slices and mixed cores.
    stats=Counter()
    for i in range(n):
        mode='pure' if i%3==0 else 'sparse'
        C=[] if i%5==0 else ['b'*rng.randrange(2,8)]
        seen=set();cores=[]
        for _ in range(rng.randrange(3,12)):
            A=rng.randrange(4 if mode=='pure' else 5,22)
            B=0 if mode=='pure' else rng.randrange(0,12)
            if (A,B) in seen:continue
            seen.add((A,B))
            z=['a']*(A-2)+['b']*B;rng.shuffle(z)
            cores.append('a'+''.join(z)+'a')
        for _ in range(rng.randrange(5,20)):
            if not cores:break
            u=rng.choice(cores);l=rng.randrange(5);r=rng.randrange(5)
            w='b'*l+u+'b'*r
            if w not in C and ud(C+[w]): C.append(w)
        assert ud(C)
        P=slice_replace(C,mode)
        assert P is not None
        stats['cases']+=1;stats['source_words']+=len(C);stats['output_words']+=len(P)
        groups=Counter(trim(w)[1] for w in C if trim(w) is not None)
        stats['multirow_groups']+=sum(v>1 for v in groups.values())
        stats['nonprefix_and_nonsuffix']+=not pf(C) and not pf([w[::-1] for w in C])
    print('literal slice tests',seed,dict(stats),'PASS')
    # Bounded-internal-b stock: enumerate every distinct core at long lengths
    # for R<=2, moderate windows, using conservative closed-form thresholds.
    for R in range(3):
        L0=7*(R+2)
        b={}
        for L in range(L0,L0+4):
            for B in range(R+1):
                for t in range(comb(L-2,B)):b[(L,B,t)]=(L-B,B)
        assert bounded_internal_b(b,R) is not None
    print('bounded-internal-b full profile stocks: 3 PASS')
    # The unbounded internal-b theorem: exact ratio bound and sampled literal
    # tag stocks across many large B values; no enormous binomial enumeration.
    ratio_checks=0
    for B in range(101):
        A0=max(2*(B+1)**2+1,17*B+35)
        for A in (A0,A0+1,A0+2,A0+50,2*A0,10*A0):
            assert 8*comb(A+B-1,B+1)<=comb(A-2,B+2)
            ratio_checks+=1
    b={}
    for B in range(16):
        A0=max(2*(B+1)**2+1,17*B+35)
        for A in range(A0,A0+8):
            for k in range(9):b[(A,B,k)]=(A,B)
    assert dominant_core_tags(b) is not None
    print('dominant-core ratios',ratio_checks,'and',len(b),'literal groups PASS')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=4127202612078);p.add_argument('--cases',type=int,default=1500)
    a=p.parse_args();run_tests(a.seed,a.cases)
