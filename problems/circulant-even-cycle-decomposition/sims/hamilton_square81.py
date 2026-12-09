#!/usr/bin/env python3
"""Construct the four-vertex exceptional class in connected odd quartic circulants.
Pure Python; literal edge-coloring verification, no solver dependencies.
"""
from collections import defaultdict
from itertools import combinations
from math import gcd
from random import Random


def edge(x,y):
    return (min(x,y),max(x,y))


def factor(n,s):
    return {edge(v,(v+s)%n) for v in range(n)}


def adjacency(n,E):
    adj=[[] for _ in range(n)]
    for x,y in E:
        adj[x].append(y); adj[y].append(x)
    return adj


def directed_hamilton(n,E):
    adj=adjacency(n,E)
    assert all(len(a)==2 for a in adj)
    x=0; prev=-1; D=set()
    while True:
        y=adj[x][0] if adj[x][0]!=prev else adj[x][1]
        D.add((x,y)); prev,x=x,y
        if x==0:break
        assert len(D)<n
    assert len(D)==n
    return D


def square(n,a,b,x):
    u=x; v=(x+a)%n; w=(x+b)%n; z=(x+a+b)%n
    assert len({u,v,w,z})==4
    return {edge(u,v),edge(w,z)}, {edge(u,w),edge(v,z)}


def switch(A,B,EA,EB):
    assert EA<=A and EB<=B
    A.difference_update(EA); A.update(EB)
    B.difference_update(EB); B.update(EA)


