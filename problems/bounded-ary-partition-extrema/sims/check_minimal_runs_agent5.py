#!/usr/bin/env python3
"""Exact regression of Agent5's minimum-degree run theorem.

This checks only finite polynomial cone identities, rejected singleton
witnesses, and the counting formula. It is not a finite-prefix proof.
"""
from collections import Counter
from itertools import combinations
from math import comb
from functools import lru_cache


def mul(a,b):
    z=Counter()
    for i,x in a.items():
        for j,y in b.items():
            z[i+j]+=x*y
    return {i:x for i,x in z.items() if x}


def section(a,d,L):
    return {(i-d)//L:x for i,x in a.items() if i%L==d}


def cone(a,L):
    z=Counter(a)
    for i in list(z):
        if z[i]<0:
            if i<L or i+L>max(z):
                return False
            n=-z[i]
            z[i-L]-=n
            z[i]+=n
            z[i+L]-=n
    return all(x>=0 for x in z.values())


def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0


def count(m,S):
    assert S>0
    return sum(choose(m+2-j,j)*choose(S-1,j-1)
               for j in range(1,(m+2)//2+1))


def placements(left,right,m,L,good=True):
    S=right-left-(m+1)*L
    if S<0:
        return
    def go(x,leftover,prev,word):
        if x==m+1:
            if leftover==0:
                p=left
                ans=[]
                for g in word[:-1]:
                    p+=L+g
                    ans.append(p)
                yield tuple(ans)
            return
        for g in range(leftover+1):
            if good and prev and g:
                continue
            yield from go(x+1,leftover-g,g,word+(g,))
    yield from go(0,S,0,())


def make(L,r,s,left,right,attached=False):
    e=L*L
    z={0,L,2*L,2*e-2*L,2*e-L,2*e,e-L+r,e+s,*left,*right}
    if attached:
        z.update((e-2*L+r,e+L+s))
    return z


def verify(L,Z):
    e=L*L
    U={j:1 for j in Z}
    U[e]=-1
    p=mul(U,{j:1 for j in range(L)})
    assert set(p.values())=={1} and len(p)==(len(Z)-1)*L
    f={0:1,L:-1,2*L:1}
    for P in ({0:1},f):
        UP=mul(U,P)
        for d in range(L):
            assert cone(section(UP,d,L),L),(L,Z,d,P,section(UP,d,L))


def census(L,c,aligned):
    e=L*L
    k=c-(7 if aligned else 9)
    if k<0:
        return 0
    found=set()
    expected=0
    for r in range(1,L):
        for s in ([r] if aligned else range(1,r)):
            A=e-L+r-(0 if aligned else L)
            B=e+s+(0 if aligned else L)
            for m in range(k+1):
                n=k-m
                left=list(placements(2*L,A,m,L))
                right=list(placements(B,2*e-2*L,n,L))
                f=count(m,A-2*L-(m+1)*L)
                g=count(n,2*e-2*L-B-(n+1)*L)
                assert len(left)==f and len(right)==g
                expected+=f*g
                for l in left:
                    for h in right:
                        Z=make(L,r,s,l,h,not aligned)
                        assert len(Z)==c+1
                        key=tuple(sorted(Z))
                        assert key not in found
                        found.add(key)
                        verify(L,Z)
    assert len(found)==expected
    return expected


def check_rejected(L):
    e=L*L
    total=0
    for r in range(1,L):
        a=e-L+r
        for x in range(3*L,a-L+1):
            if x in (3*L,a-L):
                continue
            Z=make(L,r,r,[x],[])
            U={j:1 for j in Z}
            U[e]=-1
            @lru_cache(None)
            def b(n):
                if n<0:return 0
                if n==0:return 1
                return sum(v*b((n-j)//L) for j,v in U.items()
                           if j<=n and (n-j)%L==0)
            assert b(L*(x+L))==-1
            total+=1
    return total

if __name__=='__main__':
    totals=0
    for L,c in [(8,7),(9,8),(10,9),(11,10),(12,9)]:
        a=census(L,c,True)
        b=census(L,c,False)
        if c==9:
            assert a==(L-1)*(2*L*L-11*L+8)
            assert b==(L-1)*(L-2)//2
        print(L,c,'aligned',a,'unaligned attached',b)
        totals+=a+b
    rejected=sum(check_rejected(L) for L in (9,10,12))
    print('PASS',totals,'exact cone/count masks;',rejected,'singleton negative witnesses')
