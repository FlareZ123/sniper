"""Catalan minimal DFA for 1324, plus independent exact small checks."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product, combinations
from math import comb

@lru_cache(None)
def brackets(lo,hi):
    # Function on lo,...,hi-1, each value greater than its argument, <=hi.
    if lo==hi:return ((),)
    out=[]
    for b in range(lo+1,hi+1):
        for a in brackets(lo+1,b):
            for z in brackets(b,hi):out.append((b,)+a+z)
    return tuple(out)

def witness(m,c,f):
    if c==m+1:return [m]
    z=m+1+f.index(c)
    return witness(z,c,f[z-m:])+witness(m,z,f[:z-m-1])+[z]

def start(k):return (k-2,k,(k,))

def step(st,x):
    if st is None:return None
    m,c,f=st
    if x>c:return None
    def F(t):return f[t-m-1] if m<t<c else c
    d=F(x); a=min(m,x,d-2)
    return a,d,tuple(min(d,F(t),x if m<t<x else d) for t in range(a+1,d))

def direct(w,k):
    m=min([k-2]+list(w));c=k
    for a,b,x in combinations(w,3):
        if a<x<b:c=min(c,b)
    m=min(m,c-2)
    return m,c,tuple(min([c]+[b for a,b in combinations(w,2) if a<t<b]) for t in range(m+1,c))

def allstates(k):
    ss=[start(k)];seen=set(ss)
    for st in ss:
        for x in range(1,k+1):
            ns=step(st,x)
            if ns is not None and ns not in seen:seen.add(ns);ss.append(ns)
    assert len(ss)+1==1+sum((k-1-j)*comb(2*j,j)//(j+1) for j in range(1,k-1))
    for m,c,f in ss:
        w=witness(m,c,f)
        if c<k:w=[c-2,c,c-1]+w
        st=start(k)
        for x in w:st=step(st,x)
        assert st==(m,c,f)==direct(w,k),(k,m,c,f,w,st)
        assert not any(a<x<b<y for a,b,x,y in combinations(w,4))
    return ss

def distinguish(u,v):
    m,c,f=u;n,d,g=v
    if c!=d:return [min(c,d)+1]
    for t in range(1,c):
        a=f[t-m-1] if m<t else c;b=g[t-n-1] if n<t else c
        if a!=b:return [t,min(a,b)+1]
    assert m!=n
    t=min(m,n)+1
    return [t+1,t,t+2]

def accepts(s,w):
    for x in w:s=step(s,x)
    return s is not None

if __name__=='__main__':
    pairs=words=0
    for k in range(4,11):
        ss=allstates(k)
        if k<=8:
            for a,b in combinations(ss,2):
                w=distinguish(a,b);assert accepts(a,w)!=accepts(b,w),(a,b,w)
                pairs+=1
        print(k,len(ss)+1,flush=True)
    for k in range(4,6):
        for n in range(8):
            for w in product(range(1,k+1),repeat=n):
                s=start(k)
                for x in w:s=step(s,x)
                ok=not any(a<x<b<y for a,b,x,y in combinations(w,4))
                assert (s is not None)==ok
                if ok:assert s==direct(w,k),(w,s,direct(w,k))
                words+=1
    print('PASS',pairs,'explicit distinguishing suffixes;',words,'literal words')
