#!/usr/bin/env python3
"""Rank-five cosimplified quotient catalogue, adapted from Agent35 balanced census."""
import collections,itertools,math,sys
import networkx as nx
import numpy as np
from collections import defaultdict

def canon(E):
    g=nx.MultiGraph();g.add_edges_from(E)
    H=nx.Graph();H.add_nodes_from(g);H.add_edges_from((u,v,{'w':g.number_of_edges(u,v)}) for u,v in g.edges());return H

def generate():
    K=[[(0,1)]*3,[(0,0),(0,1),(1,1)]]
    for b in range(3,6):
        H=defaultdict(list);out=[]
        def add(F):
            F=sorted(tuple(sorted(e)) for e in F);g=canon(F);k=nx.weisfeiler_lehman_graph_hash(g,edge_attr='w')
            if not any(nx.is_isomorphic(g,g0,edge_match=lambda a,b:a['w']==b['w']) for g0 in H[k]):H[k].append(g);out.append(F)
        for E in K:
            h=2*b-4;a,c=h,h+1
            for i,j in itertools.combinations_with_replacement(range(len(E)),2):
                F=[e for t,e in enumerate(E) if t not in (i,j)]
                u,v=E[i];w,z=E[j]
                F.extend([(u,a),(a,c),(c,v),(a,c)] if i==j else [(u,a),(a,v),(w,c),(c,z),(a,c)])
                add(F)
            for i,(u,v) in enumerate(E):add(E[:i]+E[i+1:]+[(u,a),(a,v),(a,c),(c,c)])
        K=out;print('b',b,'kernels',len(K),flush=True)
    return K

def rank(xs):
    B=[0]*5
    for a in xs:
        while a:
            j=a.bit_length()-1
            if B[j]:a^=B[j]
            else:B[j]=a;break
    return sum(bool(x) for x in B)

def signatures(E):
    par=list(range(8));T=[[] for _ in par];sig=[0]*len(E);B=0
    def find(i):
        while par[i]!=i:i=par[i]
        return i
    for i,(u,v) in enumerate(E):
        a,b=find(u),find(v)
        if a!=b:par[a]=b;T[u].append((v,i));T[v].append((u,i))
        else:
            bit=1<<B;B+=1;sig[i]|=bit
            def walk(x,prev):
                if x==v:return True
                for y,j in T[x]:
                    if y!=prev and walk(y,x):sig[j]|=bit;return True
                return False
            assert walk(u,-1)
    assert B==5
    return sig

def coords(B):
    X={0:0}
    for i,b in enumerate(B):
        if b in X:return None
        X.update({a^b:v|(1<<i) for a,v in list(X.items())})
    return X

def normalize(S):
    B=[];X={0:0}
    for a in S:
        if a not in X:B.append(a);X=coords(B)
        if len(B)==5:break
    return tuple(sorted(X[a] for a in S)) if len(B)==5 else None

def code(S):return tuple(sorted(sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(32)))

def get_all():
    raw=set()
    for E in generate():
        S=tuple(sorted(set(signatures(E))-{0}))
        for p in range(5,len(S)+1):
            for T in itertools.combinations(S,p):
                R=normalize(T)
                if R is not None:raw.add(R)
    return raw

def types(S):
    C=code(S);p=len(S)
    return [tuple(sum(1 for x in C if (x>>i)&1 and x.bit_count()==k) for k in range(1,p+1)) for i in range(p)]

def maps(S,R,allmaps=False):
    A=types(S);D=types(R);p=len(S)
    if collections.Counter(A)!=collections.Counter(D):return []
    M={t:[R[i] for i,d in enumerate(D) if d==t] for t in set(D)}
    B=[];BI=[]
    for i in sorted(range(p),key=lambda j:len(M[A[j]])):
        if rank(B+[S[i]])>len(B):B.append(S[i]);BI.append(i)
        if len(B)==5:break
    X=coords(B);cs=[X[a] for a in S];target=set(R);out=[]
    def go(images):
        if len(images)==5:
            vals=[0]*32
            for i,b in enumerate(images):
                for j in range(1<<i):vals[j+(1<<i)]=vals[j]^b
            rs=[vals[c] for c in cs]
            if set(rs)==target:out.append(tuple(R.index(v) for v in rs));return not allmaps
            return False
        for v in M[A[BI[len(images)]]]:
            if rank(images+[v])==len(images)+1 and go(images+[v]):return True
        return False
    go([]);return out

def representatives(raw):
    groups=defaultdict(list)
    for S in sorted(raw):
        key=(len(S),tuple(sorted(x.bit_count() for x in code(S))))
        G=groups[key]
        if not any(maps(S,R) for R in G):G.append(S)
    return sorted(R for G in groups.values() for R in G)

def terms(S):
    p=len(S);C=code(S);masks=np.arange(1<<p,dtype=np.int64)
    count=np.zeros(1<<p,dtype=np.int64);count[list(C)]=1
    for i in range(p):
        m=masks[(masks>>i)&1!=0];count[m]+=count[m^(1<<i)]
    assert all(int(x) in (1,2,4,8,16,32) for x in count)
    a=np.eye(6,dtype=np.int64)[[int(x).bit_length()-1 for x in count]]
    for i in range(p):
        m=masks[(masks>>i)&1!=0];a[m]-=a[m^(1<<i)]
    t=np.zeros_like(a)
    for j in range(6):
        for k in range(j+1):t[:,k]+=(-1)**k*math.comb(j,k)*a[:,j]
    return [(int(i),int(k),int(t[i,k])) for i,k in zip(*np.nonzero(t))], C[1:]

def burnside(S,A,cap):
    p=len(S);total=0
    for a in A:
        seen=set();sizes=[]
        for i in range(p):
            if i in seen:continue
            j=i;k=0
            while j not in seen:seen.add(j);k+=1;j=a[j]
            sizes.append(k)
        d=[1]+[0]*(cap-p)
        for k in sizes:
            for i in range(k,len(d)):d[i]+=d[i-k]
        total+=sum(d)
    assert total%len(A)==0
    return total//len(A)
if __name__=='__main__':
    R=representatives(get_all());assert collections.Counter(map(len,R))=={5:1,6:4,7:8,8:13,9:15,10:15,11:7,12:4}
    with open(sys.argv[1],'w') as f:
        print(5,len(R),file=f)
        for i,S in enumerate(R):
            A=maps(S,S,True);T,C=terms(S)
            print(i,len(S),len(A),len(T),len(C),file=f);print(*S,file=f)
            for a in A:print(*a,file=f)
            for t in T:print(*t,file=f)
            print(*C,file=f)
            print(i,len(S),len(A),len(T),*[burnside(S,A,cap) for cap in (28,29,30,31,32,33,34,35)],flush=True)
