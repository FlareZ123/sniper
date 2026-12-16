#!/usr/bin/env python3
"""Exhaustive integer sign/cutoff over-approximation for four active rays."""
import itertools as it
from collections import Counter
from math import gcd
from functools import lru_cache

P=[(1,0),(0,1),(1,1),(2,1)]
Z=[(1,1),(-1,3),(-2,3),(-2,1),(-1,-1),(1,-3),(2,-3),(2,-1)]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))

@lru_cache(None)
def rank(fs):
    piv={}
    for r in fs:
        a=list(r)
        for k,b in sorted(piv.items()):
            c=a[k]
            if c:
                d=b[k]
                a=[d*x-c*y for x,y in zip(a,b)]
                g=gcd(*a)
                if g:a=[x//g for x in a]
        k=next((k for k,x in enumerate(a) if x),None)
        if k is not None:piv[k]=a
    return len(piv)
def R(fs):return rank(tuple(sorted(fs)))

def forms(support):
    def form(rr):
        return tuple(v for j in support if j!=4
                     for v in max([(0,0)]+list(rr),key=lambda r:dot(r,Z[j])))
    w=[form([r]) for r in P]
    p=[form([P[i],P[j]]) for i,j in ((0,2),(0,3),(1,2),(2,3))]
    t=add(w[0],w[2])
    return w,p,t

def criterion(fs):
    L=list(fs);r=R(L)
    for a,b in it.combinations(L,2):
        rest=[f for f in L if f not in (a,b)]
        if fs[a]==-fs[b] and R(rest+[sub(a,b)])==r-1:return 'collapse'
        if fs[a]==fs[b] and R(rest)==r-2:return 'pair'
    return None

def check():
    stats=Counter();bad=[]
    for m in range(2,9):
        for support in it.combinations(range(8),m):
            if 4 not in support:continue
            if any(set(support)<=set((a+j)%8 for j in range(4)) for a in range(8)):continue
            w,p,t=forms(support)
            must=set(w)
            unknown=sorted((set(p)|{t})-must)
            for bits in it.product((0,1),repeat=len(unknown)):
                on=must|{f for f,b in zip(unknown,bits) if b}
                if t in on and any(p[i] not in on for i in (0,1,3)):continue
                fs=Counter(w)
                for f in p:
                    if f in on:fs[f]-=1
                if t in on:fs[t]+=1
                fs={f:c for f,c in fs.items() if c}
                if not fs:stats[m,'zero']+=1;continue
                cat=criterion(fs)
                if cat:stats[m,cat]+=1;continue
                assert support==(0,1,4,5),support
                stats[m,'residual']+=1
                if t in on:
                    stats[m,'parent impossible']+=1;continue
                neg=tuple(f in on for f in p)
                assert neg[0]==neg[1] and neg[2]==neg[3],neg
                bad.append(neg)
    print('counts:',sorted(stats.items()))
    assert sum(v for (m,t),v in stats.items() if t=='collapse')==636
    assert sum(v for (m,t),v in stats.items() if t=='pair')==564
    assert sum(v for (m,t),v in stats.items() if t=='residual')==6
    assert sorted(bad)==[(False,False,False,False),(False,False,True,True),
                         (True,True,False,False),(True,True,True,True)],bad
    print('all residual types:',sorted(bad))
if __name__=='__main__':check()
