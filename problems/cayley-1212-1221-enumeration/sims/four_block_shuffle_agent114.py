#!/usr/bin/env python3
"""Literal guards for the overlapping double-endpoint four-block shuffle."""
from itertools import product, combinations_with_replacement
from math import comb, factorial
from random import Random
from fractions import Fraction
from critical_pressure_agent114 import F,M,L,inspect,rootword,laminar,insert,random_word
from binary_shuffle_agent114 import rank_orders,order_count,sample_order,convert

RNG=Random(114434)


def construct(root,top,blocks,word,ob,oc,gaps,orientation='late',binary=False):
    A=[a for a,t in zip(reversed(top),word) if t==0]
    B=[a for a,t in zip(reversed(top),word) if t==1]
    # Block 2: F_B chain and M_A markers; block 3: L_A and M_B.
    orders=[[(a,F) for a in A],convert(ob,top),convert(oc,top,True),
            [(a,L) for a in reversed(B)]]
    if binary:
        assert A and B
        prefix=[orders[0].pop(0)];suffix=[orders[-1].pop()]
    else:prefix=[];suffix=[]
    inside=prefix[:]
    for child,order,g in zip(blocks,orders,gaps):
        inside+=insert(child,order,list(g))
    return rootword(root,inside+suffix,orientation)


def exact_cases():
    total=[0,0]
    for sizes,r,a in [((1,1,1,1),2,1),((1,1,1,1),3,1),((1,1,1,1),4,2),
                       ((1,2,2,1),2,1),((2,1,2,1),3,1),((1,2,1,2),3,2)]:
        n=sum(sizes)+r+1;top=list(range(n-r,n));root=n
        blocks=[];p=1
        for i,s in enumerate(sizes):
            blocks.append(laminar(range(p,p+s),'early' if i<2 else 'late',True));p+=s
        for binary in (False,True):
            seen=set();S=0
            for w in product((0,1),repeat=r):
                if w.count(0)!=a:continue
                ob=rank_orders(w,1);oc=rank_orders(w,0)
                S+=len(ob)*len(oc)
                ranges=[range(2,len(x)) if i<2 else range(1,len(x)-1)
                        for i,x in enumerate(blocks)]
                counts=(a-int(binary),r,r,r-a-int(binary))
                gapsets=[list(combinations_with_replacement(g,q)) for g,q in zip(ranges,counts)]
                for b,c in product(ob,oc):
                    for gaps in product(*gapsets):
                        v=tuple(construct(root,top,blocks,w,b,c,gaps,binary=binary))
                        assert v not in seen;seen.add(v)
                        d,leaves,degree=inspect(v)
                        assert d==2*r-2*int(binary)
                        if binary:assert leaves==4 and degree<=2
            expected=S
            for s,q in zip(sizes,counts):
                expected*=comb(3*s+q-3,q)
            assert len(seen)==expected
            assert Fraction(comb(r,a)*factorial(r),r+1)<=S<=comb(r,a)*factorial(r)
            total[int(binary)]+=len(seen)
    return tuple(total)


def random_cases(N=500):
    for i in range(N):
        binary=bool(i%2)
        n=RNG.randrange(7,100);r=RNG.randrange(2,n-4)
        lower=list(range(1,n-r));RNG.shuffle(lower)
        cuts=[0]+sorted(RNG.sample(range(1,len(lower)),3))+[len(lower)]
        blocks=[];c=leaves=0
        for j in range(4):
            x,cx,lx=random_word(lower[cuts[j]:cuts[j+1]],binary,'early' if j<2 else 'late')
            blocks.append(x);c+=cx;leaves+=lx
        top=list(range(n-r,n));word=tuple(RNG.randrange(2) for _ in top)
        if binary:
            while len(set(word))<2:word=tuple(RNG.randrange(2) for _ in top)
        a=word.count(0)
        ob=sample_order(word,1);oc=sample_order(word,0)
        gaps=[]
        counts=(a-int(binary),r,r,r-a-int(binary))
        for j,(x,q) in enumerate(zip(blocks,counts)):
            g=range(2,len(x)) if j<2 else range(1,len(x)-1)
            gaps.append(sorted(RNG.choices(g,k=q)))
        v=construct(n,top,blocks,word,ob,oc,gaps,'early' if i%2 else 'late',binary)
        d,lf,deg=inspect(v)
        assert d==c+2*r-2*int(binary)
        if binary:assert lf==leaves and deg<=2
    return N


if __name__=='__main__':
    print('PASS exact four-block words (unrestricted,binary)',exact_cases())
    print('PASS recursive literal words',random_cases())
