#!/usr/bin/env python3
"""Construct and independently replay da-expression DAGs for Conjecture 7.3.
Faces are nonnegative integer masks; configurations are sets of faces.
"""
from dataclasses import dataclass
from functools import lru_cache
from random import Random

@lru_cache(None)
def subfaces(x):
    out=[]; y=x
    while True:
        out.append(y)
        if y==0:return frozenset(out)
        y=(y-1)&x

def parity(C):
    return sum(1 if x.bit_count()%2==0 else -1 for x in C)

def mobius(I):
    mu={}
    for x in sorted(I,key=lambda x:(-x.bit_count(),x)):
        mu[x]=1-sum(v for y,v in mu.items() if x&y==x)
    return mu

def minzeros(Z,x):
    mins=[]
    for z in sorted(Z,key=lambda x:(x.bit_count(),x)):
        if z!=x and z&x==x and not any(m&z==m for m in mins):
            mins.append(z)
    return mins

def twodecomp(I,mu):
    Z=[x for x,v in mu.items() if v==0]
    return all(len(minzeros(Z,x))<=2 for x in I)

@dataclass(eq=False,slots=True)
class Node:
    op:str
    arg:object
    right:object
    val:frozenset

empty=Node('empty',None,None,frozenset())
@lru_cache(None)
def leaf(x):return Node('leaf',x,None,subfaces(x))

def add(a,b):
    assert a.val.isdisjoint(b.val)
    return Node('+',a,b,a.val|b.val)

def sub(a,b):
    assert b.val<=a.val
    return Node('-',a,b,a.val-b.val)

def lift(a,z):
    cache={}
    def go(t):
        if t in cache:return cache[t]
        if t.op=='empty':u=empty
        elif t.op=='leaf':u=leaf(t.arg|z)
        elif t.op=='+':u=add(go(t.arg),go(t.right))
        else:u=sub(go(t.arg),go(t.right))
        cache[t]=u
        return u
    return go(a)

@lru_cache(None)
def singleton(x):
    if x==0:return leaf(0)
    z=x&-x
    a=singleton(x^z)
    return sub(lift(a,z),a)

def path(a,b):
    """Hasse path through a&b, hence inside any downset containing a,b."""
    out=[a]; t=a
    while t&~b:
        d=(t&~b)&-(t&~b); t^=d;out.append(t)
    while b&~t:
        d=(b&~t)&-(b&~t); t^=d;out.append(t)
    return out

def pair_move(B,R,wanted):
    R=frozenset(R);wanted=frozenset(wanted)
    assert wanted<=R and parity(B.val&R)==parity(wanted)
    odd=frozenset(x for x in R if x.bit_count()%2)
    goal=wanted^odd
    def tokens():return (B.val&R)^odd
    while tokens()!=goal:
        T=tokens(); p=min(T-goal); q=min(goal-T)
        P=path(p,q)
        assert set(P)<=R
        edges=list(zip(P,P[1:]))
        for u,v in edges+edges[-2::-1]:
            T=tokens()
            if (u in T)==(v in T):continue
            z=u^v; low=u&v
            e=lift(singleton(low),z)
            assert e.val==frozenset((u,v))
            if u in B.val:
                assert v in B.val;B=sub(B,e)
            else:
                assert v not in B.val;B=add(B,e)
    assert B.val&R==wanted
    return B

def solve(I):
    I=frozenset(I)
    if not I:return empty
    mu=mobius(I);Z=[x for x in mu if mu[x]==0]
    assert twodecomp(I,mu)
    M=minzeros(Z,0)
    assert len(M)<=2
    def star(z):
        if z not in I:return empty
        L=frozenset(y^z for y in I if y&z==z)
        assert len(L)<len(I)
        return lift(solve(L),z)
    A=B=empty
    if M:A=star(M[0])
    if len(M)==2:
        B=star(M[1]); A=sub(A,star(M[0]|M[1]))
    R=frozenset(x for x in I if not any(z&x==z for z in M))
    U=I-R
    assert (A.val&U).isdisjoint(B.val&U) and (A.val|B.val)&U==U
    wanted=R-A.val
    if mu[0]:
        for x in sorted((B.val&R)-wanted):B=sub(B,singleton(x))
        for x in sorted(wanted-B.val):B=add(B,singleton(x))
    else:
        B=pair_move(B,R,wanted)
    C=add(A,B)
    assert C.val==I
    return C

def replay(C,I,mu):
    """Independent bottom-up evaluation, including all permitted leaves."""
    seen={}; stack=[(C,False)]
    while stack:
        a,done=stack.pop()
        if a in seen:continue
        if a.op=='empty':v=frozenset()
        elif a.op=='leaf':
            assert mu.get(a.arg,0)!=0
            v=frozenset(x for x in I if x&a.arg==x)
            assert len(v)==2**a.arg.bit_count()
        elif not done:
            stack.extend(((a,True),(a.arg,False),(a.right,False)));continue
        else:
            x,y=seen[a.arg],seen[a.right]
            if a.op=='+':assert x.isdisjoint(y);v=x|y
            else:assert y<=x;v=x-y
        assert v==a.val
        seen[a]=v
    assert seen[C]==I
    return len(seen)

@lru_cache(None)
def all_downsets(n):
    if n==0:return (frozenset(),frozenset((0,)))
    D=all_downsets(n-1);z=1<<(n-1)
    return tuple(A|frozenset(x|z for x in B) for A in D for B in D if B<=A)

def main():
    total=passed=nodes=with_two=with_zero=0
    for n in range(6):
        for I in all_downsets(n):
            total+=1;mu=mobius(I)
            if not twodecomp(I,mu):continue
            passed+=1;with_two+=len(minzeros([x for x,v in mu.items() if not v],0))==2
            with_zero+=mu.get(0,1)==0
            nodes+=replay(solve(I),I,mu)
        print(n,total,passed,with_two,with_zero,nodes,flush=True)
    rng=Random(161603)
    samples=accepted=0
    for n in range(6,11):
        for _ in range(200):
            I=frozenset().union(*(subfaces(rng.randrange(1<<n)) for _ in range(rng.randrange(1,20))))
            samples+=1;mu=mobius(I)
            if twodecomp(I,mu):
                accepted+=1;nodes+=replay(solve(I),I,mu)
    print('exhaustive',total,passed,'random',samples,accepted,'DAG nodes',nodes)
if __name__=='__main__':main()
