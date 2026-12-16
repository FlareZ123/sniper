#!/usr/bin/env python3
"""Literal count-sensitive obstruction with unique extrema; stdlib only."""
from itertools import permutations
from collections import Counter
from math import comb, factorial
P=list(permutations(range(3)))
PI={p:i for i,p in enumerate(P)}
def std(w):return tuple(sum(y<x for y in w) for x in w)
def typ(w):return PI[std(w)]
rev=[PI[tuple(reversed(p))] for p in P]
b=(4,2,2,4,2,0)
U=(4,4,3,4,5,3);V=(0,-1,-2,-1,0,-1)
def q(w):
    return sum((w[i]>w[i+1] and w[i]>w[j])+
               (w[j-1]>w[j] and w[i]<w[j])
               for i in range(len(w)) for j in range(i+2,len(w)))
def d(w):return sum(x>y for x,y in zip(w,w[1:]))
def f(w):
    n=len(w)
    if n<=3:return q(w)+d(w)
    T=Counter(typ(w[i:i+3]) for i in range(n-2))
    return q(w)+d(w)+T[1]+T[4]-T[2]-T[3]+b[typ(w[:3])]-b[rev[typ(w[-3:])]]
def zero(n):
    if n==4:return (3,2,1,4)
    return (3,2)+tuple(range(4,n))+(1,n)
def inv(w):
    return sum(x>y for i,x in enumerate(w) for y in w[i+1:])
def deep(n,m):return tuple(range(2,m+1))+(1,)+tuple(range(m+1,n+1))
def literal_occ(w,pat,blocks,lf,rf):
    from itertools import combinations
    k=len(pat);total=0
    for ii in combinations(range(len(w)),k):
        if lf and ii[0]!=0:continue
        if rf and ii[-1]!=len(w)-1:continue
        if any((blocks>>j)&1 and ii[j+1]!=ii[j]+1 for j in range(k-1)):continue
        if std(tuple(w[i] for i in ii))==pat:total+=1
    return total
def main():
    total=0
    for n in range(9):
        hist=Counter();zs=[]
        for w in permutations(range(1,n+1)):
            a=f(w); N=comb(n,2); D=d(w); Q=q(w)
            assert comb(D,2)<=Q<=comb(n-1,2)-comb(n-1-D,2) if n>=1 else Q==0
            assert a+f(w[::-1])==N
            assert 0<=a<=N
            if n>=4:
                p=typ(w[:3]);s=typ(w[-3:])
                L=sum(typ(w[i:i+3]) in (1,4,5) for i in range(1,n-3))
                assert a==Q-D+2*L+U[p]+V[s]
                assert (a==0)==(D in (1,2) and Q==comb(D,2) and L==0 and p in (2,5) and s==2)
            hist[a]+=1
            if a==0:zs.append(w)
            total+=1
        assert hist[0]==hist[N]==1
        if n>=4:assert zs==[zero(n)],(n,zs)
        assert 2*sum(x*c for x,c in hist.items())==factorial(n)*N
        if n==4:
            assert [hist[i] for i in range(7)]==[1,3,7,2,7,3,1]
            assert [Counter(inv(w) for w in permutations(range(4)))[i] for i in range(7)]==[1,3,5,6,5,3,1]
        print("n",n,"unique zero",zs[0],"range",min(hist),max(hist))
    # Count-sensitive witness: for every increasing flagged pattern with no
    # free block, exact occurrence counts agree on long identity and deep valley.
    tests=0
    for k in range(1,7):
        n=2*k+8;m=k+4
        a=tuple(range(1,n+1));w=deep(n,m)
        assert f(a)==4 and f(w)==3
        for mask in range(1<<(k-1)):
            B=k-mask.bit_count()
            for lf in (0,1):
                for rf in (0,1):
                    if B==1 and lf and rf:
                        free=0
                    else:free=B-lf-rf
                    if free!=0:continue
                    p=tuple(range(k))
                    assert literal_occ(a,p,mask,lf,rf)==literal_occ(w,p,mask,lf,rf)
                    tests+=1
    print("literal words",total,"bounded-pattern comparisons",tests,"PASS")
if __name__=="__main__":main()
