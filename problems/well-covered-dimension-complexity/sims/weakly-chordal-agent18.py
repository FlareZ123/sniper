#!/usr/bin/env python3
"""Exact regression of the P8-complement variable-block reduction (Agent18)."""
from itertools import combinations, product
from fractions import Fraction

STATES=(1,3,6)

def graph(n, edges):
    a=[0]*n
    for u,v in edges:
        a[u]|=1<<v; a[v]|=1<<u
    return a

def vertices(x):
    while x:
        b=x&-x; x^=b; yield b.bit_length()-1

def complement(a):
    m=(1<<len(a))-1
    return [m^(1<<i)^v for i,v in enumerate(a)]

def mis(a):
    b=complement(a)
    def bk(r,p,x):
        if not (p|x):
            yield r; return
        u=max(vertices(p|x),key=lambda u:(p&b[u]).bit_count())
        for v in vertices(p&~b[u]):
            bit=1<<v
            yield from bk(r|bit,p&b[v],x&b[v])
            p^=bit; x|=bit
    yield from bk(0,(1<<len(a))-1,0)

def ranks(a):
    fields=(0,2,3,5,7); bases=[{} for _ in fields]; first=None; count=0
    for mask in mis(a):
        count+=1
        if first is None: first=mask; continue
        d={j:(1 if mask>>j&1 else -1) for j in vertices(mask^first)}
        for p,B in zip(fields,bases):
            if len(B)==len(a): continue
            r={j:(v%p if p else Fraction(v)) for j,v in d.items()}
            while r:
                i=min(r); v=r[i]
                if i not in B:
                    inv=pow(v,-1,p) if p else 1/v
                    B[i]={j:((w*inv)%p if p else w*inv) for j,w in r.items()}; break
                for j,w in B[i].items():
                    t=r.get(j,0)-v*w
                    if p:t%=p
                    if t:r[j]=t
                    elif j in r:del r[j]
    return count,tuple(len(a)-len(B) for B in bases)

def has_long_hole(a):
    # smallest vertex s, chord-free path p; only its first and last may meet s.
    for s in range(len(a)):
        allowed=~((1<<(s+1))-1)
        def dfs(last,used,blocked,length):
            for v in vertices(a[last]&allowed&~used&~blocked):
                bit=1<<v
                if a[s]&bit:
                    if length>=4:return True
                elif dfs(v,used|bit,blocked|a[last],length+1):return True
            return False
        for v in vertices(a[s]&allowed):
            if dfs(v,(1<<s)|(1<<v),0,2):return True
    return False

def claw4(a):
    return any(all(not(a[u]>>v&1) for u,v in combinations(q,2))
               for ns in a for q in combinations(vertices(ns),4))

def build(n, edges):
    assert all(any(i not in e for e in edges) and any(i in e for e in edges) for i in range(n))
    E=[(8*i+u,8*i+v) for i in range(n) for u,v in combinations(range(8),2) if v-u!=1]
    C=[(i,j,k) for i,j in edges for k in range(3)]
    E+=list(combinations(range(8*n,8*n+len(C)),2))
    for c,(i,j,k) in enumerate(C,8*n):
        E += [(c,8*v+s) for v in (i,j) for a,s in enumerate(STATES) if a!=k]
    return graph(8*n+len(C),E)

def colorable(n,E):
    return any(all(c[u]!=c[v] for u,v in E) for c in product(range(3),repeat=n))

def check(a,d):
    assert not has_long_hole(a) and not has_long_hole(complement(a))
    assert not claw4(a)
    c,r=ranks(a); assert r==(d,)*5,(c,r,d)
    print(len(a),c,r,flush=True)

if __name__=='__main__':
    a=graph(8,[(u,v) for u,v in combinations(range(8),2) if v-u!=1])
    assert ranks(a)==(7,(2,)*5)
    # Check every deleted-state pair leaves a nonisolated edge.
    for k in range(3):
        D=set(STATES)-{STATES[k]}
        assert any(i not in D and i+1 not in D for i in range(7))
    for E in [[(0,1),(2,3)],list(combinations(range(4),2)),[(0,1),(1,2),(2,3),(3,0)]]:
        a=build(4,E);check(a,int(not colorable(4,E)))
    print('PASS',flush=True)
