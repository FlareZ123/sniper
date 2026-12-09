#!/usr/bin/env python3
"""Literal permutation oracle vs three-track criterion; Python 3 and C++17.

Usage: python3 critic-prefix-check.py [max_core=10]
Compile sibling critic-prefix-literal.cpp in a temporary directory. No repo dependencies.
"""
from bisect import bisect_left
from collections import Counter
from itertools import product
from pathlib import Path
import subprocess
import sys
import tempfile


def decode(v, length):
    return tuple((v >> (4*j)) & 15 for j in reversed(range(length)))


def literal_status(codes):
    """Use actual coordinate-comparison bitsets, not the region rules."""
    codes = sorted(codes)
    N = len(codes)
    low = tuple(map(min, zip(*codes)))
    high = tuple(map(max, zip(*codes)))
    if low not in codes or high not in codes:
        return 'unbounded'
    up = [0]*N
    down = [0]*N
    for i, a in enumerate(codes):
        for j in range(i,N):
            if all(x<=y for x,y in zip(a,codes[j])):
                up[i] |= 1<<j
                down[j] |= 1<<i
    for i in range(N):
        for j in range(i,N):
            u=up[i]&up[j]
            least=(u&-u).bit_length()-1
            if up[least]!=u:
                return 'bounded_nonlattice'
    # Finite lattice: distributive iff every join-irreducible is join-prime.
    # A nonbottom element is join-irreducible iff its strict lower set has a greatest.
    mask=(1<<N)-1
    for i in range(1,N):
        lower=down[i]^(1<<i)
        last=lower.bit_length()-1
        if last<0 or down[last]!=lower:
            continue
        not_above=mask^up[i]
        last=not_above.bit_length()-1
        if last<0 or down[last]!=not_above:
            return 'nondistributive_lattice'
    return 'distributive'


def transitions(word, i, lengths):
    k=len(word)
    marks=[-1]+[j for j,p in enumerate(word) if p>i]+[k]
    h=[b-a-1 for a,b in zip(marks,marks[1:])]
    assert len(h)==len(lengths) and sum(lengths)==i
    result={}
    if i in word:
        j=word.index(i)
        r=bisect_left(marks,j)-1
        left_min=2*(j-marks[r]-1)+1
        right_min=2*(marks[r+1]-j-1)+1
        before=sum(lengths[:r])
        for L in range(left_min,lengths[r]-right_min):
            result[before+L]=lengths[:r]+(L,lengths[r]-1-L)+lengths[r+1:]
    else:
        before=0
        for r,(L,count) in enumerate(zip(lengths,h)):
            base=2*count+1 if count else 0
            if L>base:
                nxt=lengths[:r]+(L-1,)+lengths[r+1:]
                result[before]=result[before+L-1]=nxt
            before+=L
    assert result
    return result


def region_and_triples(n,word):
    # All local histories, to compare the region model directly with literal permutations.
    prefixes={(): (n,)}
    layers=[]
    lows=[]; highs=[]
    for i in range(n,min(word)-1,-1):
        moves={s:transitions(word,i,s) for s in set(prefixes.values())}
        layers.append((i,moves))
        lows.append(min(min(a) for a in moves.values()))
        highs.append(max(max(a) for a in moves.values()))
        prefixes={c+(d,):t for c,s in prefixes.items() for d,t in moves[s].items()}
    codes=set(prefixes)
    if tuple(lows) not in codes or tuple(highs) not in codes:
        return codes,'unbounded',0,None
    reachable={((n,),(n,),(n,))}
    visits=0
    for i,moves in layers:
        nxt=set()
        for a,b,c in reachable:
            A,B,C=moves[a],moves[b],moves[c]
            visits+=1
            if i not in word:
                assert min(A)==min(B)==min(C) and max(A)==max(B)==max(C)
                for z in A:
                    ceiling=min(x for x in B if x>=z)
                    if any(z<=w<ceiling for w in C):
                        return codes,'bounded_nonlattice',visits,i
            else:
                assert min(A)<=min(B)<=min(C) and max(A)<=max(B)<=max(C)
                assert len(B)==max(B)-min(B)+1
            for x,y,z in product(A,B,C):
                if x<=y<=z:
                    nxt.add((A[x],B[y],C[z]))
        reachable=nxt
    return codes,'lattice',visits,None


