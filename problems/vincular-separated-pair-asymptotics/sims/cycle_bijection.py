#!/usr/bin/env python3
"""Exhaustive checks for the direct 21-34 threshold-cycle bijection."""
from itertools import permutations
def avoids(p):
    for i in range(len(p)-3):
        if p[i]>p[i+1]:
            for j in range(i+2,len(p)-1):
                if p[i]<p[j]<p[j+1]: return False
    return True
def pivot_word(p):
    return max([p[0]]+[x for x,y in zip(p,p[1:]) if x<y])
def canonical(c):
    j=c.index(min(c)); return tuple(c[j:]+c[:j])
def cycle_pivot(c):
    if len(c)==1: return c[0]
    return max(x for x,y in zip(c,c[1:]+c[:1]) if x<y)
def threshold(c):
    if len(c)==1: return True
    v=cycle_pivot(c)
    return all(x>=v for x,y in zip(c,c[1:]+c[:1]) if x>y)
def to_cycles(p):
    out=[]; p=tuple(p)
    while p:
        v=pivot_word(p); k=p.index(v)+1
        while k<len(p) and p[k]>v: k+=1
        out.append(canonical(p[:k])); p=p[k:]
    return tuple(sorted(out))
def cycle_word(c):
    v=cycle_pivot(c); j=c.index(v); r=c[j:]+c[:j]; k=1
    while k<len(r) and r[k]>v: k+=1
    return r[k:]+r[:k]
def from_cycles(cs):
    return sum((cycle_word(c) for c in sorted(cs,key=cycle_pivot,reverse=True)),())
def functional_cycles(p):
    todo=set(range(1,len(p)+1)); cs=[]
    while todo:
        x=min(todo); c=[]
        while x in todo:
            todo.remove(x); c.append(x); x=p[x-1]
        cs.append(tuple(c))
    return tuple(cs)
def check(nmax=9):
    for n in range(nmax+1):
        ac=tc=single=0
        for p in permutations(range(1,n+1)):
            if avoids(p):
                ac+=1; cs=to_cycles(p)
                assert all(map(threshold,cs)),(p,cs)
                assert from_cycles(cs)==p
            cs=functional_cycles(p)
            if all(map(threshold,cs)):
                tc+=1; single+=len(cs)==1
                w=from_cycles(cs)
                assert avoids(w)
                assert to_cycles(w)==cs
        assert ac==tc
        print(n,ac,tc,single,flush=True)
if __name__=='__main__': check()
