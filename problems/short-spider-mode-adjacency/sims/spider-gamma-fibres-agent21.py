#!/usr/bin/env python3
"""Exact diagnostics of the gamma-positive marked interval-fiber transfer."""
from itertools import product
from math import comb
from random import Random

def gamma(f,n):
    a=(f+[0]*(n+1))[:n+1]
    assert len(f)<=n+1 and a==a[::-1], (f,n)
    out=[]
    for i in range(n//2+1):
        c=a[i];assert c>=0,(f,n,i,c);out.append(c)
        for j in range(i,n-i+1): a[j]-=c*comb(n-2*i,j-i)
    assert not any(a),(f,n)
    return out

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,t in enumerate(a): c[i]+=t
    for i,t in enumerate(b): c[i]+=t
    return c

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j]+=u*v
    return c

def padded(a,n):
    return (a+[0]*n)[:n]

def marked(p,q,n):
    p=padded(p,n+1);q=padded(q,n+1)
    assert q==p[::-1]
    a=[];b=[];s=0
    for u,v in zip(p,q):
        s+=u-v;b.append(s);a.append(u-s)
    assert b[-1]==0
    return a,b[:-1]

def transfer(v,t):
    c,d,e,f=v
    return (([0] if t==1 else (d if t==2 else add(c,d))),add(e,f),[0]+add(c,d),([0] if t==1 else [0]+(e if t==2 else add(e,f))))

def direct(n,types):
    p=[0]*(n+1);q=p[:]
    for z in range(1<<n):
        if all(t==0 or (z>>i)&((1<<(t+1))-1) not in (0,(1<<(t+1))-1) for i,t in enumerate(types)):
            (q if z&1 else p)[z.bit_count()]+=1
    return p,q

def test():
    seeds=[(1,([1],[1],[0,1],[0,1])),(2,([1],[0,1],[0,1],[0,0,1])),(1,([0],[1],[0,1],[0])),(2,([0],[0,1],[0,1],[0]))]
    for n,v in seeds:
        hist=[]
        for r in range(101):
            p=add(v[0],v[1]);q=add(v[2],v[3]);a,b=marked(p,q,n+r)
            gamma(a,n+r);gamma(b,n+r-1)
            hist.append((a,b))
            if r>=4:
                for j in range(2):
                    rhs=add(add(mul([0,1],hist[r-2][j]),mul([0,1,1],hist[r-3][j])),mul([0,0,1],hist[r-4][j]))
                    assert padded(rhs,len(hist[r][j]))==hist[r][j]
            v=transfer(v,2)
    print('seed recurrence and gamma positivity: 404 exact rows PASS',flush=True)
    cases=0
    for n in range(2,9):
        for types in product(range(3),repeat=n-2):
            for last in range(2):
                ts=types+(last,)
                v=([0],[0,1],[0,1],[0]) if last else ([1],[0,1],[0,1],[0,0,1])
                for t in reversed(types):v=transfer(v,t)
                p=padded(add(v[0],v[1]),n+1);q=padded(add(v[2],v[3]),n+1)
                assert (p,q)==direct(n,ts)
                a,b=marked(p,q,n);gamma(a,n);gamma(b,n-1);cases+=1
    print('all interval configurations through length 8:',cases,'PASS',flush=True)
    rng=Random(20261201);tested=0
    for case in range(8000):
        legs=[rng.randrange(1,6) for _ in range(rng.randrange(1,5))]
        statuses=[[rng.randrange(3) for _ in range(l)] for l in legs]
        f=[1];red=blue=[1];marked_first=False;automatic=False;m=0
        for st in statuses:
            l=len(st);diff=[i for i,c in enumerate(st) if c==1];m+=len(diff)
            local=[list(range(i,min(l,i+3))) for i in range(max(0,l-2))]
            local += [[0]] if l==1 else [[0,1],[l-2,l-1]]
            g=[0]*(len(diff)+1);p=g[:];q=g[:]
            for z in range(1<<len(diff)):
                bits=[0 if c==0 else 3 if c==2 else (1 if z>>diff.index(i)&1 else 2) for i,c in enumerate(st)]
                if any(all(bits[i]&col for i in e) for e in local for col in (1,2)):continue
                k=z.bit_count();g[k]+=1
                if st[0]==1:(q if bits[0]==1 else p)[k]+=1
            if st[0]==0:automatic=True
            if st[0]==1:marked_first=True
            f=mul(f,g);red=mul(red,q if st[0]==1 else g);blue=mul(blue,p if st[0]==1 else g)
        if not automatic:
            if not marked_first:continue
            f=[a-b-c for a,b,c in zip(padded(f,m+1),padded(red,m+1),padded(blue,m+1))]
        assert f==f[::-1] and min(f)>=0
        for i in range(m//2): assert f[i+1]*comb(m,i)>=f[i]*comb(m,i+1),(legs,statuses,f)
        tested+=1
    print('actual hub-omitted normalized-unimodal two-color fibres:',tested,'PASS',flush=True)
if __name__=='__main__':test()
