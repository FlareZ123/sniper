#!/usr/bin/env python3
"""Independent exact enumeration of explicit finite semidirect groups.
Representation: (matrix entries M, translation x, translation y, scalar l).
For small families, enumerate all elements and conjugacy classes by generator BFS,
not using the centralizer formula to calculate the classes.
"""
from collections import Counter, deque
from itertools import product
from math import gcd, lcm
from functools import reduce


def rank(M, a, b, p):
    z=[list(M[i*b:(i+1)*b]) for i in range(a)]
    r=0
    for j in range(b):
        i=next((i for i in range(r,a) if z[i][j]%p),None)
        if i is None: continue
        z[r],z[i]=z[i],z[r]
        v=pow(z[r][j],-1,p)
        z[r]=[(v*t)%p for t in z[r]]
        for i in range(r+1,a):
            v=z[i][j]
            z[i]=[(u-v*t)%p for u,t in zip(z[i],z[r])]
        r+=1
        if r==a:break
    return r


def run(p,a,b,scalars):
    d=len(scalars)
    Z=(0,)*(a*b+a+b)
    e=Z+(1,)
    def mul(g,h):
        M,x,y,l=g[:a*b],g[a*b:a*b+a],g[a*b+a:-1],g[-1]
        N,u,v,k=h[:a*b],h[a*b:a*b+a],h[a*b+a:-1],h[-1]
        return tuple((m+n)%p for m,n in zip(M,N))+tuple((x[i]+l*(u[i]+sum(M[i*b+j]*v[j] for j in range(b))))%p for i in range(a))+tuple((y[j]+l*v[j])%p for j in range(b))+((l*k)%p,)
    def inv(g):
        M,x,y,l=g[:a*b],g[a*b:a*b+a],g[a*b+a:-1],g[-1]
        li=pow(l,-1,p)
        return tuple(-m%p for m in M)+tuple(li*(-x[i]+sum(M[i*b+j]*y[j] for j in range(b)))%p for i in range(a))+tuple(-li*t%p for t in y)+(li,)
    gens=[]
    for i in range(len(Z)):
        v=list(Z);v[i]=1;gens.append(tuple(v)+(1,))
    for l in scalars:
        if l!=1:gens.append(Z+(l,))
    invgens=[inv(g) for g in gens]
    allg=set(product(range(p),repeat=len(Z)))
    unseen={v+(l,) for v in allg for l in scalars}
    order=len(unseen)
    assert order==d*p**(a*b+a+b)
    counts=Counter();seen_count=0;centralizer_gcd=0;lc=1
    while unseen:
        x=unseen.pop();q=deque([x]);cl={x}
        while q:
            y=q.popleft()
            for g,gi in zip(gens,invgens):
                z=mul(mul(g,y),gi)
                if z not in cl:
                    cl.add(z);q.append(z)
        unseen.difference_update(cl)
        c=len(cl);counts[c]+=1;seen_count+=c
        assert order%c==0
        centralizer_gcd=gcd(centralizer_gcd,order//c);lc=lcm(lc,c)
        # Compare actual class size for every representative with rank prediction.
        M=x[:a*b];v=x[a*b:a*b+a];w=x[a*b+a:-1];l=x[-1]
        if l!=1: predicted=p**(a+b)
        elif any(w):predicted=d*p**a
        else:
            r=rank(M,a,b,p)
            # append v as final column
            extended=tuple(t for i in range(a) for t in M[i*b:(i+1)*b]+(v[i],))
            predicted=p**r*(1 if rank(extended,a,b+1,p)==r else d)
        assert c==predicted,(p,a,b,x,c,predicted)
    assert seen_count==order
    assert counts[1]==1,counts
    assert max(counts)==p**(a+b)
    assert centralizer_gcd==p**(a*b)
    assert lc==d*p**(a+b)
    print(f'p={p} a={a} b={b} d={d} order={order} classes={sum(counts.values())} B={max(counts)} D={centralizer_gcd} lc={lc} sizes={dict(sorted(counts.items()))}')
    return order,sum(counts.values())

if __name__=='__main__':
    results=[run(p,a,b,scalars) for p,a,b,scalars in [(3,1,1,[1,2]),(3,1,2,[1,2]),(3,2,1,[1,2]),(3,2,2,[1,2]),(5,1,1,[1,4]),(7,1,1,[1,2,4]),(7,1,2,[1,2,4])]]
    print('PASS:',len(results),'groups;',sum(x for x,y in results),'elements;',sum(y for x,y in results),'conjugacy classes')