def hamilton_square(n,a,b):
    assert n%2==1 and n>=7 and gcd(n,gcd(a,b))==1
    assert a%n and b%n and a%n not in {b%n,-b%n}
    p,q=gcd(n,a),gcd(n,b)
    if p==q==1:
        t=(pow(a,-1,n)*b)%n
        if min(t,n-t)==2:
            a,b=b,a
            t=(pow(a,-1,n)*b)%n
        if t>n//2:b=-b; t=n-t
        assert 3<=t<=n//2
        A,B=factor(n,a),factor(n,b)
        switch(A,B,*square(n,a,b,0))
        Q= square(n,a,b,2*a%n)
        assert Q[0]<=A and Q[1]<=B
        DA=directed_hamilton(n,A)
        x=2*a%n; y=(x+b)%n
        assert ((x,(x+a)%n) in DA)!=((y,(y+a)%n) in DA)
    else:
        if p>q:a,b=b,a; p,q=q,p
        A,B=factor(n,a),factor(n,b)
        for i in range(p-1):
            switch(A,B,*square(n,a,b,i*(a+b)%n))
        for c in range(p-1,q-1):
            DA=directed_hamilton(n,A)
            found=False
            for j in range(n//q):
                x=(c*a+j*b)%n; y=(x+b)%n
                EA,EB=square(n,a,b,x)
                if not EA<=A or not EB<=B:continue
                if ((x,(x+a)%n) in DA)==((y,(y+a)%n) in DA):
                    switch(A,B,EA,EB); Q=(EB,EA); found=True;break
            assert found,(n,a,b,c)
        directed_hamilton(n,A)
    directed_hamilton(n,B)
    assert A.isdisjoint(B) and len(A)==len(B)==n
    assert A|B==factor(n,a)|factor(n,b)
    return A,B,Q


def paths(n,E,cut):
    adj=adjacency(n,E-cut)
    ends={v for v in range(n) if len(adj[v])==1}
    assert len(ends)==4 and all(len(a) in (1,2) for a in adj)
    out=[]
    while ends:
        x=min(ends); seq=[x]; prev=-1
        while True:
            ys=[y for y in adj[x] if y!=prev]
            if not ys:break
            assert len(ys)==1
            y=ys[0]; seq.append(y);prev,x=x,y
            assert len(seq)<=n
        ends.remove(seq[0]);ends.remove(seq[-1]);out.append(seq)
    assert len(out)==2 and sum(len(s) for s in out)==n
    return out


def decompose(n,a,b):
    A,B,(EA,EB)=hamilton_square(n,a,b)
    P,Q=paths(n,A,EA),paths(n,B,EB)
    eq=defaultdict(list)
    for s in P+Q:
        x,y=s[0],s[-1]; bit=len(s)%2
        eq[x].append((y,bit));eq[y].append((x,bit))
    assert len(eq)==4 and len({edge(x,y) for x in eq for y,_ in eq[x]})==4
    root=min(eq); bits={root:0}; todo=[root]
    while todo:
        x=todo.pop()
        for y,b in eq[x]:
            t=bits[x]^b
            if y in bits: assert bits[y]==t
            else:bits[y]=t;todo.append(y)
    assert len(bits)==4
    C=[set(),set(),EA|EB]
    for seq in P+Q:
        for i,(x,y) in enumerate(zip(seq,seq[1:])):
            C[bits[seq[0]]^1^(i%2)].add(edge(x,y))
    assert sum(map(len,C))==2*n and set.union(*C)==A|B
    assert len(C[2])==4
    for E in C:
        adj=adjacency(n,E); seen=set()
        for v in range(n):
            assert len(adj[v]) in (0,2)
            if not adj[v] or v in seen:continue
            stack=[v]; m=0
            while stack:
                x=stack.pop()
                if x not in seen:
                    seen.add(x);m+=1;stack.extend(adj[x])
            assert m>=4 and m%2==0
    return C


def shifted(n,E,t):
    return {edge((x+t)%n,(y+t)%n) for x,y in E}


def split_pair(n,a,c,b):
    H1,H2,_=hamilton_square(n,a,c)
    U={x for x in range(n) if edge(x,(x+a)%n) in H1}
    # The start set must be aperiodic; this test targets the requested offset.
    x=next(x for x in range(n) if (x in U)!=((x+b)%n in U))
    return shifted(n,H1,-x), shifted(n,H2,-x)


def four_block(n,a,b,c,d):
    assert gcd(n,gcd(a,c))==gcd(n,gcd(b,d))==1
    H=split_pair(n,a,c,b)+split_pair(n,b,d,a)
    cyc=(0,a%n,(a+b)%n,b%n)
    square_edges={edge(x,y) for x,y in zip(cyc,cyc[1:]+cyc[:1])}
    C=defaultdict(set); C[-1]=square_edges
    for E in H:
        hit=E & square_edges
        assert len(hit)==1
        x,y=next(iter(hit)); adj=adjacency(n,E-hit)
        seq=[y]; cur=y; prev=-1
        while cur!=x:
            cand=[v for v in adj[cur] if v!=prev]
            assert len(cand)==1
            nex=cand[0]; seq.append(nex);prev,cur=cur,nex
            assert len(seq)<=n
        assert len(seq)==n
        for i,(u,v) in enumerate(zip(seq,seq[1:])):
            C[x if i%2==0 else y].add(edge(u,v))
    expected=set.union(*(factor(n,s) for s in (a,b,c,d)))
    assert len(C)==5 and sum(map(len,C.values()))==4*n
    assert set.union(*C.values())==expected
    for E in C.values():
        adj=adjacency(n,E); seen=set()
        for v in range(n):
            assert len(adj[v]) in (0,2)
            if not adj[v] or v in seen:continue
            stack=[v]; m=0
            while stack:
                x=stack.pop()
                if x not in seen:
                    seen.add(x);m+=1;stack.extend(adj[x])
            assert m>=4 and m%2==0
    return C


def small_prime_packs():
    cases=[(13,6,[0,4]),(23,10,[0,5,6]),(29,14,[0,5,7,11]),
           (37,18,[0,5,7,9,13])]
    for p,m,shifts in cases:
        supports=[{0,a,p-1,a+2} for a in range(1,m-1,4)]
        supports.append({0,m-1,m,(2*m-1)%p})
        assert len(supports)==len(shifts)
        U=set()
        for V,t in zip(supports,shifts):
            W={(x+t)%p for x in V}
            assert len(W)==4 and U.isdisjoint(W)
            U.update(W)
    return len(cases)


def main():
    stats=[0,0,0]
    for n in range(7,102,2):
        for a,b in combinations(range(1,n//2+1),2):
            if gcd(n,gcd(a,b))!=1:continue
            k=int(gcd(n,a)>1)+int(gcd(n,b)>1)
            decompose(n,a,b); stats[k]+=1
    rng=Random(81)
    for _ in range(1000):
        n=2*rng.randrange(51,401)+1
        a,b=rng.sample(range(1,n//2+1),2)
        if gcd(n,gcd(a,b))!=1:continue
        k=int(gcd(n,a)>1)+int(gcd(n,b)>1)
        decompose(n,a,b);stats[k]+=1
    print('PASS literal four-support ECD:',sum(stats),'connected pairs; zero/one/two nonunit:',stats)
    blockstats=[0,0]
    for _ in range(2000):
        n=2*rng.randrange(4,301)+1
        a,b,c,d=rng.sample(range(1,n//2+1),4)
        if gcd(n,gcd(a,c))!=1 or gcd(n,gcd(b,d))!=1:continue
        four_block(n,a,b,c,d)
        blockstats[int(any(gcd(n,s)>1 for s in (a,b,c,d)))]+=1
    print('PASS four-block literal ECD:',sum(blockstats),'all-unit/mixed:',blockstats)
    print('PASS small-prime pack certificates:',small_prime_packs())

if __name__=='__main__':main()
