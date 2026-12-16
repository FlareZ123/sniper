#!/usr/bin/env python3
"""Literal and order-count guards for the mixed-orientation binary shuffle.
Run in the same directory as critical_pressure_agent114.py.
No finite computation is an input to the asymptotic arguments.
"""
from itertools import product, permutations, combinations_with_replacement
from math import factorial, comb, prod
from fractions import Fraction
from random import Random
from critical_pressure_agent114 import F,M,L,inspect,rootword,laminar,insert,random_word

RNG=Random(114221)


def rank_orders(word, type_chain):
    """All linear extensions in decreasing rank order for the X side,
    or the reversed Y side (swap the types).
    """
    r=len(word)
    labels=list(range(r,0,-1))
    chain=[a for a,t in zip(labels,word) if t==type_chain]
    markers=[a for a,t in zip(labels,word) if t!=type_chain]
    orders=[tuple((a,F) for a in chain)]
    p=r+1
    for a in markers:
        forbidden=next((b for b in chain if b<p),None)
        nxt=[]
        for order in orders:
            end=len(order) if forbidden is None else order.index((forbidden,F))
            for i in range(end+1):
                nxt.append(order[:i]+((a,M),)+order[i:])
        orders=nxt;p=a
    return orders


def order_count(word,type_chain):
    positions=[i for i,t in enumerate(word,1) if t!=type_chain]
    return prod(i+1 for i in positions[:-1])


def check_orders(N=8):
    cases=extensions=0
    for r in range(1,N+1):
        S=0
        for w in product((0,1),repeat=r):
            x=order_count(w,0);y=order_count(w,1)
            if r<=6:
                ox=rank_orders(w,0);oy=rank_orders(w,1)
                assert len(set(ox))==len(ox)==x
                assert len(set(oy))==len(oy)==y
                extensions+=x+y
            if len(set(w))==1:
                assert x*y==factorial(r)
            else:
                m=max(i for i,t in enumerate(w,1) if t!=w[-1])
                assert (m+1)*x*y==factorial(r)
            S+=x*y;cases+=1
        expected=2+sum((Fraction(2**m,m+1) for m in range(1,r)),Fraction(0))
        assert Fraction(S,factorial(r))==expected
        assert Fraction(2**(r-1),r)<=expected<=2**r
    return cases,extensions


def convert(order,top,right=False):
    # rank labels 1..r -> actual top labels in increasing order.
    if right:
        return [(top[a-1],L if kind==F else M) for a,kind in reversed(order)]
    return [(top[a-1],kind) for a,kind in order]


def construct(root,top,x,y,w,ox,oy,gx,gy,orientation='late'):
    r=len(top)
    A=[a for a,t in zip(reversed(top),w) if t==0]
    B=[a for a,t in zip(reversed(top),w) if t==1]
    left=insert(x,convert(ox,top),list(gx))
    right=insert(y,convert(oy,top,True),list(gy))
    inside=[(a,F) for a in B]+left+right+[(a,L) for a in reversed(A)]
    return rootword(root,inside,orientation)


def exact_cases():
    total=0
    for l,m,r in [(1,1,1),(1,1,2),(1,1,3),(1,1,4),(1,2,2),(2,2,2),(2,2,3)]:
        x=laminar(range(1,l+1),'early')
        y=laminar(range(l+1,l+m+1),'late')
        top=list(range(l+m+1,l+m+r+1));root=l+m+r+1
        seen=set();S=0
        for w in product((0,1),repeat=r):
            ox=rank_orders(w,0);oy=rank_orders(w,1)
            S+=len(ox)*len(oy)
            for a,b in product(ox,oy):
                for gx in combinations_with_replacement(range(2,len(x)),r):
                    for gy in combinations_with_replacement(range(1,len(y)-1),r):
                        v=tuple(construct(root,top,x,y,w,a,b,gx,gy))
                        assert v not in seen;seen.add(v)
                        assert inspect(v)[0]==r
        assert len(seen)==S*comb(3*l+r-3,r)*comb(3*m+r-3,r)
        total+=len(seen)
    return total


def sample_order(word,type_chain):
    r=len(word);labels=list(range(r,0,-1))
    chain=[a for a,t in zip(labels,word) if t==type_chain]
    markers=[a for a,t in zip(labels,word) if t!=type_chain]
    order=[(a,F) for a in chain];p=r+1
    for a in markers:
        forbidden=next((b for b in chain if b<p),None)
        end=len(order) if forbidden is None else order.index((forbidden,F))
        order.insert(RNG.randrange(end+1),(a,M));p=a
    return tuple(order)


def random_cases(N=500):
    for i in range(N):
        n=RNG.randrange(5,100);r=RNG.randrange(1,n-2)
        root=n;top=list(range(n-r,n));lower=list(range(1,n-r))
        RNG.shuffle(lower);l=RNG.randrange(1,len(lower))
        x,cx,_=random_word(lower[:l],bool(i%2),'early')
        y,cy,_=random_word(lower[l:],bool(i%2),'late')
        w=tuple(RNG.randrange(2) for _ in top)
        ox=sample_order(w,0);oy=sample_order(w,1)
        gx=sorted(RNG.choices(range(2,len(x)),k=r))
        gy=sorted(RNG.choices(range(1,len(y)-1),k=r))
        v=construct(root,top,x,y,w,ox,oy,gx,gy,'early' if i%2 else 'late')
        assert inspect(v)[0]==cx+cy+r
    return N


if __name__=='__main__':
    print('PASS rank patterns, linear-extension orders',check_orders())
    print('PASS exact literal shuffle words',exact_cases())
    print('PASS mixed recursive literal words',random_cases())
