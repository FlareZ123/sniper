#!/usr/bin/env python3
"""Finite regression for the directed singleton one-feedback-arc reduction."""
from itertools import product, permutations, combinations
from collections import Counter, defaultdict
from random import Random
import heapq

K=12

def construct(n, clauses):
    edges=[]; cap={};labels=[]
    def vertex(label,c):
        u=len(labels);labels.append(label);cap[u]=c;return u
    s=vertex('s',None);t=vertex('t',2);f=(t,s)
    early=[];late=[];variables=[];signals=[];merges=[]
    for i in range(n):
        v=vertex(('v',i),4); u=vertex(('u',i),3);signals.append(u)
        early.append((u,v)); xs=[];ys=[]
        for b in range(2):
            x=vertex(('x',i,b),2);y=vertex(('y',i,b),2)
            variables.append((v,x));late.append((x,y));merges.append(y)
            xs.append(x);ys.append(y)
        edges.append((v,u,xs,ys))
    for j,c in enumerate(clauses):
        w=vertex(('clause',j),12);signals.append(w)
        for i,b in c: # literal is true iff variable i equals b
            v,u,xs,ys=edges[i];early.extend(((w,v),(w,xs[b])))
    def tree(root, leaves, outward):
        out=early if outward else late
        def rec(r,L):
            if len(L)==1:
                children=L
            elif len(L)==2:children=L
            else:
                a=len(L)//2;children=[]
                for part in (L[:a],L[a:]):
                    if len(part)==1:children.extend(part)
                    else:
                        q=vertex(('signal' if outward else 'merge',len(labels)),None if outward else 2)
                        children.append(q);rec(q,part)
            for z in children:out.append((r,z) if outward else (z,r))
        rec(root,leaves)
    tree(s,signals,True);tree(t,merges,False)
    core=early+late+variables+[f]; ncore=len(labels)
    out=Counter(a for a,b in core);indeg=Counter(b for a,b in core)
    for v in range(ncore):
        if cap[v] is None:cap[v]=1+out[v]
        assert 1+out[v]<=cap[v]<=K
    # Topological order after removing the unique feedback arc.
    succ=defaultdict(list);ind=[0]*ncore
    for a,b in core[:-1]:succ[a].append(b);ind[b]+=1
    q=[v for v in range(ncore) if ind[v]==0];top=[]
    while q:
        a=q.pop();top.append(a)
        for b in succ[a]:
            ind[b]-=1
            if ind[b]==0:q.append(b)
    assert len(top)==ncore
    pos={v:i for i,v in enumerate(top)}
    # Padding arcs go first and are directed to private sinks.
    padding=[];N=ncore
    for v,c in cap.items():
        for _ in range(K-c):padding.append((v,N));N+=1
    deg=Counter(v for a,b in core+padding for v in (a,b));od=Counter(a for a,b in core+padding)
    assert max(od.values())==K-1
    if max(Counter(i for c in clauses for i,b in c).values(),default=0)<=4:assert max(deg.values())<=16
    return ncore,N,cap,core,early,late,variables,f,pos,padding

def reach_counts(n,order):
    origins=[1<<i for i in range(n)]
    for a,b in order:origins[b]|=origins[a]
    counts=[0]*n
    for S in origins:
        while S:
            x=S&-S;counts[x.bit_length()-1]+=1;S-=x
    return counts

def canonical(instance, bits):
    ncore,N,cap,core,early,late,variables,f,pos,padding=instance
    E=early+[e for e,b in zip(variables,bits) if b==0]
    L=late+[e for e,b in zip(variables,bits) if b==1]
    key=lambda e:-pos[e[0]]
    return sorted(E,key=key)+[f]+sorted(L,key=key)

def valid_color(bits,clauses):
    return all(bits[2*i]+bits[2*i+1]==1 for i in range(len(bits)//2)) and all(any(bits[2*i+b] for i,b in c) for c in clauses)

def check_formula(n,clauses,full):
    I=construct(n,clauses); nc,N,cap,core,E,L,V,f,pos,pad=I
    for bits in product(range(2),repeat=2*n):
        order=canonical(I,bits); R=reach_counts(nc,order)
        got=all(R[v]<=cap[v] for v in range(nc))
        assert got==valid_color(bits,clauses),(n,clauses,bits,R,cap)
        if full:
            pR=reach_counts(N,pad+order)
            assert all(pR[v]==R[v]+K-cap[v] for v in range(nc))
            assert (max(pR)<=K)==got
    return 4**n

def main():
    n=3;cs=list(tuple(enumerate(b)) for b in product(range(2),repeat=3));cases=colors=full=0
    for mask in range(1<<len(cs)):
        c=[x for i,x in enumerate(cs) if mask>>i&1]
        colors+=check_formula(n,c,False);cases+=1
        if mask%7==0:
            full+=check_formula(n,c,True)
    r=Random(3012)
    for n in [4,5]:
        for _ in range(10):
            c=[];occ=Counter()
            for _ in range(2*n):
                avail=[i for i in range(n) if occ[i]<4]
                if len(avail)<3:break
                ii=r.sample(avail,3);c.append(tuple((i,r.randrange(2)) for i in ii));occ.update(ii)
            colors+=check_formula(n,c,False);cases+=1
    I=construct(1,[]);nc,N,cap,core,E,L,V,f,pos,pad=I; valid=total=0
    for order in permutations(core):
        total+=1;R=reach_counts(nc,order)
        if all(R[v]<=cap[v] for v in range(nc)):
            valid+=1;idx=order.index(f)
            assert all(order.index(e)<idx for e in E)
            assert all(order.index(e)>idx for e in L)
            assert valid_color(tuple(int(order.index(e)>idx) for e in V),[])
    assert valid>0
    print('formulae',cases,'canonical color comparisons',colors,'explicit padded comparisons',full)
    print('all core orders of one-variable gadget',total,'feasible',valid)
if __name__=='__main__':main()
