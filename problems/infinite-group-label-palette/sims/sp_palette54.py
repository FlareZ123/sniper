#!/usr/bin/env python3
"""Exact finite closure and constructive elimination for width-two palettes.
Only the Python standard library is needed. Literal tables are in the adjacent
sp_palette54_tables.txt. No discovery, SAT solver, or bounded graph assumption.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import product
from pathlib import Path
from random import Random
import sys


def bits(mask):
    while mask:
        k = mask & -mask
        yield k.bit_length() - 1
        mask ^= k


def sub(A, B):
    return len(A) == len(B) and all(a & ~b == 0 for a,b in zip(A,B))


def load_tables():
    data = {}
    for line in Path(__file__).with_name('sp_palette54_tables.txt').read_text().splitlines():
        if line in ('klein','cyclic','signed'):
            name=line;data[name]={}
        elif line in ('R','B','N','P'):
            kind=line;data[name][kind]=[]
        elif line.strip():
            data[name][kind].append(tuple(int(x,16) for x in line.split()))
    return data


class Model:
    # signed indices 0,...,4 encode -2,...,2, both for target and contribution.
    # group indices 0,...,3 encode C2^2 or C4. None means clipped away.
    def __init__(self,name):
        self.name=name;self.q=5 if name=='signed' else 4
        self.zero=2 if name=='signed' else 0
        self.labels=(1,2,3)
        q=self.q
        self.add=tuple(tuple(self.plus(a,b) for b in range(q)) for a in range(q))
        self.minus2=tuple(tuple(self.residual(w,b,0,False) for b in range(q)) for w in range(q))
        self.minus3=tuple(tuple(tuple(self.residual(w,b,c,True) for c in range(q)) for b in range(q)) for w in range(q))
        self.D=tuple(sum(1<<(q*x+x) for x in self.labels) if self.proper(w,t) else 0 for w,t in product(range(q),repeat=2))
        self.L=(1<<self.zero,)*q
    def proper(self,w,t):
        return (w-t)%3!=0 if self.name=='signed' else w!=t
    def plus(self,a,b):
        if self.name=='klein':return a^b
        if self.name=='cyclic':return (a+b)%4
        v=a+b-2
        return v if 0<=v<5 else None
    def residual(self,w,b,c,three):
        # w=b+(c if three)+d in the actual group or integers, NOT clipping intermediates.
        if self.name=='klein':return w^b^(c if three else 0)
        if self.name=='cyclic':return (w-b-(c if three else 0))%4
        v=w+2-b if not three else w+4-b-c
        return v if 0<=v<5 else None
    @lru_cache(None)
    def pairs(self,m):return tuple(divmod(i,self.q) for i in bits(m))
    @lru_cache(None)
    def joinrow(self,A,B,C,z):
        m=0;q=self.q
        for a,b in self.pairs(A):
            for c,d in self.pairs(B):
                k=self.minus3[z][b][c]
                if k is not None and C>>k&1:m|=1<<(q*a+d)
        return m
    def series(self,A,B,C):
        q=self.q;out=[]
        for w,t in product(range(q),repeat=2):
            m=0
            for z in range(q):m|=self.joinrow(A[q*w+z],B[q*z+t],C[z],z)
            out.append(m)
        return tuple(out)
    @lru_cache(None)
    def parrow(self,A,B):
        q=self.q;m=0
        for a,b in self.pairs(A):
            for c,d in self.pairs(B):
                x,y=self.add[a][c],self.add[b][d]
                if x is not None and y is not None:m|=1<<(q*x+y)
        return m
    def parallel(self,A,B):return tuple(self.parrow(a,b) for a,b in zip(A,B))
    @lru_cache(None)
    def close_row(self,A,C,t):
        m=0
        for a,b in self.pairs(A):
            k=self.minus2[t][b]
            if k is not None and C>>k&1:m|=1<<a
        return m
    def close(self,A,C):
        q=self.q;out=[]
        for w in range(q):
            m=0
            for t in range(q):m|=self.close_row(A[q*w+t],C[t],t)
            out.append(m)
        return tuple(out)
    @lru_cache(None)
    def sumrow(self,A,B):
        m=0
        for a,b in product(bits(A),bits(B)):
            x=self.add[a][b]
            if x is not None:m|=1<<x
        return m
    def combine(self,A,B):return tuple(self.sumrow(a,b) for a,b in zip(A,B))
    def reverse(self,A):
        q=self.q
        return tuple(sum(1<<(q*b+a) for a,b in self.pairs(A[q*t+w])) for w,t in product(range(q),repeat=2))
    def accept(self,A):return any(A[w]>>w&1 for w in range(self.q))
    def real(self,x):return x-2 if self.name=='signed' else x


def verify(M,tab):
    q=M.q;R,B,N,P=(tab[k] for k in ('R','B','N','P'));D=M.D
    roots=[[R[0]],[R[1]],R[2:]];blocks=[[B[0]],B[1:]]
    def cover(ts,x):return any(sub(t,x) for t in ts)
    assert R[0]==M.L and R[1]==B[0] and M.close(D,R[0])==B[0]
    assert all(len(t)==q and all(0<=m<1<<q for m in t) for t in R+B)
    assert all(len(t)==q*q and all(0<=m<1<<(q*q) for m in t) for t in N+P)
    assert M.reverse(D)==D
    assert all(cover(N,M.reverse(t)) for t in N)
    assert all(cover(P,M.reverse(t)) for t in P)
    alln=[D]+N+P
    tests=[('series',len(alln)**2*len(R),all(cover(N,M.series(a,b,c)) for a,b,c in product(alln,alln,R))),
           ('N+N',len(N)**2,all(cover(N,M.parallel(a,b)) for a,b in product(N,N))),
           ('D+N',len(N),all(cover(P,M.parallel(D,a)) for a in N)),
           ('P+N',len(P)*len(N),all(cover(P,M.parallel(a,b)) for a,b in product(P,N))),
           ('close',len(N+P)*len(R)+len(R)-1,all(cover(B[1:],M.close(a,c)) for a,c in product(N+P,R)) and all(cover(B[1:],M.close(D,c)) for c in R[1:])),
           ('root',len(R)*len(B),all(cover(roots[min(2,i+j+1)],M.combine(a,b)) for i,j in product(range(3),range(2)) for a,b in product(roots[i],blocks[j]))),
           ('accept',len(R)-2,all(M.accept(c) for c in R[2:]))]
    assert all(ok for _,_,ok in tests),tests
    print(M.name, 'R/B/N/P',tuple(map(len,(R,B,N,P))),';',', '.join(f'{k}={n}' for k,n,_ in tests), 'reverse=',len(N)+len(P),'PASS',flush=True)


@dataclass
class Node:
    kind:str
    table:tuple
    args:tuple=()


def oriented(M,node,u,v):
    return node if u<v else Node('rev',M.reverse(node.table),(node,))


def solve(M,n,edges):
    """Construct an exact clipped witness via degree<=2 elimination; raises on unsupported input."""
    q=M.q;adj=[{} for _ in range(n)]
    roots=[Node('leaf',M.L) for _ in range(n)]
    active=set(range(n));todo=list(range(n));done=[]
    for u,v in edges:
        u,v=sorted((u,v));assert u!=v and v not in adj[u]
        x=Node('edge',M.D,(u,v));adj[u][v]=adj[v][u]=x
    def remove(u,v):del adj[u][v];del adj[v][u]
    while active:
        assert todo,'not a width-two reduction'
        x=todo.pop()
        if x not in active or len(adj[x])>2:continue
        nb=sorted(adj[x]);active.remove(x)
        if not nb:done.append(roots[x]);continue
        if len(nb)==1:
            u=nb[0];A=oriented(M,adj[x][u],u,x);C=roots[x];R=roots[u]
            b=Node('close',M.close(A.table,C.table),(A,C))
            roots[u]=Node('sum',M.combine(R.table,b.table),(R,b));remove(x,u);todo.append(u)
        else:
            u,v=nb;A=oriented(M,adj[x][u],u,x);B=oriented(M,adj[x][v],x,v);C=roots[x]
            h=Node('series',M.series(A.table,B.table,C.table),(A,B,C));remove(x,u);remove(x,v)
            if v in adj[u]:
                old=adj[u][v];h=Node('parallel',M.parallel(old.table,h.table),(old,h))
            adj[u][v]=adj[v][u]=h;todo.extend((u,v))
    labels={};stack=[]
    for root in done:
        w=next(w for w in range(q) if root.table[w]>>w&1);stack.append((root,w,w))
    while stack:
        node,*st=stack.pop();kind=node.kind;args=node.args
        if kind=='leaf':
            w,c=st;assert c==M.zero
        elif kind=='sum':
            w,c=st;A,B=args
            a,b=next((a,b) for a,b in product(bits(A.table[w]),bits(B.table[w])) if M.add[a][b]==c)
            stack.extend(((A,w,a),(B,w,b)))
        elif kind=='close':
            w,a=st;A,C=args
            t,b,k=next((t,b,k) for t in range(q) for aa,b in M.pairs(A.table[q*w+t]) if aa==a for k in bits(C.table[t]) if k==M.minus2[t][b])
            stack.extend(((A,w,t,a,b),(C,t,k)))
        elif kind=='edge':
            w,t,a,b=st;assert a==b and a in M.labels and M.proper(w,t);assert args not in labels;labels[args]=a
        elif kind=='rev':
            w,t,a,b=st;stack.append((args[0],t,w,b,a))
        elif kind=='series':
            w,t,a,d=st;A,B,C=args
            z,b,c,k=next((z,b,c,k) for z in range(q) for aa,b in M.pairs(A.table[q*w+z]) if aa==a for c,dd in M.pairs(B.table[q*z+t]) if dd==d for k in bits(C.table[z]) if k==M.minus3[z][b][c])
            stack.extend(((A,w,z,a,b),(B,z,t,c,d),(C,z,k)))
        elif kind=='parallel':
            w,t,a,b=st;A,B=args
            x,y,z,k=next((x,y,z,k) for x,y in M.pairs(A.table[q*w+t]) for z,k in M.pairs(B.table[q*w+t]) if M.add[x][z]==a and M.add[y][k]==b)
            stack.extend(((A,w,t,x,y),(B,w,t,z,k)))
        else:raise AssertionError(kind)
    assert len(labels)==len(edges)
    sums=[0]*n
    for (u,v),x in labels.items():
        if M.name=='klein':sums[u]^=x;sums[v]^=x
        elif M.name=='cyclic':sums[u]=(sums[u]+x)%4;sums[v]=(sums[v]+x)%4
        else:sums[u]+=x-2;sums[v]+=x-2
    for u,v in labels:
        if M.name=='signed':assert -2<=sums[u]<=2 and -2<=sums[v]<=2 and abs(sums[u]-sums[v]) in (1,2,4)
        else:assert sums[u]!=sums[v]
    return labels


def graph_diagnostic(M):
    rng=Random(54);graphs=0;edges_checked=0
    for n in range(3,53):
        for _ in range(20):
            E=[(0,1)]
            for v in range(2,n):
                u,w=rng.choice(E);E.extend([(u,v),(w,v)])
            # Keep a spanning tree, then independently retain extra edges.
            A=[[] for _ in range(n)]
            for u,v in E:A[u].append(v);A[v].append(u)
            seen={0};stack=[0];T=set()
            while stack:
                u=stack.pop()
                for v in A[u]:
                    if v not in seen:seen.add(v);stack.append(v);T.add(tuple(sorted((u,v))))
            E=[e for e in E if e in T or rng.randrange(3)!=0]
            solve(M,n,E);graphs+=1;edges_checked+=len(E)
    print(M.name,'constructive diagnostic',graphs,'graphs',edges_checked,'edges PASS',flush=True)


def main():
    data=load_tables()
    for name in ('klein','cyclic','signed'):
        M=Model(name);verify(M,data[name]);graph_diagnostic(M)

if __name__=='__main__':main()
