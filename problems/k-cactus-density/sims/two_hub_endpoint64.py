#!/usr/bin/env python3
"""Exact counts and candidate selection for the two-hub endpoint, agent 64.
All cycle counts are integer; roots are located by integer inequalities.
--test checks independent labelled-word and category-word recurrences.
"""
from functools import lru_cache
from itertools import combinations
from math import isqrt
import argparse

@lru_cache(None)
def qs(M):
    z=[1]
    for i in range(1,M+1):
        z.append(1+i*z[-1])
    return tuple(reversed(z))

def safe(M,s,t,j):
    q1,q2,q3=qs(M)[1:4]; d=q2-q3; h=2*d-q2; k=t-1
    return k*q1+s*(s-1)*k*d-(s-1)*j*h

def unsafe(M,s,t,j):
    q1,q2,q3=qs(M)[1:4]; d=q2-q3; h=2*d-q2; k=t-1
    return (k*q1+(s-1)*(s-2)*k*d-(s-2)*(j-1)*h
            +(s-1)*k*q2-(j-1)*(q2-1))

def hub_cap(M,s,t,j):
    vals=[]
    if t>j: vals.append(safe(M,s,t,j))
    if j: vals.append(unsafe(M,s,t,j))
    if s>j: vals.append(safe(M,t,s,j))
    if j: vals.append(unsafe(M,t,s,j))
    return max(vals, default=0)

def lower_root(M,K):
    """Least positive z with z(2K-3z-1)>=M, or None."""
    B=2*K-1
    D=B*B-12*M
    if D<0: return None
    z=max(1,(B-isqrt(D)+5)//6)
    while z>1 and (z-1)*(B-3*(z-1))>=M: z-=1
    return z if z*(B-3*z)>=M else None

def candidates(M,K):
    s=(K+2)//2; t=K+2-s
    ans=[(s,t,hub_cap(M,s,t,s))]
    z=lower_root(M,K)
    if z is not None and 1<=z<s:
        t=K+2-z
        ans.append((z,t,hub_cap(M,z,t,z)))
    return sorted(ans,key=lambda p:p[2])

def categories(M,s,t,j):
    return (j,s-j,t-j,M+1-s-t+j,1,1)

def adj(a,b):
    if a<4 and b<4: return True
    if a>=4 and b>=4: return False
    if a>=4: a,b=b,a
    return a in ((0,1) if b==4 else (0,2))

def category_anchor(M,s,t,j,a,b):
    c=list(categories(M,s,t,j)); assert adj(a,b)
    c[a]-=1;c[b]-=1;assert min(c)>=0
    @lru_cache(None)
    def walk(v,c,started):
        total=int(started and adj(v,b))
        for w,m in enumerate(c):
            if m and adj(v,w):
                cc=list(c);cc[w]-=1
                total+=m*walk(w,tuple(cc),True)
        return total
    return walk(a,tuple(c),False)

def category_cap(M,s,t,j):
    c=categories(M,s,t,j); vals=[]
    for a in range(6):
        for b in range(a,6):
            if c[a] and c[b]>(a==b) and adj(a,b):
                vals.append(category_anchor(M,s,t,j,a,b))
    return max(vals, default=0)

def literal(M,s,t,j,a,b):
    """Independent literal labelled graph path enumeration, by bit mask."""
    q=M+1; S=set(range(s)); T=set(range(j))|set(range(s,s+t-j))
    X=q;V=q+1;n=q+2
    nbr=[set(range(q))-{u} for u in range(q)]+[S,T]
    for u in S:nbr[u].add(X)
    for u in T:nbr[u].add(V)
    masks=[sum(1<<w for w in v) for v in nbr]
    assert b in nbr[a]
    @lru_cache(None)
    def walk(v,m,started):
        total=int(started and bool(masks[v]&(1<<b)))
        poss=m&masks[v]
        while poss:
            bit=poss&-poss;poss-=bit
            total+=walk(bit.bit_length()-1,m^bit,True)
        return total
    return walk(a,((1<<n)-1)^(1<<a)^(1<<b),False)

def test():
    nlit=0; ncat=0
    for M in range(3,8):
        q=M+1
        for s in range(q+1):
            for t in range(s,q+1):
                for j in range(max(0,s+t-q),s+1):
                    for y in range(j):
                        assert literal(M,s,t,j,q+1,y)==unsafe(M,s,t,j)
                        nlit+=1
                        break
                    if t>j:
                        assert literal(M,s,t,j,q+1,s)==safe(M,s,t,j)
                        nlit+=1
                    if s>j:
                        assert literal(M,s,t,j,q,j)==safe(M,t,s,j)
                        nlit+=1
                    if j:
                        assert literal(M,s,t,j,q,0)==unsafe(M,t,s,j)
                        nlit+=1
    for M,s,t,j in [(12,4,5,0),(12,4,5,3),(12,4,5,4),(20,6,6,6),
                    (40,5,8,2),(40,5,8,5),(100,4,5,4),(100,6,6,6),
                    (150,5,12,5),(200,9,13,9)]:
        for a,b,expected in [(2,5,safe(M,s,t,j)),(0,5,unsafe(M,s,t,j)),
                             (1,4,safe(M,t,s,j)),(0,4,unsafe(M,t,s,j))]:
            c=categories(M,s,t,j)
            if c[a] and c[b]:
                assert category_anchor(M,s,t,j,a,b)==expected
                ncat+=1
        assert category_cap(M,s,t,j)==hub_cap(M,s,t,j)
    # Exact comparisons against all nested degrees, over a deliberately
    # moderate finite range. No assertion of an effective asymptotic cutoff.
    checked=0; failures=[]
    for M in (100,200,500,1000,2000,5000,10000):
        for K in range(12,min(M//2,4*isqrt(M))+1,3):
            if K+2>M+1:continue
            v=min(hub_cap(M,s,K+2-s,s) for s in range(1,(K+2)//2+1))
            cand=candidates(M,K)[0][2]
            checked+=1
            if v!=cand:failures.append((M,K))
    print('PASS literal anchors',nlit,'category anchors',ncat)
    print('candidate-vs-full-scan',checked,'cases; exceptions',failures)
    assert not failures

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('M',type=int,nargs='?');p.add_argument('K',type=int,nargs='?');p.add_argument('--test',action='store_true');a=p.parse_args()
    if a.test:test()
    else:
        for s,t,L in candidates(a.M,a.K):print('degrees',s,t,'cap',L)
