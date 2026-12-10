#!/usr/bin/env python3
"""Exact shifted-state and greedy-layout diagnostics; no extrapolation."""
from functools import lru_cache
from itertools import product
from collections import Counter

def profile(c):
    q=[]; x=0
    for v in c:
        x=max(0,x+v-1); q.append(x)
    return tuple(q+list(range(x-1,-1,-1))+[0])

def shifted(c):
    q=profile(c)
    o=[int(v==2 or v==1 and q[j]%2) for j,v in enumerate(c)]
    return tuple(v-z+p for v,z,p in zip(c+(0,),o+[0],[0]+o))

def moves(c):
    q=profile(c); h=max((j for j,v in enumerate(c) if v==1),default=-1)
    for j in range(max(h,0),len(c)):
        if c[j]:
            b=j
            while q[b]: b+=1
            yield j,b-j,c[:j]+(c[j]-1,)+c[j+1:]

@lru_cache(None)
def norm(c):
    for j,d,z in reversed(list(moves(c))):
        if d<2:
            if c[j]==2:
                assert d==1
                z=z[:j]+(0,)+z[j+1:]
            return norm(z)
    return c

@lru_cache(None)
def literal(c):
    if not any(c): return frozenset([()])
    out=set()
    a=shifted(c); q=profile(c); r=profile(a)
    for j,d,z in moves(c):
        s=j+d%2; ell=d-d%2
        aa=a[:s]+(a[s]-1,)+a[s+1:]
        assert aa==shifted(z)
        assert all(r[k]>0 for k in range(s,s+ell)) and r[s+ell]==0
        for tail in literal(z): out.add(((j,d),)+tail if d>=2 else tail)
    return frozenset(out)

@lru_cache(None)
def quotient(c):
    c=norm(c)
    if not any(c): return frozenset([()])
    out=set()
    for j,d,z in moves(c):
        assert d>=2
        for tail in quotient(z): out.add(((j,d),)+tail)
    return frozenset(out)

def check_spine(c,w):
    n=len(c); c=norm(c)
    @lru_cache(None)
    def f(c,i):
        if i==len(w): return int(not any(c))
        return sum(f(norm(z),i+1) for j,d,z in moves(c) if d==w[i])
    total=f(c,0); branches=[]; i=0
    while i<len(w) and profile(c)[n-1]>1:
        ext=[]
        for j,d,z in moves(c):
            if d!=w[i]: continue
            z=norm(z); count=f(z,i+1)
            if not count: continue
            if j+d>n: ext.append(z)
            else: branches.append((i,j,count))
        if not ext: break
        assert len(ext)==1
        c=ext[0]; i+=1
    return total,branches

if __name__=='__main__':
    states=layouts=0
    for n in range(1,7):
        for c in product(range(3),repeat=n):
            a=shifted(c); q=profile(c); o=[int(v==2 or v==1 and q[j]%2) for j,v in enumerate(c)]+[0]*2
            r=profile(a)
            assert all(x in (0,1,2) for x in a)
            assert all(r[j]==q[j]-o[j] for j in range(n+1))
            p=literal(c); assert p==quotient(c),(c,p,quotient(c))
            E=max(0,q[n-1]-1)
            R=[0]+list(r)
            U=sum(b-a==1 for a,b in zip(R,R[1:]))
            D=sum(R[j+1]-R[j]==-1 for j in range(n+1))
            for h in p:
                z=norm(c); F=0; m=0
                for j,d in h:
                    s=j+d%2; rr=[0]+list(profile(shifted(z)))
                    F+=rr[s+1]==rr[s]
                    m+=j+d<=n
                    zz=next(zz for jj,dd,zz in moves(z) if (jj,dd)==(j,d))
                    z=norm(zz)
                assert m==D+F and len(h)==U+F and len(h)-m==E
            states+=1; layouts+=len(p)
    print('PASS literal/quotient/shifted conservation',states,layouts)
    c=(2,2,0,2,0,2,0,0,2,2,0,2,0,0,2,2,0,2,0,0,2,2,0,2,0,0,2,2,2)
    w=(5,2,5,7,2,5,2)
    total,branches=check_spine(c,w)
    assert total==36 and len(branches)==6
    assert branches==[(0,8,6),(0,14,6),(0,20,6),(1,11,4),(1,17,4),(1,23,4)]
    print('PASS spine counterexample',total,branches)
