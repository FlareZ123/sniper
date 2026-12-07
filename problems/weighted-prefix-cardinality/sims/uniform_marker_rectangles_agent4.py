#!/usr/bin/env python3
"""Exact constructive diagnostics for A4's uniform-rank and skeleton-antichain theorems.

Only Python standard library. The diagnostics are not an exhaustive UD census.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random

def ud(code):
    code = tuple(code)
    seen = set()
    todo = []
    def add(s):
        if s not in seen:
            seen.add(s)
            todo.append(s)
    for u in code:
        for v in code:
            if u != v and v.startswith(u):
                add(v[len(u):])
    while todo:
        r = todo.pop()
        if not r:
            return False
        for w in code:
            if w.startswith(r):
                add(w[len(r):])
            if r.startswith(w):
                add(r[len(w):])
    return True

def prefcomp(u, v):
    return u.startswith(v) or v.startswith(u)

def pref(code):
    return all(not prefcomp(u,v) for u,v in combinations(code,2))

def parikh(code):
    return Counter((w.count("a"),w.count("b")) for w in code)

def splitword(w):
    # i, tuple of internal b-gap lengths, j
    s=w.split("a")
    return len(s[0]), tuple(map(len,s[1:-1])),len(s[-1])

def word(i,gaps,j):
    return "b"*i+"a"+"".join("b"*g+"a" for g in gaps)+"b"*j

def parts(w,t):
    i,g,j=splitword(w)
    short=[k for k,x in enumerate(g) if x<t]
    assert short, ("all-long core cannot be UD with marker", w)
    return i,g[:short[0]],g[short[0]:short[-1]+1],g[short[-1]+1:],j

def enc(gaps):
    return "".join("b"*g+"a" for g in gaps)

def pack(rects):
    """rects = [(id,L,R)], pairwise disjoint prefix rectangles."""
    assert all(not(prefcomp(l,L) and prefcomp(r,R))
               for (_,l,r),(_,L,R) in combinations(rects,2))
    def go(rows):
        if not rows:
            return {}
        if len(rows)==1:
            k,l,r=rows[0]
            return {k:l+r}
        side = 1 if all(row[1] for row in rows) else 2
        assert all(row[side] for row in rows)
        out={}
        for c in "ab":
            sub=[]
            for k,l,r in rows:
                if side==1 and l[0]==c:
                    sub.append((k,l[1:],r))
                if side==2 and r[0]==c:
                    sub.append((k,l,r[1:]))
            out.update({k:c+s for k,s in go(sub).items()})
        return out
    out=go(rects)
    assert pref(list(out.values()))
    for k,l,r in rects:
        assert Counter(out[k])==Counter(l+r)
    return out

def replace(code,mode):
    code=tuple(code)
    markers=[w for w in code if w.count("a")==1]
    assert "b" in code and len(markers)==1
    marker=markers[0]
    p,empty,q=splitword(marker)
    t=p+q
    assert t>0 and not empty
    others=[w for w in code if w not in ("b",marker)]
    grouped=defaultdict(list)
    for w in others:
        i,L,S,R,j=parts(w,t)
        grouped[S].append((w,i,L,R,j))
    if mode=="uniform":
        assert len({w.count("a") for w in others})<=1
    elif mode=="antichain":
        assert pref([word(0,S,0) for S in grouped])
    else:
        raise ValueError(mode)
    ans=["b","a"+"b"*t]
    for S,rows in grouped.items():
        rects=[]
        for w,i,L,R,j in rows:
            if mode=="uniform":
                l=enc([g-t for g in reversed(L)])+"b"*max(0,i-p)
                r=enc([g-t for g in R])+"b"*max(0,j-q)
            else:
                l=(enc(reversed(L))+"b"*(q+i))[q:]
                r=(enc(R)+"b"*(j+p))[p:]
            rects.append((w,l,r))
        W=pack(rects)
        for w,i,L,R,j in rows:
            v=W[w]
            if mode=="uniform":
                G=tuple(len(s)+t for s in v.split("a")[:-1])
                assert len(G)==len(L)+len(R)
                beta=w.count("b")-sum(S)-sum(G)
                assert beta>=0
                ans.append(word(0,S+G,beta))
            else:
                ans.append(word(0,S,0)+v)
    assert len(set(ans))==len(code)
    assert pref(ans)
    assert parikh(ans)==parikh(code)
    return ans

def diagnostic():
    rng=random.Random(412720261207)
    n=0
    sourcewords=0
    twosided=0
    bothlong=0
    maxrank=0
    mixed=0
    comp_skel=0
    maxsize=0
    explicit=None
    for mode in ("uniform","antichain"):
        for trial in range(1200):
            t=rng.randint(1,7)
            p=rng.randint(0,t); q=t-p
            C=["b",word(p,(),q)]
            d=rng.randint(2,10)
            # Antichain skeletons all of the same length and with short endpoints.
            slen=rng.randint(1,3)
            for _ in range(25):
                if mode=="uniform":
                    gaps=tuple(rng.randrange(0,2*t+3) for _ in range(d-1))
                    if all(g>=t for g in gaps): continue
                else:
                    S=(rng.randrange(t),) if slen==1 else (
                        (rng.randrange(t),)+tuple(rng.randrange(2*t+3)
                        for _ in range(slen-2))+(rng.randrange(t),))
                    K=rng.randint(0,5); L=rng.randint(0,K)
                    gaps=tuple(rng.randrange(t,2*t+4) for _ in range(L))+S+tuple(
                        rng.randrange(t,2*t+4) for _ in range(K-L))
                w=word(rng.randrange(0,t+3),gaps,rng.randrange(0,t+3))
                if w not in C and ud(C+[w]):
                    C.append(w)
            P=replace(C,mode)
            n+=1;sourcewords+=len(C);twosided+=int(p>0 and q>0)
            bothlong+=sum(bool(parts(w,t)[1] and parts(w,t)[3]) for w in C[2:])
            maxrank=max(maxrank,max(w.count("a") for w in C))
            maxsize=max(maxsize,len(C))
            mixed+=int(len({w.count("a") for w in C[2:]})>1)
            skels=set(parts(w,t)[2] for w in C[2:])
            iscomp=any(prefcomp(word(0,S,0),word(0,T,0)) for S,T in combinations(skels,2))
            comp_skel+=int(iscomp)
            if mode=="antichain" and explicit is None and p*q>0 and len(C)>=8 and len(
                    {w.count("a") for w in C[2:]})>=3:
                explicit=(C,P)
    print("PASS",n,"UD codes;",sourcewords,"source words;",
          twosided,"two-sided markers;",bothlong,"words with both long exterior sides;",
          mixed,"mixed-rank codes;",comp_skel,"codes with comparable distinct skeletons;",
          "maximum rank",maxrank,"maximum size",maxsize)
    print("Example:",explicit)

if __name__=="__main__":
    diagnostic()
