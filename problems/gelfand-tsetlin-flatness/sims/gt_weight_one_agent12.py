#!/usr/bin/env python3
"""Exact tableau/residue-path diagnostic; no group-algebra rank claim.

Checks the abacus transport rule against ordinary Young branching, and
counts supported paths through weight <= 1 independently of the proof.
Usage: python3 gt_weight_one_agent12.py [p:max_n ...]
"""
from collections import defaultdict
from functools import lru_cache
from math import factorial
import sys

@lru_cache(None)
def add(shape):
    out = []
    for r in range(len(shape)+1):
        c = shape[r] if r < len(shape) else 0
        if r and shape[r-1] <= c:
            continue
        s = list(shape)
        if r == len(s):
            s.append(1)
        else:
            s[r] += 1
        out.append((c-r, tuple(s)))
    return out


def run(p, max_n):
    M = p * (max_n//p + 4)

    @lru_cache(None)
    def abacus(shape):
        B = {M-1-r+(shape[r] if r<len(shape) else 0) for r in range(M)}
        runners = [sorted((b-r)//p for b in B if b%p==r) for r in range(p)]
        tops = tuple(len(R)-1 for R in runners)
        weights = [sum(R)-len(R)*(len(R)-1)//2 for R in runners]
        w = sum(weights)
        token = weights.index(1) if w==1 else None
        if w==1:
            for r, R in enumerate(runners):
                exp = list(range(tops[r]+1))
                if r==token:
                    exp[-1] += 1
                assert R==exp
        return tops, w, token

    @lru_cache(None)
    def hook_valuation(shape):
        hcount = val = 0
        for i,row in enumerate(shape):
            for j in range(row):
                h = row-j + sum(1 for R in shape[i+1:] if R>j)
                if h%p==0:
                    hcount += 1
                while h%p==0:
                    val += 1
                    h //= p
        return hcount,val

    @lru_cache(None)
    def check_shape(shape):
        tops,w,tok = abacus(shape)
        hc,hv = hook_valuation(shape)
        assert hc==w
        if w<=1:
            assert hv==w
        by_res = defaultdict(list)
        for c,sh in add(shape):
            by_res[c%p].append((c,sh))
        for i in range(p):
            a,b=(i-1)%p,i
            s,t=tops[a],tops[b]-(i==0)
            d=s-t
            actual = by_res[i]
            for c,sh in actual:
                tops2,w2,tok2=abacus(sh)
                assert w2==w+d-1
                assert all(tops2[r]==tops[r]-(r==a)+(r==b) for r in range(p))
            if w==0 and d==1:
                assert len(actual)==1 and abacus(actual[0][1])[1]==0
            elif w==0 and d==2:
                assert len(actual)==2 and abs(actual[0][0]-actual[1][0])==p
                assert {abacus(sh)[2] for _,sh in actual}=={a,b}
            elif w==1 and d==1:
                assert len(actual)==1
                expected=b if tok==a else a if tok==b else tok
                assert abacus(actual[0][1])[2]==expected
            elif w==1 and d==0:
                assert len(actual)==int(tok in (a,b))
                if actual:
                    assert abacus(actual[0][1])[1]==0
        return by_res

    layer = {(): {():1}}
    total_words=total_paths=0
    for n in range(max_n+1):
        next_layer=defaultdict(lambda: defaultdict(int))
        paths=0
        for seq,states in layer.items():
            ts={abacus(sh)[0] for sh in states}
            ws={abacus(sh)[1] for sh in states}
            assert len(ts)==len(ws)==1
            w=next(iter(ws))
            assert w in (0,1)
            assert len(states)==(1 if w==0 else 2)
            assert len(set(states.values()))==1
            h=next(iter(states.values()))
            assert h>0 and h&(h-1)==0
            paths+=sum(states.values())
            if n==max_n:
                continue
            for sh,m in states.items():
                for i, children in check_shape(sh).items():
                    for c,newsh in children:
                        if abacus(newsh)[1]<=1:
                            next_layer[seq+(i,)][newsh]+=m
        if n<2*p:
            invol=sum(factorial(n)//(2**j*factorial(j)*factorial(n-2*j)) for j in range(n//2+1))
            assert paths==invol
        total_words+=len(layer);total_paths+=paths
        print(f'p={p} n={n}: {len(layer)} words, {paths} tableaux',flush=True)
        layer=next_layer
    print(f'PASS p={p}: {total_words} prefix words, {total_paths} tableaux, {check_shape.cache_info().currsize} checked shapes')

if __name__=='__main__':
    args=sys.argv[1:] or ['2:7','3:9','5:11','7:13']
    for arg in args:
        run(*map(int,arg.split(':')))
