#!/usr/bin/env python3
"""Independent Agent48 check: line-arrangement faces, all labelled complexes,
minimal positive antichains, exact F2 homology/collapse. Standard library only.
Default imports pinned author geometry data; no author classifier is called."""
from fractions import Fraction as F
from itertools import combinations, permutations
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import importlib.util, sys
p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('five_neuron_sparse_agent26.py')
spec=importlib.util.spec_from_file_location('seed_data',p)
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
V=tuple(1<<j for j in range(5));ALL=31
S=[frozenset(t for t in range(32) if t&s==t) for s in range(32)]
def word(s):return sum(1<<(int(x)-1) for x in s)
def code(s):return frozenset([0]+[word(x) for x in s.split()])
def close(m):return frozenset().union(*(S[x] for x in m))
def facets(c):return frozenset(x for x in c if not any(x!=y and x&y==x for y in c))
def label(fields,z):return sum(1<<i for i,f in enumerate(fields) if all(a*z[0]+b*z[1]+c>=0 for a,b,c in f))
def normline(l):
    a,b,c=map(F,l);t=a or b
    return a/t,b/t,c/t

def line_faces(fields):
    lines=sorted(set(normline(l) for f in fields for l in f))
    verts=set(); edges=set(); regions=set()
    for a,b,c in lines:
        p=(-c/a,F(0)) if a else (F(0),-c/b)
        v=(-b,a)
        roots=set()
        for d,e,f in lines:
            slope=d*v[0]+e*v[1]
            if slope:roots.add(-(d*p[0]+e*p[1]+f)/slope)
        r=sorted(roots)
        samples=[F(0)] if not r else [r[0]-1,r[-1]+1]+[(x+y)/2 for x,y in zip(r,r[1:])]
        at=lambda t:(p[0]+t*v[0],p[1]+t*v[1])
        verts.update(at(t) for t in r)
        for t in samples:
            z=at(t);edges.add(z);eps=F(1)
            for d,e,f in lines:
                val=d*z[0]+e*z[1]+f;der=d*a+e*b
                if val and der:eps=min(eps,abs(val/der)/2)
            for sign in (-1,1):regions.add((z[0]+sign*eps*a,z[1]+sign*eps*b))
    seen={label(fields,z) for z in verts|edges|regions}
    interior={label(fields,z) for z in regions}
    return seen,interior,(len(verts),len(edges),len(regions))

# Compute all downsets of a Boolean cube recursively, not by symmetry or facets.
@lru_cache(None)
def downsets(n):
    if n==0:return (frozenset(),frozenset({0}))
    b=1<<(n-1);old=downsets(n-1)
    return tuple(a|frozenset(b|x for x in d) for a in old for d in old if d<=a)
@lru_cache(None)
def rank(cols):
    base={}
    for x in cols:
        while x:
            j=x.bit_length()-1
            if j in base:x^=base[j]
            else:base[j]=x;break
    return len(base)
@lru_cache(None)
def contractible(L):
    dims={i:sorted(x for x in L if x.bit_count()==i) for i in range(6)}
    rr=[0]*7
    for i in range(1,6):
        idx={x:j for j,x in enumerate(dims[i-1])}
        rr[i]=rank(tuple(sum(1<<idx[x^v] for v in V if x&v) for x in dims[i]))
    if any(len(dims[i])!=rr[i]+rr[i+1] for i in range(6)):return False
    assert collapse(L),('acyclic noncollapsible link',L)
    return True
@lru_cache(None)
def collapse(L):
    if len(L)==2 and 0 in L:return True
    M=facets(L)
    for x in L-{0}:
        C=[y for y in M if x&y==x]
        if len(C)==1 and (C[0]^x).bit_count()==1 and collapse(L-{x,C[0]}):return True
    return False

def mandatory(D):return frozenset({0}|{s for s in D-{0} if not contractible(frozenset(t for t in D if not t&s and t|s in D))})
def mic(M,B):
    I={31}
    for x in M:I|={x&y for y in I}
    return (I-{31})<=B if 31 not in M else True

def maps():
    return [tuple(sum(p[i] for i,v in enumerate(V) if s&v) for s in range(32)) for p in permutations(V)]
P=maps()
def image(c,p):return frozenset(p[x] for x in c)
def minimal(seq):
    seq=sorted(set(seq),key=len);out=[]
    for c in seq:
        if not any(x<=c for x in out):out.append(c)
    return set(out)

