#!/usr/bin/env python3
"""Literal witness diagnostics for same-parity odd connected port pairs."""
import itertools
import random
from diagonal_semicircle108 import representative, cycles, canonical, connected, reduce_color


def sign(w):
    return (2*len(w)-len(cycles(representative(w))))%2


def rank(w):
    return sum((a^b)&1 for a,b in enumerate(representative(w)))//2


def paths(w, L):
    m=len(w);z=tuple(u for t in w for u in divmod(t,2));n=2*m
    for j in range(n):
        t=(j+L)%n
        a,b=(z[j],z[t]) if j%2==0 else (1-z[t],1-z[j])
        def counts(start,length):
            p=[0,0,0]
            for i in range(1,length,2):
                u,v=z[(start+i)%n],z[(start+i+1)%n]
                if u!=v:p[2]+=1
                else:p[u^(start%2)]+=1
            return tuple(p)
        yield j,a,b,counts(j,L),counts(t,n-L)


def feasible(c,d):
    n0,n1,nx=c;f=n0+n1
    return 0<=d<=f and (nx>0 or d==f or (n0>0 and n1>0 and d<=f-2))


def find_cut(w,v):
    a,b=len(w),len(v);M=a+b
    # Equal-sized red/blue sets, one odd path in each component.
    lengths=[(a,b)] if a%2 else [(a-1,b+1),(a+1,b-1)]
    for L,K in lengths:
        for j,p,q,r1,b1 in paths(w,L):
            for h,s,t,r2,b2 in paths(v,K):
                if (p,q)!=(t,s):continue
                cr=tuple(x+y for x,y in zip(r1,r2));cb=tuple(x+y for x,y in zip(b1,b2))
                fr=sum(cr[:2]);fb=sum(cb[:2]);assert fr%2==fb%2
                for d in range(fr%2,min(fr,fb)+1,2):
                    if feasible(cr,d) and feasible(cb,d):return j,L,h,K,d
    return None


def build_paths(w,v,cut):
    j,L,h,K,d=cut;a,b=len(w),len(v);M=a+b
    x=representative(w)+[2*a+t for t in representative(v)];g=[-1]*M
    R=set();RB=[];BB=[];split=[]
    for word,start,length,offset in [(w,j,L,0),(v,h,K,a)]:
        m=len(word);n=2*m;z=tuple(u for t in word for u in divmod(t,2))
        edges=[]
        for i in range(m):
            edges.extend([(2*i+z[2*i],2*i+z[2*i+1]),(2*((i+1)%m)+1-z[2*((i+1)%m)],2*i+1-z[2*i+1])])
        for e in range(length):R.add(2*offset+edges[(start+e)%n][0])
        for color,s,l in [(0,start,length),(1,(start+length)%n,n-length)]:
            nodes=[(s+t)%n for t in range(l+1)]
            if nodes[0]%2:nodes.reverse()
            assert nodes[0]%2==0 and nodes[-1]%2==1
            for i in range(1,l,2):
                out,inp=nodes[i]//2+offset,nodes[i+1]//2+offset
                g[out]=inp
                (RB if color==0 else BB).append(inp)
            if color==0:split.append((nodes[0]//2+offset,nodes[-1]//2+offset))
    (i,o),(i2,o2)=split;g[o]=i2;g[o2]=i
    assert sorted(g)==list(range(M))
    return x,g,R,RB,BB,d


def build_rankzero_full(a,b):
    # a,b even, constant raw rank-zero word and alternating raw full-cross word.
    assert a%2==b%2==0 and a>=2 and b>=2
    u,v=a//2,b//2;M=a+b
    x=representative((0,)*a)+[2*a+t for t in representative((1,)*b)]
    g=[-1]*M
    for i in range(u-1):g[i]=i+1
    g[u-1]=a+v
    for i in range(u,a-1):g[i]=i+1
    g[a-1]=a
    for j in range(1,b):
        if j!=v:g[a+j]=a+j
    g[a]=0;g[a+v]=u
    R={0,2*u+1}|{2*i+e for i in range(1,u) for e in (0,1)}|{2*(a+j)+e for j in range(1,v+1) for e in (0,1)}
    assert sorted(g)==list(range(M)) and len(R)==M
    y=[2*g[t//2]+t%2 for t in x];B=set(range(2*M))-R
    assert sorted(map(len,cycles(y,R)))==sorted(map(len,cycles(y,B)))
    lens=sorted(map(len,cycles(y)))
    assert all(lens.count(n)%2==0 for n in lens)


def literal(w,v,cut):
    x,g,R,RB,BB,d=build_paths(w,v,cut);M=len(w)+len(v);B=set(range(2*M))-R
    y=[2*g[t//2]+t%2 for t in x];h=list(range(M))
    for V,base in [(R,RB),(B,BB)]:
        assert len(V)==M
        cs=cycles(y,V);assert sum(len(c)>1 for c in cs)==1
        fixed=[c[0] for c in cs if len(c)==1]
        if d==len(fixed):continue # already one long cycle plus frozen fixed points
        for ff in itertools.combinations(fixed,d):
            vv=V-set(ff);bb=[b for b in base if b not in {f//2 for f in ff}]
            if connected(y,vv,bb):break
        else:raise AssertionError(('bad freeze',w,v,cut))
        reduce_color(y,h,vv,bb)
    gg=[h[t] for t in g];yy=[2*gg[t//2]+t%2 for t in x]
    lens=sorted(map(len,cycles(yy)))
    assert lens==[1]*(2*d)+[M-d]*2,(w,v,cut,lens)


def test_pair(w,v):
    a,b=len(w),len(v);r,q=rank(w),rank(v)
    if not (a%2==b%2 and a+b>=6 and 2<=r+q<a+b):return False
    cut=find_cut(w,v)
    if cut is not None:literal(w,v,cut)
    else:
        assert (r==0 and q==b) or (q==0 and r==a),(w,v,r,q)
        build_rankzero_full(a,b) if r==0 else build_rankzero_full(b,a)
    return True


def main():
    # The sole tiny robust-binary case not handled by long-run inequalities.
    n=0
    for z in itertools.product((0,1),repeat=8):
        if sum(z)!=4:continue
        assert any(z[j]!=z[(j+3)%8] and z[(j+1)%8]!=z[(j+2)%8] for j in range(8))
        n+=1
    print('m=4 robust words',n,'PASS',flush=True)
    words={m:[w for w in itertools.product(range(4),repeat=m) if canonical(w) and sign(w)] for m in range(1,7)}
    n=0
    for a in range(1,7):
        for b in range(a,7,2):
            for w in words[a]:
                for v in words[b]:n+=test_pair(w,v)
    print('exact same-parity connected odd-sign pairs',n,'PASS',flush=True)
    rng=random.Random(1081211);n=0
    while n<500:
        a=rng.randrange(1,30);b=rng.randrange(1+a%2,30,2) if a%2==0 else rng.randrange(1,30,2)
        if a%2!=b%2:continue
        w=tuple(rng.randrange(4) for _ in range(a));v=tuple(rng.randrange(4) for _ in range(b))
        if sign(w) and sign(v):n+=test_pair(w,v)
    print('seeded same-parity pairs',n,'PASS',flush=True)
    n=0
    for a in range(2,42,2):
        for b in range(2,42,2):build_rankzero_full(a,b);n+=1
    print('literal rankzero/full pairs',n,'PASS',flush=True)
if __name__=='__main__':main()
