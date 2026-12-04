#!/usr/bin/env python3
"""Independent exact test of the Class 110 direct bijections (Agent65)."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
import sys

PATTERNS = {
    'A': {(1,0,1),(1,0,2),(1,1,0)},
    'B': {(0,2,1),(1,0,1),(1,1,0)},
    'D': {(0,2,1),(1,0,0),(1,0,1)},
}

def rank3(a,b,c):
    vals = sorted(set((a,b,c)))
    return tuple(vals.index(x) for x in (a,b,c))

def literal_next(words, cls):
    forbidden = PATTERNS[cls]
    for e in words:
        for v in range(len(e)+1):
            if all(rank3(e[i], e[j], v) not in forbidden
                   for i in range(len(e)) for j in range(i+1,len(e))):
                yield e+(v,)

def lab(e):
    return e.count(0)+next((j for j,v in enumerate(reversed(e)) if v),len(e))

def par(e):
    return tuple(max(0,v-1) for v in e[1:])

@lru_cache(None)
def a_path(e):
    if not any(e):
        return 'U'*(2*(len(e)-1))
    p = a_path(par(e))
    i = len(p)+1-lab(e)
    assert 0<=i<=len(p)
    return p[:i]+'UD'+p[i:]

def path_a(p):
    n = len(p)//2+1
    if 'D' not in p:
        return (0,)*n
    i = p.rfind('UD')
    assert i>=0
    L=len(p)-i-1
    e=path_a(p[:i]+p[i+2:])
    zero=[j for j,v in enumerate(e) if not v]
    k=len(zero)
    h=next((j for j,v in enumerate(reversed(e)) if v),len(e))
    if L<=k:
        selected=set(zero[L-1:])
    elif any(e) and L==k+h+1:
        selected=set()
    else:
        j=2*k-L
        assert 1<=j<k
        selected={zero[j-1]}
    return (0,)+tuple(v+1 if v or j in selected else 0 for j,v in enumerate(e))

def walk(p):
    h=0
    for s in p:
        h+=1 if s=='U' else -1
        yield h

def nonnegative(p):
    return min(walk(p),default=0)>=0

def prefix_bridge(p):
    # The unpaired U's are the stack remaining after ordinary matching.
    stack=[]
    for i,c in enumerate(p):
        if c=='U': stack.append(i)
        else: stack.pop()
    flip=set(stack[:len(stack)//2])
    return ''.join('D' if i in flip else c for i,c in enumerate(p))

def bridge_prefix(w):
    h=lo=0
    flip=set()
    for i,c in enumerate(w):
        h+=1 if c=='U' else -1
        if h<lo:
            flip.add(i); lo=h
    return ''.join('U' if i in flip else c for i,c in enumerate(w))

def bridge_pointed(w):
    s=w+'D'
    # Among heights before steps (including initial zero), first minimum
    # starts the unique rotation with nonnegative proper prefixes.
    heights=[0]+list(walk(s))[:-1]
    cut=heights.index(min(heights))
    t=s[cut:]+s[:cut]
    assert t[-1]=='D' and nonnegative(t[:-1])
    marked=(len(s)-1-cut)%len(s)
    assert t[marked]=='D'
    k=t[:marked].count('D')
    return t[:-1],k

def pointed_bridge(p,k):
    t=p+'D'; ds=[i for i,c in enumerate(t) if c=='D']
    i=ds[k]
    return t[i+1:]+t[:i]

def word_dyck(e):
    p=''; prev=0
    for v in e:
        p+='D'*(v-prev)+'U'; prev=v
    return p+'D'*(len(e)-prev)

def dyck_word(p):
    d=0; e=[]
    for c in p:
        if c=='D': d+=1
        else: e.append(d)
    return tuple(e)

def d_pointed(e):
    if not any(e): internal=-1
    else:
        i=next(i for i,v in enumerate(e) if v)
        internal=next((j for j in range(i+1,len(e)) if e[j]==0),-1)
    if internal>=0:
        f=e[:internal]+tuple(v-1 for v in e[internal+1:])
        return word_dyck(f),internal
    q=word_dyck(e)
    i=q.index('UD')
    return q[:i]+q[i+2:],i

def pointed_d(p,k):
    e=dyck_word(p)
    b=next((i for i,v in enumerate(e) if v),len(e))
    if k<=b:
        return dyck_word(p[:k]+'UD'+p[k:])
    return e[:k]+(0,)+tuple(v+1 for v in e[k:])

def b_d(e):
    e=list(e); prev=0; last=max(i for i,v in enumerate(e) if not v)
    for i,v in enumerate(e):
        if v: prev=v
        elif i<last and prev: e[i]=prev
    return tuple(e)

def d_b(e):
    e=list(e); last=max(i for i,v in enumerate(e) if not v)
    prev=0
    for i,v in enumerate(e[:last]):
        if v and v==prev: e[i]=0
        prev=v
    return tuple(e)

def binom(n,k):
    return comb(n,k) if 0<=k<=n else 0

def joint(m,M,L):
    if not (1<=M<=m and 1<=L<=2*m-1): return 0
    h=2*(m-M); a=max(0,L-1-h); b=min(L-1,M-1)
    if a>b:return 0
    p=2*m-L-1
    return binom(p,M-1-a)-binom(p,M-2-b)

def main(N=10):
    words={c:[()] for c in PATTERNS}
    total=0
    for n in range(1,N+1):
        words={c:list(literal_next(ws,c)) for c,ws in words.items()}
        want=comb(2*n-2,n-1)
        assert all(len(ws)==want for ws in words.values())
        D=set(words['D']); B=set(words['B']); paths=set(); bridges=set(); points=set(); out=set(); freq=Counter()
        for e in words['A']:
            p=a_path(e); assert len(p)==2*n-2 and nonnegative(p) and p.count('D')==max(e)
            assert path_a(p)==e
            paths.add(p)
            if any(e):
                assert lab(e)==len(p)-p.rfind('UD')-1
                freq[max(e),lab(e)]+=1
            w=prefix_bridge(p); assert w.count('U')==n-1 and bridge_prefix(w)==p
            bridges.add(w)
            q,k=bridge_pointed(w); assert pointed_bridge(q,k)==w
            points.add((q,k))
            d=pointed_d(q,k); assert d in D and d_pointed(d)==(q,k)
            out.add(d)
        assert len(paths)==len(bridges)==len(points)==len(out)==want and out==D
        assert {b_d(e) for e in B}==D and all(d_b(b_d(e))==e for e in B)
        for M in range(1,n):
            for L in range(1,2*n-2): assert freq[M,L]==joint(n-1,M,L),(n,M,L,freq[M,L],joint(n-1,M,L))
        print(n,want,len(freq),flush=True); total+=want
    print('PASS: full literal A/B/D, both directions, joint ballot counts;',total,'objects per class across nonempty lengths')

if __name__=='__main__': main(int(sys.argv[1]) if len(sys.argv)>1 else 10)
