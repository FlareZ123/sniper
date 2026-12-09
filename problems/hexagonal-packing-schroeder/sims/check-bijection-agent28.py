#!/usr/bin/env python3
"""Exact round-trip tests of the packing--Schroeder bijection.
A packing is a tuple of nonempty B groups. A B group is a tuple of cores:
(0,) = flat, (1,) = empty arch, (2,packing) = nonempty arch.
Forests are tuples of leaves ('L',colour) or internal nodes ('I',forest).
Schroeder paths are strings in H,U,D, with H of semilength one.
"""
from functools import lru_cache
from collections import Counter
from math import comb

@lru_cache(None)
def sch(n):
    if n == 0: return ('',)
    return tuple('H'+s for s in sch(n-1)) + tuple(
        'U'+p+'D'+q for i in range(n) for p in sch(i) for q in sch(n-1-i))

def arch(p,q): return 'U'+p+'D'+q

def split(s):
    assert s and s[0]=='U'
    h=0
    for i,c in enumerate(s):
        h += (c=='U')-(c=='D')
        if h==0: return s[1:i],s[i+1:]
    raise AssertionError('not an excursion')

def sf(x,y):
    if not x and not y: return ()
    if x.startswith('H'): return (('L',0),)+sf(x[1:],y)
    if not x:
        if y.startswith('H'): return (('L',3),)+sf('',y[1:])
        p,q=split(y)
        return (('L',1),)+sf(p,q)
    p,q=split(x)
    if not p: return (('L',2),)+sf(q,y)
    if not y: return (('L',3),)+sf(p,q)
    if p.startswith('H'):
        return (('I',sf('',y)),)+sf(p[1:],q)
    a,b=split(p)
    return (('I',sf(y,b)),)+sf(a,q)

def fs(f):
    if not f: return '', ''
    node,*tail=f
    x,y=fs(tuple(tail))
    typ,v=node
    if typ=='L':
        if v==0: return 'H'+x,y
        if v==1: return '',arch(x,y)
        if v==2: return arch('',x),y
        if v==3: return (arch(x,y),'') if x else ('','H'+y)
        raise AssertionError('invalid colour')
    a,b=fs(v)
    assert a or b
    if not a: return arch('H'+x,y),b
    return arch(arch(x,b),y),a

def pf(bit,p):
    assert p
    ans=[]
    for i,g in enumerate(p):
        assert g
        for j,c in enumerate(g):
            b=bit if i==j==0 else int(j==0)
            if c[0]<2: ans.append(('L',2*c[0]+b))
            else: ans.append(('I',pf(b,c[1])))
    return tuple(ans)

def fp(f):
    assert f
    groups=[]
    initial=None
    for typ,v in f:
        if typ=='L':
            k,b=divmod(v,2)
            c=(k,)
        else:
            b,p=fp(v); c=(2,p)
        if initial is None:
            initial=b; groups.append([])
        elif b: groups.append([])
        groups[-1].append(c)
    return initial,tuple(map(tuple,groups))

@lru_cache(None)
def cores(n):
    if n==1: return ((0,),(1,))
    if n>=3: return tuple((2,p) for p in pack(n-2))
    return ()

@lru_cache(None)
def groups(n):
    if n==0: return ((),)
    return tuple((c,)+t for i in range(1,n+1) for c in cores(i) for t in groups(n-i))

@lru_cache(None)
def pack(n):
    if n==0: return ((),)
    return tuple((g,)+p for i in range(1,n+1) for g in groups(i) for p in pack(n-i))

def stats(f):
    m=l=0
    for typ,v in f:
        m+=1
        if typ=='L': l+=1
        else:
            a,b=stats(v);m+=a;l+=b
    return m,l

def packstats(p):
    m=k=0
    for g in p:
        for c in g:
            m+=1
            if c[0]<2: k+=1
            else:
                mm,kk=packstats(c[1]);m+=mm;k+=kk+2
    return m,k

def main(N=7):
    total=0
    for n in range(1,N+1):
        actual=set()
        for i in range(n+1):
            for x in sch(i):
                for y in sch(n-i):
                    f=sf(x,y)
                    assert fs(f)==(x,y)
                    b,p=fp(f)
                    assert pf(b,p)==f
                    m,l=stats(f)
                    assert 2*m-l==n and packstats(p)==(m,n)
                    actual.add((b,p))
        expected={(b,p) for p in pack(n) for b in range(2)}
        assert actual==expected and len(actual)==len(sch(n+1))-len(sch(n))
        by_m=Counter(packstats(p)[0] for p in pack(n))
        for m,a in by_m.items():
            l=2*m-n
            assert a*2*m==4**l*comb(m,l)*comb(m,l-1)
        total+=len(actual)
        print(n,len(pack(n)),len(actual),dict(sorted(by_m.items())))
    print('PASS:',total,'nonempty Schroeder pairs, exact equality with independently generated packing grammar and all round trips.')

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 7)
