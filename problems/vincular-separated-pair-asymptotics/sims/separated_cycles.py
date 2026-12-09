#!/usr/bin/env python3
"""Uniform cyclic decompositions for all four separated oriented pair patterns."""
from itertools import permutations
from collections import Counter

def sign(x,y): return '+' if x<y else '-'
def edges(w,cyclic=False):
    return zip(w,w[1:]+w[:1]) if cyclic else zip(w,w[1:])
def avoid(w,s,t):
    return not any(sign(w[i],w[i+1])==s and sign(w[j],w[j+1])==t
                   and max(w[i],w[i+1])<min(w[j],w[j+1])
                   for i in range(len(w)-3) for j in range(i+2,len(w)-1))
def word_pivot(w,t):
    return max([w[0]]+[min(x,y) for x,y in edges(w) if sign(x,y)==t])
def cycle_pivot(c,t):
    return c[0] if len(c)==1 else max(min(x,y) for x,y in edges(c,True) if sign(x,y)==t)
def canonical(c):
    k=c.index(min(c));return tuple(c[k:]+c[:k])
def valid(c,s,t):
    if len(c)==1:return True
    v=cycle_pivot(c,t)
    return all(max(x,y)>=v for x,y in edges(c,True) if sign(x,y)==s)
def decompose(w,t):
    out=[];w=tuple(w)
    while w:
        v=word_pivot(w,t);k=w.index(v)+1
        while k<len(w) and w[k]>v:k+=1
        out.append(canonical(w[:k]));w=w[k:]
    return tuple(sorted(out))
def component_word(c,t):
    v=cycle_pivot(c,t);k=c.index(v);w=c[k:]+c[:k];j=1
    while j<len(w) and w[j]>v:j+=1
    return w[j:]+w[:j]
def assemble(cs,t):
    return sum((component_word(c,t) for c in sorted(cs,key=lambda c:cycle_pivot(c,t),reverse=True)),())
def functional_cycles(p):
    todo=set(range(1,len(p)+1));out=[]
    while todo:
        x=min(todo);c=[]
        while x in todo:
            todo.remove(x);c.append(x);x=p[x-1]
        out.append(tuple(c))
    return tuple(out)
def asc(w,cyclic=False):return sum(x<y for x,y in edges(w,cyclic)) if len(w)>1 else 0

def convert_cycle(c,s,t,S,T):
    if len(c)==1:return c
    v=cycle_pivot(c,t);k=c.index(v);w=c[k+1:]+c[:k]
    blocks=[]
    for x in w:
        if not blocks or (blocks[-1][0]>v)!=(x>v):blocks.append([])
        blocks[-1].append(x)
    if t!=T:blocks.reverse()
    r=[v]
    for block in blocks:
        r+=sorted(block,reverse=(T if block[0]>v else S)=='+')
    return canonical(tuple(r))
def convert(w,s,t,S,T):
    return assemble(tuple(convert_cycle(c,s,t,S,T) for c in decompose(w,t)),T)

def check(nmax=8):
    signs=('++','+-','-+','--')
    for n in range(nmax+1):
        counts=Counter();cycles=Counter();ascent= {st:Counter() for st in signs}
        for p in permutations(range(1,n+1)):
            cs=functional_cycles(p)
            for s,t in signs:
                st=s+t
                if avoid(p,s,t):
                    counts[st]+=1;ds=decompose(p,t)
                    assert all(valid(c,s,t) for c in ds),(p,st,ds)
                    assert assemble(ds,t)==p
                    assert asc(p)==sum(asc(c,True) for c in ds)
                    ascent[st][asc(p)]+=1
                    for S,T in signs:
                        q=convert(p,s,t,S,T)
                        assert avoid(q,S,T),(p,st,S+T,q)
                        assert convert(q,S,T,s,t)==p
                        if S!=s and T!=t:
                            assert asc(q)==n-sum(len(c)==1 for c in ds)-asc(p)
                if all(valid(c,s,t) for c in cs):
                    cycles[st]+=1;w=assemble(cs,t)
                    assert avoid(w,s,t)
                    assert decompose(w,t)==cs
        assert len(set(counts.values()))==1 if counts else True
        assert counts==cycles
        assert ascent['+-']==ascent['-+']
        print(n,counts['++'],[dict(sorted(ascent[st].items())) for st in signs],flush=True)
if __name__=='__main__':check()
