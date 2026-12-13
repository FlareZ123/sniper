#!/usr/bin/env python3
"""Exact relative-monoid injectivity in a free group by rational subsets.

H is any finitely generated subgroup, L is a finite list of positive words.
No free-factor or graph-embedding assumption. A negative decision reports a
common freely reduced word and the two conflicting rational expressions.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
from itertools import product
import random
from relative_rotation35 import fold, rank, relative_test, coupled_family
from group_rotation35 import ud, prefix_free, rotations


def inv(a): return (-a[0],a[1])


@dataclass
class NFA:
    n: int
    start: int
    finals: set
    edges: list


def graph_nfa(G):
    idx={v:i for i,v in enumerate(sorted(G.vertices))}
    return NFA(len(idx),idx[G.root],{idx[G.root]},
               [(idx[u],k,idx[v]) for u in G.vertices for k,v in G.adj[u].items()])


def word_nfa(w):
    return NFA(len(w)+1,0,{len(w)},[(i,(1,a),i+1) for i,a in enumerate(w)])


def concat(*args):
    n=0; start=0; finals=set(); edges=[]
    for i,A in enumerate(args):
        if i==0: start=n+A.start
        else: edges.extend((f,None,n+A.start) for f in finals)
        edges.extend((n+u,a,n+v) for u,a,v in A.edges)
        finals={n+f for f in A.finals}; n+=A.n
    return NFA(n,start,finals,edges)


def monoid_nfa(H,L):
    n=H.n; edges=list(H.edges)
    assert H.finals=={H.start}
    for w in L:
        u=H.start
        for i,a in enumerate(w):
            v=H.start if i==len(w)-1 else n
            if i!=len(w)-1: n+=1
            edges.append((u,(1,a),v)); u=v
    return NFA(n,H.start,{H.start},edges)


def nonidentity(H):
    """H's nonempty freely reduced loop language (no epsilon edges)."""
    out=defaultdict(list)
    for u,a,v in H.edges:
        assert a is not None
        out[u].append((a,v))
    start=(H.start,None); ids={start:0}; todo=[start]; es=[]; final=set()
    while todo:
        u,last=todo.pop(); i=ids[(u,last)]
        if u in H.finals and last is not None: final.add(i)
        for a,v in out[u]:
            if last is not None and a==inv(last): continue
            pair=(v,a)
            if pair not in ids: ids[pair]=len(ids); todo.append(pair)
            es.append((i,a,ids[pair]))
    return NFA(len(ids),0,final,es)


def bits(x):
    while x:
        b=x&-x; yield b.bit_length()-1; x-=b


@dataclass
class Reduced:
    n: int
    start: int
    accepting: list
    step: list


def reduced(A):
    """Benois saturation: epsilon iff an original path can reduce to 1.
    Returned transitions allow arbitrary epsilon paths on each side.
    Restrict to freely reduced paths when intersecting two such automata.
    """
    n=A.n; eps=[1<<i for i in range(n)]
    labels=defaultdict(list); raw=[defaultdict(int) for _ in range(n)]
    for u,a,v in A.edges:
        if a is None: eps[u]|=1<<v
        else:
            labels[a].append((u,v)); raw[u][a]|=1<<v
    def transitive():
        for k in range(n):
            mask=1<<k; row=eps[k]
            for i in range(n):
                if eps[i]&mask: eps[i]|=row
    while True:
        transitive(); changed=False
        for a,es in labels.items():
            opp=labels.get(inv(a),[])
            if not opp: continue
            for u,v in es:
                before=eps[u]; mid=eps[v]; after=before
                for x,y in opp:
                    if mid>>x&1: after|=1<<y
                if before!=after: eps[u]=after; changed=True
        if not changed: break
    final=sum(1<<i for i in A.finals); step=[]
    for u in range(n):
        moves=defaultdict(int)
        for v in bits(eps[u]):
            for a,targets in raw[v].items():
                for x in bits(targets): moves[a]|=eps[x]
        step.append(dict(moves))
    return Reduced(n,A.start,[bool(e&final) for e in eps],step)


def common(A,B):
    """Return a common freely reduced word (tuple of signed letters), or None."""
    first=(A.start,B.start,None); todo=deque([first]); parent={first:None}
    while todo:
        x,y,last=todo.popleft()
        if A.accepting[x] and B.accepting[y]:
            z=(x,y,last); w=[]
            while parent[z] is not None:
                w.append(z[2]); z=parent[z]
            return tuple(reversed(w))
        for a,tx in A.step[x].items():
            if last is not None and a==inv(last): continue
            ty=B.step[y].get(a,0)
            if not ty: continue
            for u in bits(tx):
                for v in bits(ty):
                    q=(u,v,a)
                    if q not in parent:
                        parent[q]=(x,y,last); todo.append(q)
    return None


