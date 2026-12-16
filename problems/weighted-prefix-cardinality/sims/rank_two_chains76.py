#!/usr/bin/env python3
"""Finite alternating-path criterion and exterior-free rank-two diagnostics."""
from collections import defaultdict, Counter, deque
from itertools import combinations, product
from math import factorial
import random

def sp(C):
    C=set(C)
    if '' in C: return False
    R={y[len(x):] for x in C for y in C if len(x)<len(y) and y.startswith(x)}
    todo=list(R)
    while todo:
        r=todo.pop()
        for c in C:
            if r==c: return False
            z=r[len(c):] if r.startswith(c) else c[len(r):] if c.startswith(r) else None
            if z is not None and z not in R:R.add(z);todo.append(z)
    return True

def split(C,S):
    mon=[];dim=[]
    for w in sorted(C):
        if w in S:continue
        idx=[i for i,x in enumerate(w) if x not in S]
        if len(idx)==1:
            i=idx[0];mon.append((w[:i],w[i],w[i+1:]))
        elif len(idx)==2:
            i,j=idx;dim.append((w[:i],w[i],w[i+1:j],w[j],w[j+1:]))
        else: raise ValueError('not a rank-two code')
    return mon,dim

def pc(x,y):return x.startswith(y) or y.startswith(x)
def sc(x,y):return x.endswith(y) or y.endswith(x)
def fit(g,r,l):return len(r)+len(l)<=len(g) and g.startswith(r) and g.endswith(l)

def path_ud(C,S):
    """Necessary and sufficient for codes with free singletons and rare ranks 1,2."""
    C=set(C);S=set(S);assert S<=C
    M,D=split(C,S)
    for (a,t,b),(c,u,d) in combinations(M,2):
        if t==u and sc(a,c) and pc(b,d):return False
    for (a,t,g,u,b),(c,v,h,w,d) in combinations(D,2):
        if (t,g,u)==(v,h,w) and sc(a,c) and pc(b,d):return False
    todo=deque();seen=set()
    for L,t,R in M:
        for i,(A,v,g,u,B) in enumerate(D):
            if t==v and sc(L,A):
                state=(R,i)
                if state not in seen:seen.add(state);todo.append(state)
    while todo:
        p,i=todo.popleft();A,t,g,u,B=D[i]
        for L,v,R in M:
            if u==v and fit(g,p,L) and pc(B,R):return False
        for j,(A2,v,g2,u2,B2) in enumerate(D):
            if u==v and fit(g,p,A2):
                state=(B,j)
                if state not in seen:seen.add(state);todo.append(state)
    return True

def global_orientation(C,S):
    M,D=split(C,S)
    assert all(not a and not b for a,t,g,u,b in D)
    rare=sorted({t for a,t,b in M}|{t for a,t,g,u,b in D}|{u for a,t,g,u,b in D})
    for t,u in combinations(rare,2):
        K={g for a,v,g,w,b in D if (v,w)==(t,u)}
        H={g for a,v,g,w,b in D if (v,w)==(u,t)}
        if not K or not H:continue
        ar=any(g.startswith(r) for l,v,r in M if v==t for g in K)
        br=any(g.startswith(r) for l,v,r in M if v==u for g in H)
        al=any(g.endswith(l) for l,v,r in M if v==t for g in H)
        bl=any(g.endswith(l) for l,v,r in M if v==u for g in K)
        assert not((ar or br) and (al or bl))

def multi(alpha):
    v=factorial(sum(alpha))
    for n in alpha:v//=factorial(n)
    return v

def stock(C,letters,typ):
    v=multi(typ)
    for w in C:
        beta=tuple(x-w.count(a) for a,x in zip(letters,typ))
        if min(beta)>=0:v-=multi(beta)
    return v

def run():
    S={'a','b'};A='abtu';rare='tu'
    free=['','a','b','aa','ab','ba','bb']
    U=[''.join(w) for k in range(1,4) for w in product(A,repeat=k) if 1<=sum(x in rare for x in w)<=2]
    small=0;ok=0
    for n in range(4):
        for R in combinations(U,n):
            C=S|set(R);z=sp(C);assert path_ud(C,S)==z;small+=1;ok+=z
    print('exhaustive general rank-two',small,'UD',ok)
    rng=random.Random(76121433);cnt=Counter();both=0
    for _ in range(20000):
        C=set(S)
        for j in range(rng.randint(1,12)):
            t=rng.choice(rare)
            if rng.random()<.5:C.add(rng.choice(free)+t+rng.choice(free))
            else:
                u=rng.choice(rare);g=rng.choice(free)
                C.add((rng.choice(free) if _%2 else '')+t+g+u+(rng.choice(free) if _%2 else ''))
        z=sp(C);assert path_ud(C,S)==z;cnt['all']+=1
        if not z:continue
        cnt['UD']+=1
        M,D=split(C,S)
        if all(not a and not b for a,t,g,u,b in D):
            global_orientation(C,S);cnt['exterior_free_UD']+=1
            if any((t,u)==('t','u') for a,t,g,u,b in D) and any((t,u)==('u','t') for a,t,g,u,b in D):both+=1
            for i,j in product(range(7),repeat=2):
                for r,s in ((1,0),(0,1),(2,0),(1,1),(0,2)):
                    assert stock(C,A,(i,j,r,s))>=0;cnt['coeffs']+=1
    print('random',dict(cnt),'both orders',both)
    C=S|{'aata','bbtb','aaub','bbua','tabu','tbau','uat','ubat'}
    assert sp(C) and path_ud(C,S);global_orientation(C,S)
    print('two-sided monomer both-order example',sorted(C))

if __name__=='__main__':run()
