#!/usr/bin/env python3
"""Exact subgroup-rank / rotation construction for layered positive codes.

All finite checks use literal words. The proof in the companion manuscript
establishes the rank criterion; random runs are diagnostics only.
"""
from collections import defaultdict
from itertools import product
import random


def ud(code):
    """Sardinas--Patterson residual closure, rejecting epsilon."""
    code = tuple(code)
    if len(set(code)) != len(code) or any(not w for w in code):
        return False
    todo = [v[len(u):] for u in code for v in code if u != v and v.startswith(u)]
    seen = set()
    while todo:
        r = todo.pop()
        if r == '':
            return False
        if r in seen:
            continue
        seen.add(r)
        for w in code:
            if r.startswith(w):
                todo.append(r[len(w):])
            if w.startswith(r):
                todo.append(w[len(r):])
    return True


def prefix_free(code):
    code = sorted(code)
    return all(not y.startswith(x) for x, y in zip(code, code[1:]))


def rank(words):
    """Stallings inverse folds of a wedge of positive labelled cycles."""
    edges = []
    vertices = 1
    for w in words:
        if not w:
            continue
        u = 0
        for i, a in enumerate(w):
            v = 0 if i == len(w)-1 else vertices
            if v:
                vertices += 1
            edges.append((u, a, v))
            u = v
    par = list(range(vertices))
    size = [1]*vertices
    def find(x):
        while x != par[x]:
            par[x] = par[par[x]]
            x = par[x]
        return x
    def union(a,b):
        a,b = find(a),find(b)
        if a == b:
            return False
        if size[a] < size[b]:
            a,b=b,a
        par[b]=a
        size[a]+=size[b]
        return True
    while True:
        changed = False
        out = {}
        for u,a,v in edges:
            for x,sign,y in [(u,1,v),(v,-1,u)]:
                key=(find(x),a,sign)
                if key in out:
                    changed |= union(out[key],y)
                else:
                    out[key]=y
        if not changed:
            break
    return len({(find(u),a,find(v)) for u,a,v in edges})-len({find(v) for v in range(vertices)})+1


def rotations(short,layer):
    """Rotate only by an entire shorter word, preserving a literal record."""
    assert prefix_free(short)
    assert len({len(w) for w in layer}) <= 1
    assert not short or not layer or max(map(len,short)) < len(layer[0])
    out=[]
    certificate=[]
    for w in layer:
        v=w
        steps=[]
        seen=set()
        while True:
            s=next((x for x in short if v.startswith(x)),None)
            if s is None:
                break
            if v in seen:
                raise ValueError('rotation cycle')
            seen.add(v)
            assert len(s)<len(v)
            v=v[len(s):]+s
            steps.append(s)
        assert len(steps)<len(w)
        assert sorted(v)==sorted(w)
        out.append(v)
        certificate.append((w,v,steps))
    assert len(set(out))==len(out)
    assert prefix_free(tuple(short)+tuple(out))
    return out,certificate


def normalize(code, base_levels=1, check=True):
    """First base_levels occupied layers form a prefix-free base (or two
    layers normalized by bifix rotation); every remaining uniform layer
    must be a free-product factor of the total generated subgroup.
    """
    code=tuple(code)
    layers=defaultdict(list)
    for w in code:
        layers[len(w)].append(w)
    ls=[layers[k] for k in sorted(layers)]
    assert 0<=base_levels<=len(ls)
    if check and not ud(code):
        raise ValueError('not UD')
    base=[w for L in ls[:base_levels] for w in L]
    tail=ls[base_levels:]
    if rank(code)!=rank(base)+sum(rank(L) for L in tail):
        raise ValueError('rank additivity absent')
    short=list(base)
    cert=[]
    if not prefix_free(short):
        if base_levels!=2:
            raise ValueError('base not prefix-free and not two-level')
        r,cc=rotations(ls[0],ls[1]) # A16's bifix theorem
        short=ls[0]+r
        cert+=cc
    for L in tail:
        r,cc=rotations(short,L)
        short+=r
        cert+=cc
    assert prefix_free(short)
    assert sorted(map(sorted,short))==sorted(map(sorted,code))
    assert rank(short)==rank(code)
    assert ud(short)
    return short,cert


def positive_basis(m):
    # Loops in an a-cycle of length m, b-loop at each vertex.
    return ['a'*i+'b'+'a'*(m-i) for i in range(m)]


def rectangular_family(t, nested=True):
    """Group-dependent layers independent as groups. Macro labels are
    single characters; convert to a binary positive free basis of equal
    block length. Each rectangle has 4 words but subgroup rank 3.
    """
    if not 1<=t<=20:
        raise ValueError(t)
    letters=list(map(chr,range(33,33+2+4*t)))
    base=[''.join(w) for w in product(letters[:2],repeat=2)]
    layers=[base]
    for j in range(t):
        u=letters[2+4*j:4+4*j]; v=letters[4+4*j:6+4*j]
        if nested:
            h=layers[-1][0]
            s=layers[-1][-1]
        else:
            h=base[0]*(j+1)
            s=base[-1]
        layers.append([h+x+y+s for x,y in product(u,v)])
    blocks=dict(zip(letters,positive_basis(len(letters))))
    assert rank(blocks.values())==len(letters)
    code=[''.join(blocks[a] for a in w) for L in layers for w in L]
    return code, [len(L) for L in layers]


def diagnostic(seed=3504203, trials=5000):
    random.seed(seed)
    small=[''.join(w) for k in range(2,9) for w in product('ab',repeat=k)
           if 'a' in w and 'b' in w]
    matched=0; multilev=0; dependent=0; nonprefix=0; steps=0; sample=None
    for _ in range(trials):
        C=random.sample(small,random.randrange(2,9))
        if not ud(C):
            continue
        ls=sorted(set(map(len,C)))
        for cut in range(1,len(ls)+1):
            if cut>2 and not prefix_free([w for w in C if len(w)<=ls[cut-1]]):
                continue
            if cut==len(ls):
                continue
            try:
                P,cert=normalize(C,cut,check=False)
            except ValueError:
                continue
            matched+=1
            multilev+=len(ls)>=3
            dependent+=rank(C)<len(C)
            nonprefix+=not prefix_free(C)
            steps+=sum(len(s) for _,_,s in cert)
            if sample is None and len(ls)>=3 and rank(C)<len(C) and not prefix_free(C) and not prefix_free([w[::-1] for w in C]):
                sample=(C,P,cut,rank(C),cert)
            break
    print('random',trials,matched,multilev,dependent,nonprefix,steps)
    print('dependent sample',sample)
    for t in range(1,7):
        for nested in ([False,True] if t<=4 else [False]):
            C,_=rectangular_family(t,nested)
            assert rank(C)==3*(t+1) and len(C)==4*(t+1)
            assert not prefix_free(C) and not prefix_free([w[::-1] for w in C])
            assert ud(C)
            P,cert=normalize(C,1)
            assert len(P)==len(C)
            N=max(map(len,C))+1
            assert prefix_free(P+['a'*N])
            print('rectangles',t,nested,'rank',rank(C),'words',len(C),'maxlen',N-1,'rotations',sum(len(s) for _,_,s in cert))
    print('PASS')


if __name__=='__main__':
    diagnostic()