def relative_injective(Hwords,L):
    """Exact yes/no for H * FreeMonoid(L) -> F(A).
    Hwords generate H; L is the list of named new generators.
    """
    L=tuple(L)
    if len(set(L))!=len(L) or any(not w for w in L):
        return False,('empty-or-duplicate',)
    if not L: return True,None
    H=graph_nfa(fold(Hwords)); M=monoid_nfa(H,L); Hred=reduced(H)
    Hnon=nonidentity(H); left=[]; both=[]
    for i,w in enumerate(L):
        W=word_nfa(w); R=reduced(concat(W,M)); left.append(R)
        wit=common(R,Hred)
        if wit is not None: return False,('lands-in-H',i,wit)
        # Distinct initial H factors with the same first L letter.
        if Hnon.finals:
            wit=common(R,reduced(concat(Hnon,W,M)))
            if wit is not None: return False,('initial-H',i,wit)
        both.append(reduced(concat(H,W,M)))
    # Distinct first L labels; arbitrary initial H factors on each side.
    for i in range(len(L)):
        for j in range(i):
            wit=common(both[i],both[j])
            if wit is not None: return False,('first-L',i,j,wit)
    return True,None


def normalize_rational(C, fallback=True):
    C=tuple(C); assert ud(C)
    by=defaultdict(list)
    for w in C: by[len(w)].append(w)
    short=[]; modes=[]
    for k,L in sorted(by.items()):
        if not short or prefix_free(short+L):
            short+=L; modes.append('already-free'); continue
        if fallback and prefix_free([w[::-1] for w in short]) and ud(short+L):
            R,_=rotations(short,L); short+=R; modes.append('bifix'); continue
        fixed=[w for w in L if not any(w.startswith(s) for s in short)]
        mobile=[w for w in L if w not in fixed]
        success=False
        for F,M in [(fixed,mobile),([],L)]:
            ok,_=relative_injective(short+F,M)
            if ok:
                R,_=rotations(short,M); short+=F+R
                assert prefix_free(short)
                modes.append('rational'); success=True; break
        if not success: return None,modes
    assert prefix_free(short) and rank(short)==rank(C)
    assert sorted(map(sorted,short))==sorted(map(sorted,C))
    return short,modes


def diagnostic(seed=3504205,trials=1000):
    # Known cases: cyclic H with a true free product (but folded graph map
    # collapses), a noninjective relative code despite literal UD, and
    # elementary collisions of each kind.
    for H,L,want in [(['ab'],['abb'],True),(['a','ba'],['bb'],False),
                     (['a'],['ab','ba'],False),(['a'],['aba','b'],False),
                     (['a','babc','bbc'],['b'],False),
                     (['bbbaaba','aaba','abbbaab'],['abbbaabab'],True),
                     ([],['ab','ba'],True),([],['a','aa'],False),
                     (['x'],['xuv','xuw','xzv','zwx','uxv'],True)]:
        got,why=relative_injective(H,L)
        print('known',H,L,got,why)
        assert got==want
    # Cross-layer strict examples, including graph-criterion-incompatible
    # binary block embeddings if any. Small depths keep the rational
    # saturation replay inexpensive; graph method handles larger cases.
    for t in range(1,5):
        C=[]; S=[]
        for i,L in enumerate(coupled_family(t,True,False)):
            if i:
                ok,why=relative_injective(S,L); assert ok,why
                R,_=rotations(S,L); S+=R
            else:S+=L
            C+=L
        assert rank(C)==1+4*t and len(C)==1+5*t and prefix_free(S)
        print('cross-layer family',t,'PASS')
    rng=random.Random(seed)
    univ=[''.join(w) for k in range(2,7) for w in product('ab',repeat=k)
          if 'a' in w and 'b' in w]
    nr=okc=graphc=rankc=extra=bad=0; example=None
    for _ in range(trials):
        C=rng.sample(univ,rng.randrange(2,7)); k=max(map(len,C))
        H=[w for w in C if len(w)<k]; L=[w for w in C if len(w)==k]
        if not H or not ud(C): continue
        nr+=1
        ok,why=relative_injective(H,L); okc+=ok
        gr,_=relative_test(H,L); graphc+=gr is True
        ra=rank(C)==rank(H)+rank(L); rankc+=ra
        assert not ra or ok
        assert gr is not True or ok
        if ok and not ra and gr is not True:
            extra+=1
            if example is None: example=(H,L,rank(H),rank(L),rank(C),gr)
        if not ok: bad+=1
    print('random',trials,nr,okc,graphc,rankc,extra,bad,'strict extra example',example)
    print('PASS')


if __name__=='__main__':
    diagnostic()
