#!/usr/bin/env python3
"""Exact small combinatorial regression of the sparse cochain and star repair lemmas."""
from itertools import combinations as C, product
from math import comb
from collections import Counter


def graph_check(N):
    edges=list(C(range(N),2)); triples=list(C(range(N),3)); masks=[]
    for k in range(1,1<<(N-1)):
        a=k.bit_count(); cut=sum(1<<j for j,(u,v) in enumerate(edges) if (k>>u^k>>v)&1)
        masks.append((cut,a*(N-a)))
    count=0
    for mask in range(1<<len(edges)):
        G=[set() for _ in range(N)]
        E=[P for j,P in enumerate(edges) if mask>>j&1]
        for u,v in E:G[u].add(v);G[v].add(u)
        d=list(map(len,G)); m=len(E); f=Counter(); W=[]
        for a,b,c in triples:
            r=(b in G[a])+(c in G[a])+(c in G[b]);f[r]+=1
            if r==2:
                v=next(x for x in (a,b,c) if len(G[x]&{a,b,c})==2)
                x,y=sorted({a,b,c}-{v});W.append((x,v,y))
        w,t,b=f[2],f[3],f[1]+f[3]
        assert (N-2)*m==b+2*w+2*t
        c2=sum(len(G[x]&G[y])**2 for x,y in edges if y not in G[x])
        assert sum(len(G[x]&G[y]) for x,y in edges if y not in G[x])==w
        S=sum(d[x]+d[y]-2*d[v] for x,v,y in W)
        assert S==-sum((d[x]-d[y])**2 for x,y in E)
        R=sum(len(G[x]&G[y])*(d[v]-1-len(G[x]&G[y])) for x,y in E for v in (x,y))
        Jnum=sum(2 if (x in G[r])==(v in G[r])==(y in G[r]) else
                 0 if (x in G[r])==(y in G[r]) else 3
                 for x,v,y in W for r in range(N))
        assert Jnum==2*N*w+S-4*c2+2*R
        # A separate exact sign optimization formula for all small graphs.
        if N<=5:
            for k in range(1<<(N-1)):
                s=[1-2*(k>>i&1) for i in range(N)]
                field=[s[i]+sum(s[j] for j in G[i]) for i in range(N)]
                orient={(a,b): (1 if field[a]>=field[b] else -1) for a,b in E}
                def sign(a,b):return orient[a,b] if a<b else -orient[b,a]
                cost=sum((sign(v,x)!=s[y])+(sign(v,y)!=s[x]) for x,v,y in W)
                assert 2*cost==2*w-sum(abs(field[a]-field[b]) for a,b in E)
        if any(2*(mask&cut).bit_count()>size for cut,size in masks):continue
        count+=1
        assert N*m<=3*b and 2*max(d,default=0)<=N-1
        assert w+t+m<=b
        assert R<=3*(N-1)*t
        assert (sum(min(d[a],d[b]) for a,b in E))**2<=2*m**3
        assert min(2*N*w,Jnum)*180<=179*b*2*N
    print('graph census',N,'cut-minimal',count,'PASS',flush=True)


def cochain_check(n):
    T=list(C(range(n),3));Q=list(C(range(n),4));P=list(C(range(n),2))
    col=[sum(1<<j for j,q in enumerate(Q) if set(t)<=set(q)) for t in T]
    minima={};syndrome=0
    # Enumerate each cochain once by Gray code; the syndrome changes by one column.
    for i in range(1<<len(T)):
        if i:syndrome^=col[(i&-i).bit_length()-1]
        g=i^(i>>1);m=g.bit_count()
        if syndrome not in minima or minima[syndrome][0]>m:minima[syndrome]=(m,g)
    assert len(minima)==1<<comb(n-1,3)
    for syndrome,(m,g) in minima.items():
        t={T[j] for j in range(len(T)) if g>>j&1};O={Q[j] for j in range(len(Q)) if syndrome>>j&1};o=len(O)
        d={p:sum(set(p)<=set(a) for a in t) for p in P}
        dv={v:sum(v in a for a in t) for v in range(n)}
        ov={v:sum(v in a for a in O) for v in range(n)}
        op={p:sum(set(p)<=set(a) for a in O) for p in P}
        f=Counter(sum(a in t for a in C(q,3)) for q in Q)
        assert o==f[1]+f[3] and n*m<=4*o
        assert (n-3)*m==sum(i*f[i] for i in range(5))
        assert sum(comb(z,2) for z in d.values())==f[2]+3*f[3]+6*f[4]
        assert 2*(o+f[2])+o==(n-3)*m+2*o-2*f[3]-4*f[4]
        assert o>=(n-3)*m-sum(z*(z-1) for z in d.values())
        for a,b in P:
            assert 2*d[a,b]<=n-2
            assert (n+2)*d[a,b]<=2*(op[a,b]+dv[a]+dv[b])
        for v in range(n):assert (n+2)*dv[v]<=3*(ov[v]+m)
        # The degree-sensitive Frobenius estimate is checked with exact integers.
        qsum=sum(z*(z-1) for z in d.values())
        excess=2*qsum-(n-8)*m
        assert excess<=0 or excess*excess<=72*max(dv.values())*m*m
        if m:
            assert f[2]<=3*(max(d.values())-1)*m//2
    print('cochain census',n,'syndromes',len(minima),'PASS',flush=True)


def local_repair():
    # Odd/even crossing counts and row edit for all sign masks and orientations.
    def L(a,b,c,d):return (a+b-c-d,a-b+c-d,a-b-c+d)
    for signs in product((-1,1),repeat=4):
        raw=L(*signs);odd=int(signs[0]*signs[1]*signs[2]*signs[3]==-1)
        for e in product((-1,0,1),repeat=3):
            r=sum(x!=0 for x in e)
            if r%2!=odd:continue
            delta=2*(e[0]+e[1]-e[2]);plus=L(signs[0]+delta,*signs[1:]);minus=L(signs[0]-delta,*signs[1:])
            assert all(x%4==0 for x in plus+minus)
            p=tuple((x//4)%2 for x in plus);q=tuple((x//4)%2 for x in minus)
            if odd:assert sum(p)+sum(q)==3
            elif delta%8==0:assert p==q==tuple((x//4)%2 for x in raw)
            else:assert p==q==tuple(1-(x//4)%2 for x in raw)
    print('local parity and reversal PASS',flush=True)

if __name__=='__main__':
    for n in range(3,7):graph_check(n)
    for n in range(4,7):cochain_check(n)
    local_repair()
    print('ALL EXACT CHECKS PASSED')
