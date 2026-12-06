#!/usr/bin/env python3
"""Finite diagnostics for the analytic universal-tree cap theorem."""
from collections import Counter
from itertools import product
from math import prod


def factor(n):
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            a = 0
            while n % p == 0:
                n //= p
                a += 1
            out.append((p,a))
        p += 1
    if n > 1:
        out.append((n,1))
    return out


def divs(f):
    return sorted(prod(p**i for (p,a),i in zip(f,es))
                  for es in product(*(range(a+1) for p,a in f)))


def grid(R,k):
    x = (R-2)//k+1
    return [k]*(x-1)+[R-1-k*(x-1)]


def prefixes(w):
    s = 0
    for a in w[:-1]:
        s += a
        yield s


def force(w,t):
    s = 0
    for i,a in enumerate(w):
        if s+a == t:
            return i
        if s < t < s+a:
            w[i:i+1] = [t-s,s+a-t]
            return i
        s += a
    raise AssertionError((w,t))


def hist(w,d):
    return sum(int(s%d==0)+int((s+1)%d==0) for s in prefixes(w))


def general(R,k,f):
    w = grid(R,k)
    Q = sorted((p**i for p,b in f for i in range(1,b+1)),reverse=True)
    for q in Q:
        if q < R:
            force(w,q-1)
    used = set()
    for q in Q:
        if q < R:
            i = force(w,q-1)
            while hist(w,q) in used:
                w.insert(i+1,0)
        assert hist(w,q) not in used
        used.add(hist(w,q))
    assert len(w) <= len(grid(R,k))+len(Q)*(len(Q)+1)//2
    return w


def repaired_grid(R,k,f):
    w=grid(R,k)
    if len(f)==1:
        p,b=f[0]
        if k==3 and p==2 and b%2==0:
            force(w,R//2-1)
        if k==4 and p==2 and b>=2:
            force(w,1)
        if k==4 and p==3 and b%2==0:
            force(w,R//3-1)
    return w


def partitions(n,hi=None):
    if not n:
        yield ()
    else:
        for a in range(min(n,hi or n),0,-1):
            for tail in partitions(n-a,a):
                yield (a,)+tail


def exact_orders(p,b,parts):
    t=[p**sum(min(i,x) for x in parts) for i in range(b+1)]
    return [1]+[t[i]-t[i-1] for i in range(1,b+1)]


def check_types(R,f,w,odd):
    ds=divs(f)
    m={d:hist(w,d) for d in ds if d>1}
    seen=set()
    for parts in product(*(list(partitions(2*b+odd)) for p,b in f)):
        factors=[exact_orders(p,b,pa) for (p,b),pa in zip(f,parts)]
        bins=Counter()
        for es in product(*(range(b+1) for p,b in f)):
            d=prod(p**i for (p,b),i in zip(f,es))
            if d>1:
                bins[m[d]]+=prod(a[i] for a,i in zip(factors,es))
        signature=tuple(sorted((e,c) for e,c in bins.items() if c))
        assert signature not in seen,(R,w,parts,signature)
        seen.add(signature)
    return len(seen)


def literal_cuts(w):
    x=len(w)
    adj=[[] for _ in range(x)]
    signs=[-1]*x
    def new(s,neighbors):
        v=len(adj);adj.append(list(neighbors));signs.append(s)
        for u in neighbors:adj[u].append(v)
    for i in range(x-1):new(1,[i,i+1])
    for i,a in enumerate(w):
        for _ in range(a+2-len(adj[i])):new(1,[i])
    vals=[]
    for u in range(len(adj)):
        for v in adj[u]:
            if u>=v:continue
            stack=[u]; seen={u,v}; z=0
            while stack:
                a=stack.pop();z+=signs[a]
                for b in adj[a]:
                    if b not in seen:seen.add(b);stack.append(b)
            vals.append(z)
    return adj,signs,vals


def main():
    residue_cases=type_cases=cap_cases=literal_cases=0
    for R in range(2,501):
        f=factor(R);ds=divs(f)
        for k in range(1,13):
            w=grid(R,k)
            for d in ds[1:]:
                t=R//d
                expected=2*(t-1) if k==1 else sum((d*j)%k in (0,1) for j in range(1,t))
                assert hist(w,d)==expected,(R,k,d)
                if k==3:
                    if R%3==0:
                        val=t-1 if d%3==0 else 2*(t//3)-1
                    elif R%3==1:val=2*(t//3)
                    else:val=2*(t//3)+(t%3==2)
                    assert expected==val,(R,d)
                residue_cases+=1
            if k<=3 or k==4 and len(f)==1:
                w=repaired_grid(R,k,f)
                if R<=120:
                    for odd in (0,1):type_cases+=check_types(R,f,w,odd)
                if len(f)==1:
                    p,b=f[0]
                    assert all(hist(w,p**i)>hist(w,p**(i+1)) for i in range(1,b))
            w=general(R,k,f)
            assert all(0<=a<=k for a in w) and sum(w)==R-1
            if R<=40:
                adj,signs,vals=literal_cuts(w)
                assert len(adj)==R+2*len(w) and sum(signs)==R
                assert max(map(len,adj))<=k+2
                assert all(sum(z%d==0 for z in vals)==hist(w,d) for d in ds[1:])
                literal_cases+=1
            if R<=60 and k in (4,7,12):type_cases+=check_types(R,f,w,0)
            cap_cases+=1
    print('PASS',residue_cases,'grid/divisor formulas;',type_cases,'group signatures;',cap_cases,'general cap constructions;',literal_cases,'literal tree/cut checks')


if __name__=='__main__':main()
