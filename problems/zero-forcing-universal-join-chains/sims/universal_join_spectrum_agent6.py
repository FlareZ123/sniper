#!/usr/bin/env python3
"""Independent exact histograms for repeated universal joins (networkx atlas)."""
from collections import Counter
import networkx as nx


def neighbors(n,edges):
    a=[0]*n
    for u,v in edges:
        a[u]|=1<<v
        a[v]|=1<<u
    return a


def closures(a):
    n=len(a)
    allmask=(1<<n)-1
    cl=[0]*(1<<n)
    for s in range(allmask,-1,-1):
        w=allmask^s
        for i,row in enumerate(a):
            if not (s>>i&1):continue
            q=row&w
            if q and not q&(q-1):
                cl[s]=cl[s|q]
                break
        else:cl[s]=s
    return cl


def minimal_hist(a):
    cl=closures(a)
    allmask=len(cl)-1
    h=Counter()
    for s,c in enumerate(cl):
        if c!=allmask:continue
        d=s
        while d:
            bit=d&-d
            if cl[s^bit]==allmask:break
            d-=bit
        else:h[s.bit_count()]+=1
    return h,cl


def join(a,t):
    n=len(a)
    allmask=(1<<(n+t))-1
    extra=allmask^((1<<n)-1)
    return [row|extra for row in a]+[allmask^(1<<(n+j)) for j in range(t)]


def types(a):
    n=len(a)
    allmask=(1<<n)-1
    cl=closures(a)
    f0=[(allmask^c).bit_count()<=1 for c in cl]
    f1=[b and any((s>>i&1) and not (row&~s) for i,row in enumerate(a)) for s,b in enumerate(f0)]
    A=Counter(); B=Counter()
    for s in range(allmask+1):
        if f0[s] and not f1[s] and not any(f0[s^(1<<i)] for i in range(n) if s>>i&1):
            A[s.bit_count()]+=1
        if f1[s] and not any(f1[s^(1<<i)] for i in range(n) if s>>i&1):
            B[s.bit_count()]+=1
    return f0,f1,A,B


def check(a,t):
    n=len(a); allmask=(1<<n)-1
    f0,f1,A,B=types(a)
    actual,cl=minimal_hist(join(a,t))
    pred=Counter({t+k:v for k,v in A.items()})
    for k,v in B.items():pred[t-1+k]+=t*v
    assert actual==pred,(a,t,actual,pred)
    for s,c in enumerate(cl):
        w=t-(s>>n).bit_count()
        base=s&allmask
        expected=f0[base] if w==0 else f1[base] if w==1 else False
        assert (c==len(cl)-1)==expected,(a,t,s,c,expected)
    return len(cl),sum(actual.values())


def main():
    cases=subsets=minsets=0
    stable=0
    for G in nx.graph_atlas_g():
        n=G.number_of_nodes()
        if not 1<=n<=7:continue
        a=neighbors(n,G.edges())
        _,_,A,B=types(a)
        offsets=set(A)|{k-1 for k in B}
        stable+=len(offsets)==1
        for t in range(1,5):
            s,k=check(a,t)
            cases+=1;subsets+=s;minsets+=k
    for t in range(1,12):
        h,_=minimal_hist(join([],t))
        assert h==({1:1} if t==1 else {t-1:t})
    print(f'PASS: {cases} nonempty atlas joins, {subsets} actual seeds, {minsets} minimal sets; {stable} pure base cone profiles. 11 empty-base complete graphs.')


if __name__=='__main__':main()
