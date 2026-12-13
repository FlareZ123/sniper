#!/usr/bin/env python3
"""Exact scalar obstruction to group-count-homogeneous proper path strategies.
A and B have cardinalities 3 and 4. Each observation type gets a split (a,2-a).
No SAT dependency for the complete finite search. --cnf also emits the
independently LRAT-checked one-hot encoding.
"""
from itertools import product, combinations
from pathlib import Path
import sys

Q=(3,4)

def lower(word,budget):
    n=len(word);q=[Q[x] for x in word]
    t=[max(0,q[0]-(word[0]==word[1])-budget[0])]
    for i in range(1,n-1):
        t.append(max(0,q[i]-(word[i]==word[i+1])-q[i-1]*budget[i]//t[-1]) if t[-1] else 0)
    return t

def possible(word,budget):
    n=len(word);q=[Q[x] for x in word]
    L=lower(word,budget);R=lower(word[::-1],budget[::-1])[::-1]
    return all(q[i+1]*L[i]+q[i]*R[i] <= q[i]*q[i+1]-(q[i] if word[i]==word[i+1] else 0) for i in range(n-1)) and all(q[i]*L[i-1]*R[i]<=q[i-1]*q[i+1]*budget[i] for i in range(1,n-1))

def types(n):
    return [(i,v) for i in range(n) for v in product(range(2),repeat=1 if i in (0,n-1) else 2)]

def view_ids(word,T):
    n=len(word)
    return tuple(T.index((i,word[1:2] if i==0 else word[-2:-1] if i==n-1 else (word[i-1],word[i+1]))) for i in range(n))

def check(n=5):
    T=types(n);W=list(product(range(2),repeat=n));profiles=list(product(range(3),repeat=n));N=len(T)
    use=[view_ids(w,T) for w in W]
    allowed=[];inc=[[] for _ in T]
    for j,w in enumerate(W):
        p=[a for a in profiles if possible(w,tuple(a[i] if w[i]==0 else 2-a[i] for i in range(n)))]
        allowed.append((1<<len(p))-1)
        for i,k in enumerate(use[j]):
            inc[k].append((j,tuple(sum(1<<v for v,a in enumerate(p) if a[i]==x) for x in range(3))))
    nodes=0;pruned=0;solutions=0
    def dfs(M,remaining):
        nonlocal nodes,pruned,solutions
        nodes+=1
        if not remaining:
            solutions+=1;return
        opts=[]
        for k in remaining:
            vals=[x for x in range(3) if all(M[j]&mask[x] for j,mask in inc[k])]
            if not vals:
                pruned+=1;return
            opts.append((len(vals),sum((M[j]&mask[x]).bit_count() for j,mask in inc[k] for x in vals),k,vals))
        _,_,k,vals=min(opts)
        for x in vals:
            S=M[:]
            for j,mask in inc[k]:S[j]&=mask[x]
            dfs(S,tuple(i for i in remaining if i!=k))
    dfs(allowed,tuple(range(N)))
    print(n,'types',N,'words',len(W),'allowed profiles',sum(x.bit_count() for x in allowed),'nodes',nodes,'dead',pruned,'solutions',solutions)
    return solutions

def cnf(n,path):
    T=types(n);C=[]
    def v(k,a):return 3*k+a+1
    for k in range(len(T)):
        row=[v(k,a) for a in range(3)]
        C.append(row);C.extend([-x,-y] for x,y in combinations(row,2))
    for w in product(range(2),repeat=n):
        ids=view_ids(w,T)
        for a in product(range(3),repeat=n):
            g=tuple(a[i] if w[i]==0 else 2-a[i] for i in range(n))
            if not possible(w,g):C.append([-v(ids[i],a[i]) for i in range(n)])
    Path(path).write_text(f'p cnf {3*len(T)} {len(C)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in C))
    print('CNF',3*len(T),len(C))

if __name__=='__main__':
    assert check(4)==0
    assert check(5)==0
    if len(sys.argv)>1:
        assert len(sys.argv)==3 and sys.argv[1]=='--cnf'
        cnf(5,sys.argv[2])
