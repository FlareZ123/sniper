#!/usr/bin/env python3
"""Exact small cyclotomic norm certificate and structural diagnostics.
No external dependencies. The norm census is a proof premise for m=4,5;
the bounded rank and deck tests are diagnostics, not length cutoffs.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import gcd
from itertools import product, combinations


def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return p


def add(a,b):
    c = [0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i] += x
    for i,x in enumerate(b): c[i] += x
    return trim(c)


def mul(a,b):
    if not a or not b: return []
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j] += x*y
    return trim(c)


def divmonic(a,b):
    assert b and b[-1] == 1
    a = trim(a)
    q = [0]*max(0,len(a)-len(b)+1)
    for i in range(len(q)-1,-1,-1):
        c = a[i+len(b)-1]
        q[i] = c
        for j,v in enumerate(b): a[i+j] -= c*v
    return trim(q), trim(a)


def bareiss(mat):
    a = [list(row) for row in mat]
    n = len(a); sign = 1; old = 1
    if n == 0: return 1
    for k in range(n-1):
        i = next((i for i in range(k,n) if a[i][k]),None)
        if i is None: return 0
        if i != k:
            a[i],a[k] = a[k],a[i]
            sign = -sign
        p = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = a[i][j]*p-a[i][k]*a[k][j]
                assert x%old == 0
                a[i][j] = x//old
            a[i][k] = 0
        old = p
    return sign*a[-1][-1]


def norm(poly,phi):
    d = len(phi)-1
    cols=[]
    for i in range(d):
        _,r=divmonic([0]*i+poly,phi)
        cols.append(r+[0]*(d-len(r)))
    return abs(bareiss(list(zip(*cols))))


def cycle_R(m): return list(range(1,m+1))+[1]


def norms():
    # phi(e)^2 >= e/2, phi(e) even for e>=3. Thus phi<24 implies e<=968.
    orders=[e for e in range(2,969) if sum(gcd(j,e)==1 for j in range(1,e+1))<24]
    assert len(orders)==42
    cache={1:[-1,1]}
    def cyclo(e):
        if e not in cache:
            q=[-1]+[0]*(e-1)+[1]
            for j in range(1,e):
                if e%j==0:
                    q,r=divmonic(q,cyclo(j)); assert not r
            cache[e]=q
        return cache[e]
    for m,expected in [(4,[(2,1,1),(3,2,4)]),(5,[(2,1,2)])]:
        bad=[]; values=[]
        for e in orders:
            phi=cyclo(e);d=len(phi)-1
            assert d==sum(gcd(j,e)==1 for j in range(1,e+1))
            n=norm(cycle_R(m),phi)
            if n<=2**d:bad.append((e,d,n))
            else: values.append((Fraction(n,2**d),e))
        assert bad==expected,(m,bad)
        print('norm R',m,'exceptions',bad,'min strict ratio',min(values))
    assert 9**24>16*8**24


def ss(k): return [1]*k


def profile(m, lengths):
    """Columns after total weight eliminated: reflected cycle sums, then arm weights."""
    q=[1]
    for a in lengths: q=mul(q,ss(a+1))
    qm=q[:]; qm[0]-=1
    R=cycle_R(m)
    cols=[]
    for i in range(1,(m+1)//2+1):
        cols.append(mul(qm,mul(ss(i),ss(m+1-i))))
    for k,a in enumerate(lengths):
        qr=[1]
        for j,b in enumerate(lengths):
            if j!=k: qr=mul(qr,ss(b+1))
        for i in range(1,a+1):
            cols.append(add(mul(mul(R,qr),ss(i)),[-x for x in mul(ss(i),ss(a+1-i))]))
    n=max(map(len,cols))
    return [c+[0]*(n-len(c)) for c in cols]


def rank(cols,p=1000000007):
    basis={}
    for c in cols:
        v=[x%p for x in c]
        for j,u in basis.items():
            if v[j]:
                z=v[j];v=[(x-z*y)%p for x,y in zip(v,u)]
        if any(v):
            j=next(i for i,x in enumerate(v) if x); z=pow(v[j],-1,p)
            basis[j]=[x*z%p for x in v]
    return len(basis)


def rank_diagnostics():
    checked=0
    for m in range(3,13):
        for a in range(1,21):
            for b in range(a+1,31):
                cols=profile(m,[a,b]);d=len(cols)-rank(cols)
                assert d==(gcd(a+1,b+1)-1)//2,(m,a,b,d)
                checked+=1
    print('two-arm modular ranks',checked)
    checked=0
    for m in range(2,13):
        for a in range(1,41):
            cols=profile(m,[a]);d=len(cols)-rank(cols)
            assert d==int(m==2 and a%2==0),(m,a,d)
            checked+=1
    print('one-arm modular ranks',checked)


def connected_masks(p,lengths):
    n=p+sum(lengths); edges=[(i,(i+1)%p) for i in range(p)]
    j=p
    for a in lengths:
        edges.append((0,j)); edges += [(i,i+1) for i in range(j,j+a-1)]; j+=a
    adj=[0]*n
    for i,j in edges:
        adj[i]|=1<<j; adj[j]|=1<<i
    masks=[]
    for s in range(1,1<<n):
        reach=s&-s; todo=reach
        while todo:
            bit=todo&-todo; todo-=bit
            new=adj[bit.bit_length()-1]&s&~reach
            reach|=new;todo|=new
        if reach==s: masks.append((s,s.bit_count()))
    return masks


def canon(w,p):
    return min(w,w[:1]+w[1:p][::-1]+w[p:])


def predicted(w,p):
    a=len(w)-p
    if p!=3 or a%2: return {w}
    y=w[0];x=w[p]
    if x==y or any(c!=(x if j%2==0 else y) for j,c in enumerate(w[p:])) or x not in w[1:p]:
        return {w}
    v=list(w); v[0]=x;v[1+w[1:p].index(x)]=y
    v[p:]=[y if j%2==0 else x for j in range(a)]
    return {w,canon(tuple(v),p)}


def deck(w,masks,k):
    bits=[sum(1<<j for j,c in enumerate(w) if c==i) for i in range(k-1)]
    return tuple(sorted(Counter((s,)+tuple((mask&b).bit_count() for b in bits) for mask,s in masks).items()))


def first_profile(w,masks,k):
    n=len(w);bits=[sum(1<<j for j,c in enumerate(w) if c==i) for i in range(k-1)]
    return tuple(sum((mask&b).bit_count() for mask,s in masks if s==size) for b in bits for size in range(1,n+1))


def deck_diagnostics():
    cases=0; pairs=0
    for p in (3,4):
        for k,last in ((2,8),(3,5)):
            for a in range(1,last+1):
                masks=connected_masks(p,[a]); fibers=defaultdict(set)
                for w in product(range(k),repeat=p+a):
                    if w!=canon(w,p): continue
                    fibers[deck(w,masks,k)].add(w);cases+=1
                for f in fibers.values():
                    for w in f: assert f==predicted(w,p),(p,a,k,w,f,predicted(w,p))
                    pairs+=len(f)==2
    print('literal boundary lollipop decks',cases,'nontrivial pairs',pairs)


def signed_diagnostics():
    checked=0
    for p in range(5,9):
        for t in range(2,7):
            if p+t>13:continue
            # Ordered partitions of the attachment size, including repeated lengths.
            for k in range(2,t+1):
                for cuts in combinations(range(1,t),k-1):
                    lengths=tuple(b-a for a,b in zip((0,)+cuts,cuts+(t,)))
                    if tuple(sorted(lengths))!=lengths:continue
                    masks=connected_masks(p,lengths)
                    # exact first-moment incidence matrix from literal masks
                    n=p+t;inc=[[sum((mask>>j)&1 for mask,s in masks if s==size) for j in range(n)] for size in range(1,n+1)]
                    seen={}
                    for w in product((0,1),repeat=n):
                        sig=tuple(sum(x*y for x,y in zip(row,w)) for row in inc)
                        prof=(w[0],)+tuple(w[i]+w[p-i] if i!=p-i else w[i] for i in range(1,p//2+1))
                        if k==2 and lengths[0]!=lengths[1] and gcd(lengths[0]+1,lengths[1]+1)<=2:
                            prof+=w[p:]
                        assert seen.setdefault(sig,prof)==prof,(p,lengths,w)
                        checked+=1
    print('literal signed first moments',checked)


if __name__=='__main__':
    norms()
    rank_diagnostics()
    deck_diagnostics()
    signed_diagnostics()
