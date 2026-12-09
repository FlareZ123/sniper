#!/usr/bin/env python3
"""Finite diagnostics of the factorization-forest interval and coloring lemmas.

Uses constructed valid forests, not an algorithm for Simon's theorem.  The
floating-variable rounding is exact rational arithmetic (stdlib only).
"""
from bisect import bisect_left
from collections import defaultdict, Counter
from fractions import Fraction as Q
from random import Random
import argparse


def mul(a,b):
    return tuple(b[x] for x in a)


def prod(fs,t):
    p=tuple(range(t))
    for f in fs: p=mul(p,f)
    return p


# A forest node is an int leaf or tuple of 2+ forest nodes, leaves 0..n-1.
def annotate(tree,fs,t):
    if isinstance(tree,int): return (tree,tree+1,0,fs[tree],[])
    cs=[annotate(x,fs,t) for x in tree]
    assert len(cs)>=2 and all(cs[i][1]==cs[i+1][0] for i in range(len(cs)-1))
    if len(cs)>2:
        e=cs[0][3]
        assert mul(e,e)==e and all(c[3]==e for c in cs)
    return (cs[0][0],cs[-1][1],1+max(c[2] for c in cs),prod([c[3] for c in cs],t),cs)


def balanced(a,b):
    if a+1==b:return a
    m=(a+b)//2
    return (balanced(a,m),balanced(m,b))


def intervals(fs,ls,As,tree,U,t):
    """Return one list for each node/type, and all neighbor intervals."""
    root=annotate(tree,fs,t)
    n=len(fs); assert root[:2]==(0,n)
    lists=[]; I=[[] for _ in range(n)]; ident=tuple(range(t))
    def visit(node):
        a,b,h,p,cs=node
        if not cs:return
        types={}; groups=defaultdict(list)
        for c in cs:
            x,y=c[:2]; pre=ident; B={}
            for i in range(x,y):
                B[i]=sum(1<<j for j in range(t) if As[i]>>pre[j]&1)
                pre=mul(pre,fs[i])
            suf=ident
            for i in range(y-1,x-1,-1):
                types[i]=(suf[ls[i]],B[i]); suf=mul(fs[i],suf)
        for i in range(a,b):
            if i in U:groups[types[i]].append(i)
        ids={}
        for tau,L in groups.items():
            ids[tau]=len(lists); lists.append(L)
        e=cs[0][3] if len(cs)>2 else ident
        for k,c in enumerate(cs):
            # Four ranges of sibling children: earlier remote/adjacent,
            # later adjacent/remote.  The middle transformation is e or id.
            ranges=[]
            if k>=2:ranges.append((a,cs[k-1][0],True,e))
            if k>=1:ranges.append((*cs[k-1][:2],True,ident))
            if k+1<len(cs):ranges.append((*cs[k+1][:2],False,ident))
            if k+2<len(cs):ranges.append((cs[k+2][0],b,False,e))
            for i in range(c[0],c[1]):
                ai,Bi=types[i]
                for tau,L in groups.items():
                    aj,Bj=tau
                    for x,y,left,m in ranges:
                        if (Bi>>m[aj]&1) if left else (Bj>>m[ai]&1):
                            lo,hi=bisect_left(L,x),bisect_left(L,y)
                            if lo<hi:I[i].append((ids[tau],lo,hi))
            visit(c)
    visit(root)
    return root[2],lists,I


def direct(fs,ls,As):
    n=len(fs); adj=[set() for _ in fs]
    for i in range(n):
        x=ls[i]
        for j in range(i+1,n):
            if As[j]>>x&1:adj[i].add(j);adj[j].add(i)
            x=fs[j][x]
    return adj


def null_direction(A,n):
    """A rational nonzero kernel vector for fewer than n rows."""
    A=[[Q(x) for x in r] for r in A]; piv=[]; row=0
    for col in range(n):
        j=next((j for j in range(row,len(A)) if A[j][col]),None)
        if j is None:continue
        A[row],A[j]=A[j],A[row]
        v=A[row][col]; A[row]=[x/v for x in A[row]]
        for j in range(row+1,len(A)):
            v=A[j][col]
            if v:A[j]=[x-v*y for x,y in zip(A[j],A[row])]
        piv.append(col);row+=1
        if row==len(A):break
    free=next(j for j in range(n) if j not in piv)
    z=[Q(0)]*n;z[free]=Q(1)
    for i,col in reversed(list(enumerate(piv))):z[col]=-sum(A[i][j]*z[j] for j in range(col+1,n))
    return z


