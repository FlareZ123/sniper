#!/usr/bin/env python3
"""Exact diagnostics for orientation-free trimmed-core saturation and poles.

Uses integer generating-function coefficients and direct literal realization
enumeration. This is supplementary testing, not the proof.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb
from random import Random
from itertools import product


def ud(code):
    code=tuple(code)
    if len(set(code))!=len(code):return False
    todo=[];seen=set()
    def add(s):
        if s not in seen:seen.add(s);todo.append(s)
    for u in code:
        for v in code:
            if u!=v and v.startswith(u):add(v[len(u):])
    while todo:
        s=todo.pop()
        if not s:return False
        for w in code:
            if w.startswith(s):add(w[len(s):])
            if s.startswith(w):add(s[len(w):])
    return True


def diagonal(code):
    q=[0]*(1+max(map(len,code)));q[0]=1
    for w in code:
        a=w.count('a');b=w.count('b')
        for i in range(a+1):q[b+i]-=(-1)**i*comb(a,i)
    e=next((i for i,x in enumerate(q) if x),None)
    return (e,q[e]) if e is not None else (None,0)


def core_counts(code,r,S,N):
    P=[Counter() for _ in range(S+1)]
    L=[Counter() for _ in range(S+1)]
    R=[Counter() for _ in range(S+1)]
    T=[Counter() for _ in range(S+1)]
    for w in code:
        b=w.count('b')
        if not 1<=b<=S:continue
        P[b][w.count('a')]+=1
        L[b][w.lstrip('a').count('a')]+=1
        R[b][w.rstrip('a').count('a')]+=1
        T[b][w.strip('a').count('a')]+=1
    # M = 1/(1-x^r-P) by b-degree recurrence, then pure-a geometric sum.
    M=[[0]*(N+1) for _ in range(S+1)]
    M[0]=[int(i%r==0) for i in range(N+1)]
    for s in range(1,S+1):
        for j in range(1,s+1):
            for i,c in P[j].items():
                for n in range(i,N+1):M[s][n]+=c*M[s-j][n-i]
        for n in range(r,N+1):M[s][n]+=M[s][n-r]
    E=[]
    for s in range(1,S+1):
        G=[T[s][n] for n in range(N+1)]
        for i in range(1,s):
            for j in range(1,s-i+1):
                for a,c in L[i].items():
                    for b,d in R[j].items():
                        for n in range(a+b,N+1):G[n]+=c*d*M[s-i-j][n-a-b]
        K=[r*(int(n==0) if s==1 else comb(n+s-2,s-2)) for n in range(N+1)]
        E.append([k-g for k,g in zip(K,G)])
    return E


def compositions(n,k):
    if k==0:
        if n==0:yield ()
    elif k==1:yield (n,)
    else:
        for j in range(n+1):
            for tail in compositions(n-j,k-1):yield (j,)+tail


def literal_realizations(code,u):
    pos=tuple(w for w in code if 'b' in w)
    @lru_cache(None)
    def ways(i):
        # At least one final positive-b token remains, with trailing a's trimmed.
        z=sum(u[i:]==w.rstrip('a') for w in pos)
        for w in code:
            if i+len(w)<len(u) and u.startswith(w,i):z+=ways(i+len(w))
        return z
    out=sum(w.strip('a')==u for w in pos)
    for w in pos:
        v=w.lstrip('a')
        if len(v)<len(u) and u.startswith(v):out+=ways(len(v))
    return out


def mul_q0(seq,r,k):
    out=seq[:]
    for _ in range(k):out=[v-(out[i-r] if i>=r else 0) for i,v in enumerate(out)]
    return out


def verify(code,r,literal=True):
    assert ud(code) and 'a'*r in code
    d=max(w.count('a') for w in code);e,h=diagonal(code)
    S=5 if e is None else e+3
    N=6*d+2*r+5
    E=core_counts(code,r,S,N)
    n1=sum(w.count('b')==1 for w in code)
    literal_checks=0
    for s,v in enumerate(E,1):
        assert min(v)>=0,(code,s,v)
        if e is None or s<e:assert not any(v),(code,e,s,v)
        else:
            k=s-e;D=(k+2)*d-r
            num=mul_q0(v,r,k)
            assert not any(num[D+1:]),(code,e,s,D,num)
            expected=r**k*(k+1)*h if e>1 else r**(k+1)-n1**(k+1)
            assert sum(num)==expected,(code,e,s,sum(num),expected)
            if k==0:assert sum(v)==h
        if literal and s<=3:
            for n in range(9):
                actual=0
                for g in compositions(n,s-1):
                    u='b'+''.join('a'*i+'b' for i in g)
                    q=literal_realizations(code,u);assert q<=r
                    actual+=r-q;literal_checks+=1
                assert actual==v[n],(code,s,n,actual,v[n])
    return (e,d,literal_checks)


def full_product(r,m):
    return ['a'*r]+['a'*i+'b'+'a'*j for i in range(0,r,m) for j in range(m)]


def expanded_product(r,m,depth,delete):
    base=full_product(r,m)
    c=base[:]
    # Expand a nonzero-rank token along singleton-b branches. The code over
    # the original token alphabet is a prefix code, hence binary UD.
    w='b'+'a' if m>1 else 'a'+'b'
    assert w in c
    for _ in range(depth):
        c.remove(w);c.extend(w+x for x in base);w=w+'b'
    if delete:c.remove(w)
    return c


def main():
    rng=Random(4127202612074);counts=Counter();literal_total=0;num=0;maxd=0;maxe=0
    for r,m in [(2,1),(3,1),(4,2),(6,2),(6,3),(8,2),(8,4)]:
        for depth in range(1,7):
            for delete in (False,True):
                C=expanded_product(r,m,depth,delete)
                e,d,n=verify(C,r);literal_total+=n;num+=1;counts[e]+=1
                maxd=max(maxd,d);maxe=max(maxe,e or 0)
                if delete:assert e==depth+1
    for rep in range(600):
        r=rng.randrange(1,7);d=r+rng.randrange(0,4);C=['a'*r]
        if rng.random()<0.5 and ud(C+['b']):C.append('b')
        for _ in range(40):
            a=rng.randrange(d+1);b=rng.randrange(1,5)
            chars=list('a'*a+'b'*b);rng.shuffle(chars);w=''.join(chars)
            if w not in C and ud(C+[w]):C.append(w)
        e,d,n=verify(C,r,literal=rep<250);literal_total+=n;num+=1;counts[e]+=1
        maxd=max(maxd,d);maxe=max(maxe,e or 0)
    print('PASS',num,'UD codes;',literal_total,'literal core counts; max rank',maxd,'max finite e',maxe)
    print('first deficit distribution:',dict(sorted(counts.items(),key=lambda x:-1 if x[0] is None else x[0])))

if __name__=='__main__':main()