def obstruction(D,B):
    E=set()
    # Iterate ab, two triples with exactly one common neuron c, and disjoint remaining arms.
    triples=[s for s in D if s.bit_count()==3]
    for T,U in combinations(triples,2):
        c=T&U
        if c.bit_count()!=1:continue
        for a in V:
            if not (a&(T^c)) or a in B:continue
            e=T^c^a
            for b in V:
                if not (b&(U^c)) or b in B:continue
                d=U^c^b
                if a|b in D and not any(x in D for x in (a|b|c,a|c|d,a|d|e,b|c|e,b|d|e)):
                    E.add(a|b)
    return E

def c4bad(C):
    if any(word(w) in C for w in ('1','234','345')):return False
    p=lambda w:word(w) in C
    if p('25') and not any(p(w) for w in ('2','5','235','245')):return True
    def left(D):
        q=lambda w:word(w) in D
        return not q('2') and ((q('24') and q('25') and not q('235') and not q('245')) or (q('24') and q('235') and not q('245')) or (q('12') and q('24') and not q('245')) or (q('12') and q('25') and not q('235') and not q('245')))
    ref=tuple(sum((1,16,8,4,2)[i] for i,v in enumerate(V) if s&v) for s in range(32))
    return left(C) or left(image(C,ref))

def main():
    by_core=defaultdict(set)
    for name,fields,words in mod.SEEDS:
        C=code(words);seen,inside,stats=line_faces(fields)
        assert seen==C,(name,seen^C);assert facets(C)<=inside,(name,facets(C)-inside)
        print(name,'vertices edges sides',stats,'PASS')
        for p in P:
            D=image(C,p);by_core[close(D)].add(D)
    C=code('1 2 3 5 12 13 14 15 23 24 25 35 123 124 125 135 145 234 235')
    for p in P:
        D=image(C,p);by_core[close(D)].add(D)
    all_d=downsets(5);assert len(all_d)==7581
    tally=Counter();types=Counter();negtypes=Counter();extra=0
    C4M=code('2345 123 134 145')-{0};C4D=close(C4M);C4B=mandatory(C4D);C4O=sorted(C4D-C4B)
    c4n=sum(c4bad(C4B|frozenset(s for i,s in enumerate(C4O) if m>>i&1)) for m in range(1<<len(C4O)))
    assert c4n==119
    for D in all_d:
        if not set(V)<=D:continue
        M=facets(D);B=mandatory(D);O=D-B;total=1<<len(O);sp=max(x.bit_count() for x in M)<=3
        key='sparse' if sp else 'large';tally[key,'complexes']+=1;tally[key,'good']+=total
        if mic(M,B):tally[key,'MIC']+=1;continue
        tally[key,'nonMIC']+=1
        if not sp:
            assert any(image(M,p)==C4M for p in P)
            assert len(O)==len(C4O)
            tally[key,'bad']+=c4n;continue
        core=close(x for x in M if x.bit_count()==3)
        assert set(V)<=core and mandatory(core)<=B
        extras=M-core
        assert all(x.bit_count()==2 for x in extras)
        assert all(x&y in B for x in extras for y in M if x!=y)
        E=obstruction(D,B);ov=O&set(V)
        good=[S[t]&ov for t in []] # all optional singleton subsets below
        pos=[];bad=0
        for t in range(32):
            X=frozenset(v for v in V if t&v)
            if not X<=ov:continue
            if all(t&e for e in E):pos.append(X)
            else:bad+=1
        actual=minimal(C-B for C in by_core[core]);expected=minimal(pos)
        assert actual==expected,(M,actual,expected)
        tally[key,'bad']+=bad*(1<<(len(O)-len(ov)))
        if E:negtypes[tuple(sorted(len(x) for x in expected)),len(E)]+=1
        types[len(expected),len(E)]+=1
    print('tally',dict(tally));print('negative labelled types',dict(negtypes));print('antichain types',dict(types))
    assert tally['sparse','complexes']==6212 and tally['sparse','good']==678608 and tally['sparse','bad']==27264
    assert tally['large','complexes']==682 and tally['large','bad']==7140
    assert sum(tally[k,'good'] for k in ('sparse','large'))==1112835233
    print('PASS all labelled complexes and minimal antichains')
if __name__=='__main__':main()