def skeleton_codes(n,word):
    """Independent fixed-slot oracle for selected larger cores, E in {0,1}.

    Assign descending labels to an alternating skeleton (one double gap for E=1)
    subject only to adjacent strict inequalities. No region/slack transitions.
    """
    k=len(word); E=n-2*k-1
    assert E in (0,1)
    out=set()
    for double in (range(k+1) if E else (-1,)):
        for orient in (range(2) if E else (0,)):
            gaps=[]; peakpos={}; pos=0
            for g in range(k+1):
                gaps.append(tuple(range(pos,pos+1+(g==double))))
                pos+=len(gaps[-1])
                if g<k:
                    peakpos[word[g]]=pos;pos+=1
            pred=[set() for _ in range(n)]
            for j,p in enumerate(word):
                v=peakpos[p]
                pred[gaps[j][-1]].add(v)
                pred[gaps[j+1][0]].add(v)
            if E:
                a,b=gaps[double]
                large,small=(a,b) if orient==0 else (b,a)
                pred[small].add(large)
            blank=set(range(n))-set(peakpos.values())
            def rec(i,used,code):
                if i<min(word):
                    # Remaining comparison graph is acyclic; all smaller labels
                    # can be assigned topologically to the unfilled valley slots.
                    out.add(code);return
                allowed=(peakpos[i],) if i in peakpos else blank-used
                for v in allowed:
                    if pred[v]<=used:
                        digit=v-sum(u<v for u in used)
                        rec(i-1,used|{v},code+(digit,))
            rec(n,set(),())
    return out


def main():
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 10
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'literal'
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('critic-prefix-literal.cpp')),'-o',str(exe)],check=True)
        result=subprocess.run([str(exe),str(limit)],check=True,stdout=subprocess.PIPE,text=True)
    totals=Counter(); visits=0; prefix_count=0; witness=None
    for line in result.stdout.splitlines():
        n,w,*raw=map(int,line.split())
        k=(n-1)//2
        word=decode(w,k)
        codes={decode(c,n-min(word)+1) for c in raw}
        prefix_count+=len(codes)
        expected=literal_status(codes)
        actual_codes,status,checks,threshold=region_and_triples(n,word)
        visits+=checks
        assert actual_codes==codes,(n,word,'code discrepancy')
        target=expected if expected in ('unbounded','bounded_nonlattice') else 'lattice'
        assert status==target,(n,word,expected,status,threshold)
        if n==2*k+2:
            assert (expected=='distributive')==(set(word)==set(range(n-k+1,n+1))),(n,word,expected)
            if expected=='nondistributive_lattice' and witness is None:
                witness=(n,word,sorted(codes))
        totals[n,expected]+=1
    for n in range(3,limit+1):
        print(n,dict((status,totals[n,status]) for status in ('unbounded','bounded_nonlattice','nondistributive_lattice','distributive')))
    print('PASS:',sum(totals.values()),'fibres;',prefix_count,'distinct literal prefix codes;',visits,'reachable triple visits')
    print('First nonconsecutive E=1 lattice:',witness[:2] if witness else None)
    targets=[(15,(15,14,7,13,12,8,10),'nondistributive_lattice'),
             (17,(12,13,8,14,15,9,16,17),'bounded_nonlattice'),
             (22,(15,16,17,11,18,19,12,20,21,22),'bounded_nonlattice')]
    for n,word,expected in targets:
        literal=skeleton_codes(n,word)
        status=literal_status(literal)
        codes,recognized,checks,threshold=region_and_triples(n,word)
        assert literal==codes and expected==status,(n,word,expected,status)
        assert recognized==('lattice' if status in ('distributive','nondistributive_lattice') else status)
        print('target',n,word,status,'codes',len(codes),'triple visits',checks,'failure threshold',threshold)


if __name__=='__main__':
    main()
