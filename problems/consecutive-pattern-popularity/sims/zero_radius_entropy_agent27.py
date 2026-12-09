#!/usr/bin/env python3
"""Exact diagnostics for entropy gap, periodic SCCs and block-language lift."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations
from math import factorial, prod

def rank(xs):return tuple(1+sum(y<x for y in xs) for x in xs)

def simple_cycles(d):
    E=defaultdict(list)
    for p in permutations(range(1,d+2)):E[rank(p[:-1])].append((rank(p[1:]),p))
    def dfs(v,start,seen,ps):
        for w,p in E[v]:
            if w==start:yield ps+[p]
            elif w not in seen and w>=start:yield from dfs(w,start,seen|{w},ps+[p])
    for s in sorted(E):yield from dfs(s,s,{s},[])

def free_count(ps,d):
    L=len(ps);r=[0]*L
    for i,p in enumerate(ps):
        for a in range(d+1):
            for b in range(a+1,d+1):
                u,v=(i+a)%L,(i+b)%L
                if p[a]>p[b]:u,v=v,u
                r[u]|=1<<v
    for k in range(L):
        for i in range(L):
            if r[i]>>k&1:r[i]|=r[k]
    return sum(not(r[i]>>i&1) for i in range(L))

def phase(p,d):
    j=min(range(d),key=p.__getitem__)
    for s in range(len(p)-d):
        z=p[s:s+d+1];i=min(range(d+1),key=z.__getitem__)
        if i==d or (i==0 and sum(x<z[-1] for x in z)!=1):return None
    return j

def gaps(n,d,j):
    return [s for s in range((j+1)%d,n,d) if s+d-1<=n]

def colors(p,d,j):return tuple(rank(p[s:s+d-1]) for s in gaps(len(p),d,j))

def basecount(n,d,j):
    h=(n-1-j)//d+1
    assert h>=1
    return factorial(n)//(n*prod(n-(j+1)-d*i for i in range(h-1)))

def check_cycles():
    for d,expected in [(2,{Fraction(0)}),(3,{Fraction(0),Fraction(1,5),Fraction(1,4),Fraction(1,3),Fraction(2,5),Fraction(1,2),Fraction(3,5),Fraction(2,3),Fraction(1)})]:
        C=Counter((len(ps),free_count(ps,d)) for ps in simple_cycles(d))
        assert {Fraction(f,L) for L,f in C}==expected
        assert sum(C.values())==({2:6,3:160}[d])
        print('cycles',d,sorted(C.items()),flush=True)

def check_base():
    tested=0;lift=0
    W={((1,2),(1,2)),((1,2),(2,1)),((2,1),(1,2))}
    for d in (3,4,5):
        for n in range(d+1,9):
            C=Counter()
            for p in permutations(range(n)):
                j=phase(p,d)
                if j is None:continue
                anchors=list(range(j,n,d));am=set(anchors)
                assert all(p[a]<p[b] for a,b in zip(anchors,anchors[1:]))
                for i,x in enumerate(p):
                    if i not in am:
                        a=next((a for a in anchors if a>i),anchors[-1]);assert x>p[a]
                c=colors(p,d,j);C[j,c]+=1
                if d==3 and n>=7:
                    local=True
                    for s in range(n-7+1):
                        q=p[s:s+7];jj=phase(q,d)
                        local &= jj is not None and colors(q,d,jj) in W
                    glob=all(tuple(c[i:i+2]) in W for i in range(len(c)-1))
                    assert local==glob;lift+=1
            for j in range(d):
                cs=[v for (k,c),v in C.items() if k==j]
                b=len(gaps(n,d,j));B=basecount(n,d,j)
                assert len(cs)==factorial(d-1)**b and all(v*factorial(d-1)**b==B for v in cs),(d,n,j,B,cs)
                tested+=1
    print('base phase/orbit exact comparisons',tested,'lift comparisons',lift,flush=True)

def check_windows():
    total=0
    for d in range(3,9):
        for ell in range(1,6):
            M=(ell+1)*d-2
            for n in range(M,M+41):
                for j in range(d):
                    g=gaps(n,d,j);c=Counter()
                    for s in range(n-M+1):
                        inside=[k for k,a in enumerate(g) if s<=a and a+d-1<=s+M]
                        assert len(inside)==ell and inside==list(range(inside[0],inside[0]+ell))
                        c[inside[0]]+=1
                    assert set(c)==set(range(len(g)-ell+1)) and all(1<=x<=d for x in c.values())
                    assert d*len(c)-sum(c.values())<=2*d
                    total+=1
    print('window multiplicity exact cases',total,flush=True)

def check_parity():
    W={'0000','0010','0101','1010','0100'}
    words=W.copy()
    for k in range(4,101):
        assert len(words)==5+(k%2) and sum('0000' in w for w in words)==1 and '0'*k in words
        words={w+b for w in words for b in '01' if w[-3:]+b in W}
    for d in (3,4,5,8):
        for k in (20,21,50,51,100,101):
            n=d*k;phase_counts=[]
            for j in range(d):
                b=len(gaps(n,d,j));B=basecount(n,d,j)//factorial(d-1)**b
                phase_counts.append((B*(5+b%2),B))
            ratio=Fraction(sum(c for _,c in phase_counts),sum(a for a,_ in phase_counts))
            assert min(Fraction(1,5+k%2),Fraction(1,5+(k-1)%2))<=ratio<=max(Fraction(1,5+k%2),Fraction(1,5+(k-1)%2))
    print('parity word identities k=4..100; 24 exact lifted probabilities',flush=True)

if __name__=='__main__':
    check_cycles();check_base();check_windows();check_parity();print('ALL EXACT CHECKS PASS')
