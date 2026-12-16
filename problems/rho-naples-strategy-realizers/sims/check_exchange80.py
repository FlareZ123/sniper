#!/usr/bin/env python3
"""Literal independent parking and the canonical support/exchange criterion.
Zero-based street. No external dependencies. Run as python check_exchange80.py [nmax].
"""
from itertools import product
import sys


def literal(a,r):
    n=len(a); H=set(range(n)); out=[]
    for x,k in zip(a,r):
        y=next((v for v in range(x,max(-1,x-k-1),-1) if v in H),None)
        if y is None: y=next((v for v in range(x+1,n) if v in H),None)
        if y is None: return None
        H.remove(y); out.append(y)
    return tuple(out)


def outcomes(a):
    n=len(a)
    def rec(i,H,p):
        if i==n:
            yield p; return
        x=a[i]
        if x in H:
            yield from rec(i+1,H-{x},p+(x,)); return
        L=[v for v in H if v<x]; R=[v for v in H if v>x]
        if L:
            y=max(L); yield from rec(i+1,H-{y},p+(y,))
        if R:
            y=min(R); yield from rec(i+1,H-{y},p+(y,))
    yield from rec(0,set(range(n)),())


def budget(a,p): return tuple(max(0,x-y) for x,y in zip(a,p))


def support_run(a,S):
    n=len(a);r=tuple(i if i in S else 0 for i in range(n));p=literal(a,r)
    if p is None or {i for i in range(n) if p[i]<a[i]}!=S: return None
    return p


def next_greater(p):
    n=len(p); tau=[0]*n
    for i,v in enumerate(p): tau[v]=i
    z=[None]*n;stack=[]
    for v in reversed(range(n)):
        while stack and tau[stack[-1]]<tau[v]: stack.pop()
        if stack:z[v]=stack[-1]
        stack.append(v)
    return z


def earlier(a,x,q):
    return (x<=a and (q>a or q<x)) or (x>a and q>a and x<q)


def exchange_fails(a,p,k,z=None):
    assert p[k]<a[k]
    if z is None:z=next_greater(p)
    x,y=p[k],z[p[k]]
    if y is None:return True
    for j in range(k+1,len(p)):
        q=p[j]; b=min(a[j],q)
        assert x<y
        if q==y:
            if x>=b:return False
            y=z[y]
            if y is None:return True
        elif x>=b and earlier(a[j],x,q):
            x=q
    raise AssertionError('unmerged discrepancy after full parking')


def check(N):
    words=traces=decrements=small_literals=0
    for n in range(1,N+1):
        mc=mm=0
        for a in product(range(n),repeat=n):
            words+=1; C={}; M=[]
            for p in outcomes(a):
                traces+=1;c=budget(a,p); S=frozenset(i for i,v in enumerate(c) if v)
                assert S not in C and support_run(a,S)==p
                C[S]=c;assert literal(a,c)==p
                z=next_greater(p)
                for j,q in enumerate(p):
                    assert z[q]==min((v for v in p[j+1:] if v>q),default=None)
                failures=[]
                for k in S:
                    r=list(c);r[k]-=1
                    f=exchange_fails(a,p,k,z)
                    assert f==(literal(a,r) is None)
                    decrements+=1;failures.append(f)
                if all(failures):M.append(c)
            assert set(M)=={c for c in C.values() if not any(d!=c and all(x<=y for x,y in zip(d,c)) for d in C.values())}
            if n<=4:
                for r in product(*(range(i+1) for i in range(n))):
                    assert (literal(a,r) is not None)==any(all(x<=y for x,y in zip(c,r)) for c in M)
                    small_literals+=1
            mc=max(mc,len(C));mm=max(mm,len(M))
        print(n,mc,mm,flush=True)
    a=(1,1,3,3)
    assert set(budget(a,p) for p in outcomes(a) if all(exchange_fails(a,p,k) for k in range(4) if p[k]<a[k]))=={(0,0,0,3),(0,1,0,1)}
    print('PASS',words,'words',traces,'traces',decrements,'decrements',small_literals,'literal strategy tests')

if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 6)