def split(U,blocks,h):
    U=set(U);rows=[set(B)&U for B in blocks];x={i:Q(1,2) for i in U};F=set(U)
    while F:
        active=[B&F for B in rows if len(B&F)>h]
        assert len(active)<len(F)
        if not active:
            for i in F:x[i]=Q(0)
            break
        cols=sorted(F)[:len(active)+1]
        z=null_direction([[i in B for i in cols] for B in active],len(cols))
        eps=min((1-x[i])/v if v>0 else -x[i]/v for i,v in zip(cols,z) if v)
        assert eps>0
        for i,v in zip(cols,z):x[i]+=eps*v
        F={i for i in F if 0<x[i]<1}
    X={i for i in U if x[i]==1};Y=U-X
    assert all(abs(len(B&X)-len(B&Y))<=2*h for B in rows)
    return X,Y


def rainbow(U,blocks,h,k):
    q=1
    while q<k:q*=2
    B=(2*h+1)*q-2*h
    assert all(len(b)==B for b in blocks)
    assert max(Counter(v for b in blocks for v in b).values(),default=0)<=h
    parts=[set(U)]
    while len(parts)<q:
        parts=[s for p in parts for s in split(p,blocks,h)]
    colors={v:i%k for i,P in enumerate(parts) for v in P}
    assert all({colors[v] for v in b}==set(range(k)) for b in blocks)
    return colors,B


def check(fs,ls,As,tree,U,t,k,do_color=True):
    h,L,I=intervals(fs,ls,As,tree,U,t)
    adj=direct(fs,ls,As)
    T=t*2**t
    for v,ints in enumerate(I):
        assert len(ints)<=4*T*h
        seen=set()
        for j,a,b in ints:
            s=set(L[j][a:b]);assert not seen&s;seen|=s
        assert seen==adj[v]&U
    assert max(Counter(v for l in L for v in l).values(),default=0)<=h
    if not do_color:return 0,0
    q=1
    while q<k:q*=2
    B=(2*h+1)*q-2*h
    blocks=[l[j:j+B] for l in L for j in range(0,len(l)-B+1,B)]
    colors,B2=rainbow(U,blocks,h,k);assert B==B2
    good=0
    for v,ints in enumerate(I):
        if any(b-a>=2*B-1 for _,a,b in ints):
            assert {colors[u] for u in adj[v]&U}==set(range(k));good+=1
        if len(adj[v]&U)>4*T*h*(2*B-2):
            assert {colors[u] for u in adj[v]&U}==set(range(k))
    return len(blocks),good


def main():
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=403710);p.add_argument('--cases',type=int,default=400);args=p.parse_args()
    r=Random(args.seed); total_blocks=total_good=0
    for case in range(args.cases):
        t=r.randrange(1,5); mode=case%3
        if mode==0:
            n=r.randrange(2,70);fs=[tuple(r.randrange(t) for _ in range(t)) for _ in range(n)];tree=balanced(0,n)
        elif mode==1:
            n=r.randrange(3,100);ident=tuple(range(t)); e=tuple([r.randrange(t)]*t) if r.randrange(2) else ident;fs=[e]*n;tree=tuple(range(n))
        else:
            n=0; fs=[];children=[];e=tuple([r.randrange(t)]*t)
            for _ in range(r.randrange(3,14)):
                m=r.randrange(1,7);fs.extend(tuple(r.randrange(t) for _ in range(t)) for _ in range(m-1));fs.append(e);children.append(balanced(n,n+m));n+=m
            tree=tuple(children)
        ls=[r.randrange(t) for _ in fs];As=[r.randrange(1<<t) for _ in fs]
        U={i for i in range(n) if r.randrange(4)};k=r.randrange(2,5)
        b,g=check(fs,ls,As,tree,U,t,k);total_blocks+=b;total_good+=g
    # Nonvacuous high-degree tests: complete and complete bipartite graphs,
    # and many idempotent siblings with nontrivial entry/exit transformations.
    for t,n,k,mode in [(1,350,4,0),(2,700,3,1),(3,900,2,2)]:
        ident=tuple(range(t));fs=[ident]*n;ls=[i%t for i in range(n)];As=[((1<<t)-1) ^ (1<<ls[i]) if mode else (1<<t)-1 for i in range(n)]
        U=set(range(n));b,g=check(fs,ls,As,tuple(range(n)),U,t,k);total_blocks+=b;total_good+=g
    print(f'PASS {args.cases+3} cases; {total_blocks} full blocks; {total_good} nonvacuous large-interval neighborhoods; seed={args.seed}')

if __name__=='__main__':main()
