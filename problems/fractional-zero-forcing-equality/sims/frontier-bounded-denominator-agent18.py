#!/usr/bin/env python3
"""Exact bounded-denominator forcing-word decision and frontier gluing.
Finite-state reference; a capped search is explicitly INCOMPLETE.
"""
from collections import deque
from functools import lru_cache
from itertools import combinations, product
from math import comb
import argparse

def seed_state(k, e, mask):
    adj = [0]*k
    for j,(u,v) in enumerate(combinations(range(k),2)):
        if e>>j&1:
            adj[u] |= 1<<v; adj[v] |= 1<<u
    return tuple(3 if mask>>i&1 else min(2,(adj[i]&mask).bit_count()) for i in range(k))

@lru_cache(None)
def step(s, f, a, b):
    """3=in fort; 0,1,2=outside, capped processed-neighbor count."""
    u=list(s); c=0
    for i,x in enumerate(s):
        if a>>i&1:
            c += x==3
            if x!=3: u[i]=min(2,x+b)
    if u[f]==1: return None
    u[f]=3 if b else min(2,c)
    return tuple(u)

def accepted(s): return 1 not in s

def disjoint_initial(k,e,r):
    out=set()
    for colors in product(range(r+1),repeat=k):
        if not all(c in colors for c in range(1,r+1)): continue
        out.add(tuple(sorted(seed_state(k,e,sum(1<<i for i in range(k) if colors[i]==c)) for c in range(1,r+1))))
    return frozenset(out)

@lru_cache(None)
def disjoint_step(states,f,a):
    out=set()
    for ss in states:
        for c in range(-1,len(ss)):
            nxt=tuple(step(s,f,a,int(i==c)) for i,s in enumerate(ss))
            if None not in nxt: out.add(tuple(sorted(nxt)))
    return frozenset(out)

def disjoint_accept(states): return any(all(map(accepted,ss)) for ss in states)

def label_moves(ss,f,a,t):
    req=[]; opt=[]; zeros=[]; ones=[]
    for i,s in enumerate(ss):
        z=step(s,f,a,0); o=step(s,f,a,1)
        zeros.append(z);ones.append(o)
        if z is None:
            if o is None: return
            req.append(i)
        elif o is not None: opt.append(i)
    if len(req)>t: return
    for m in range(min(t-len(req),len(opt))+1):
        for extra in combinations(opt,m):
            use=set(req+list(extra)); nxt=tuple(ones[i] if i in use else zeros[i] for i in range(len(ss)))
            perm=tuple(sorted(range(len(ss)),key=lambda i:nxt[i]))
            yield tuple(nxt[i] for i in perm),sum(1<<i for i in use),perm

def search(k,t,r,limit=None):
    """Return a literal witness, exact exhaustion count, or INCOMPLETE."""
    assert k>=1 and t>=1 and 1<=r<=k
    prev={}; q=deque()
    for e in range(1<<comb(k,2)):
        raw=tuple(seed_state(k,e,1<<(i//t)) for i in range(k*t))
        perm=tuple(sorted(range(k*t),key=lambda i:raw[i])); ss=tuple(raw[i] for i in perm)
        key=(ss,disjoint_initial(k,e,r))
        if key not in prev: prev[key]=(None,e,perm);q.append(key)
    expanded=0
    while q:
        key=q.popleft();ss,dd=key
        if all(map(accepted,ss)) and not disjoint_accept(dd):
            trail=[];z=key
            while prev[z][0] is not None:
                p,f,a,mask,perm=prev[z];trail.append((f,a,mask,perm));z=p
            _,e,perm=prev[z]; names=list(perm);word=[]
            for f,a,mask,order in reversed(trail):
                original=sum(1<<names[i] for i in range(k*t) if mask>>i&1)
                word.append((f,a,original));names=[names[i] for i in order]
            return 'COUNTEREXAMPLE',(e,word),expanded,len(prev)
        if limit is not None and expanded>=limit: return 'INCOMPLETE',None,expanded,len(prev)
        for f in range(k):
            for a in range(1,1<<k):
                if not a>>f&1: continue
                nd=disjoint_step(dd,f,a)
                for ns,mask,perm in label_moves(ss,f,a,t):
                    nk=(ns,nd)
                    if nk not in prev: prev[nk]=(key,f,a,mask,perm);q.append(nk)
        expanded+=1
    return 'EXHAUSTED',None,expanded,len(prev)

def literal(k,t,e,word,r):
    """Independent literal graph-level witness checks."""
    n=k+len(word);adj=[set() for _ in range(n)];front=list(range(k));members=[((1<<t)-1)<<(i*t) for i in range(k)]
    def edge(u,v):adj[u].add(v);adj[v].add(u)
    for j,(u,v) in enumerate(combinations(range(k),2)):
        if e>>j&1:edge(u,v)
    for v,(f,a,m) in enumerate(word,k):
        assert a>>f&1 and m.bit_count()<=t
        for i,u in enumerate(front):
            if a>>i&1:edge(u,v)
        front[f]=v;members.append(m)
    blue=set(range(k));front=list(range(k))
    for v,(f,a,m) in enumerate(word,k):
        assert adj[front[f]]-blue=={v}
        blue.add(v);front[f]=v
    for i in range(k*t):
        F={v for v in range(n) if members[v]>>i&1};assert F
        assert all(len(adj[v]&F)!=1 for v in range(n) if v not in F)
    dd=disjoint_initial(k,e,r)
    for f,a,m in word:dd=disjoint_step(dd,f,a)
    assert not disjoint_accept(dd)
    if n<=16:
        nb=[sum(1<<u for u in A) for A in adj]
        fs=[s for s in range(1,1<<n) if all(s>>v&1 or (s&nb[v]).bit_count()!=1 for v in range(n))]
        def pack(used,start,left):
            if left==0:return True
            return any(not (used&fs[j]) and pack(used|fs[j],j+1,left-1) for j in range(start,len(fs)))
        assert not pack(0,0,r)
    return n

def compatible(left,right,E):
    """E = tuple of frontier adjacency bit masks, same in both prefixes."""
    k=len(E);ml=sum(1<<i for i,s in enumerate(left) if s==3);mr=sum(1<<i for i,s in enumerate(right) if s==3)
    if ml!=mr:return False
    for i in range(k):
        if ml>>i&1:continue
        c=(E[i]&ml).bit_count();a=left[i];b=right[i]
        assert a>=min(2,c) and b>=min(2,c)
        if a<2 and b<2 and a+b-c==1:return False
    return True

def match_labels(left,right,E):
    """Perfect matching of equal-weight fort traces, or None."""
    mt=[-1]*len(right)
    def visit(i,seen):
        for j,s in enumerate(right):
            if j in seen or not compatible(left[i],s,E):continue
            seen.add(j)
            if mt[j]<0 or visit(mt[j],seen):mt[j]=i;return True
        return False
    for i in range(len(left)):
        if not visit(i,set()):return None
    return tuple(mt.index(i) for i in range(len(left)))

def main():
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('t',type=int);p.add_argument('--r',type=int);p.add_argument('--limit',type=int);a=p.parse_args();r=a.r or (a.k+1)//2
    result,w,expanded,seen=search(a.k,a.t,r,a.limit);print(result,'expanded',expanded,'seen',seen)
    if w:
        e,word=w;print('verified order',literal(a.k,a.t,e,word,r),'seed edges',e,'word',word)
if __name__=='__main__':main()
