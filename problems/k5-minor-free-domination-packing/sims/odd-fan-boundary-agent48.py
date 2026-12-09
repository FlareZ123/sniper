#!/usr/bin/env python3
"""Exact local diagnostics for virtual-boundary odd-fan transfer."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

def low_words():
    c=Counter()
    for a in product('OSB',repeat=5):
        for q in product((False,True),repeat=5):
            if not any(q):continue
            for corners in product('IDN',repeat=5):
                if any(corners[i]=='I' and (q[i] or q[(i+1)%5] or (a[i]!='O' and a[(i+1)%5]!='O')) for i in range(5)):continue
                if any(corners[i]=='D' and sorted((a[i],a[(i+1)%5]))!=['B','O'] for i in range(5)):continue
                if any(corners[i]=='D' and ((q[i] and a[i]!='O') or (q[(i+1)%5] and a[(i+1)%5]!='O') or q[i]==q[(i+1)%5]) for i in range(5)):continue
                actual=[corners[i]=='D' or (corners[i]=='I' and 'S' not in (a[i],a[(i+1)%5])) for i in range(5)]
                if any(actual[i-1] and actual[i] for i in range(5)):continue
                k=sum(corners[i]=='I' and a[i]==a[(i+1)%5]=='O' for i in range(5))
                r=sum(a[i]=='S' and a[i-1]==a[(i+1)%5]=='O' and corners[i-1]==corners[i]=='I' for i in range(5))
                m=5-corners.count('I')
                assert m>=2 and k+2*r<=5-m
                base=F(k+2*r,3*m)
                pay=[F(0) if t=='I' else base for t in corners]
                for i,t in enumerate(corners):
                    if t!='D':continue
                    j=(i-1)%5 if q[i] else (i+1)%5
                    assert corners[j]=='N'
                    pay[i]-=base;pay[j]+=base
                for i,v in enumerate(pay):
                    if q[i] or q[(i+1)%5]:assert v<=1
                    else:assert v<=base
                    if corners[i]=='D':assert v==0
                assert sum(pay)==F(k+2*r,3)
                c['words']+=1;c['redirects']+=corners.count('D')
    return c

def b_corners():
    c=0
    for d in range(4,101):
        for q in range(min(3,d)+1):
            for t in range((d-q)//2+1):
                v=F(max(0,10-2*d+t),d-t)
                assert v<=2
                if q:assert v<=1
                c+=1
    return c

def mixed_walks():
    c=Counter()
    for l in range(4,13):
        for word in product((0,1),repeat=l):
            if not any(word) or all(word):continue
            pay=sum(1 if not word[i-1] or not word[(i+1)%l] else 2 for i in range(l) if word[i])
            subsidy=max(0,pay-(3*l-10))
            assert subsidy<=2
            c[l]+=1
    return c

if __name__=='__main__':
    print('low words',dict(low_words()),flush=True)
    print('B demand words',b_corners(),flush=True)
    print('mixed walks',dict(mixed_walks()),flush=True)
