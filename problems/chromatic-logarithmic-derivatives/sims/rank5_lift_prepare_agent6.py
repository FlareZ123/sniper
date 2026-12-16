#!/usr/bin/env python3
"""Prepare every rank-five lift of the 16 rank-four quotient signature cores.
Reuse the established cubic-extension classification of Agent35; generate quotient maps independently.
"""
import collections,itertools,sys,math,json
from collections import defaultdict
import networkx as nx
from rank5_quotient_prepare_agent6 import REPS as QREPS,coords as qcoords,data as qdata

def canon(E):
    g=nx.MultiGraph();g.add_edges_from(E)
    H=nx.Graph();H.add_nodes_from(g);H.add_edges_from((u,v,{'w':g.number_of_edges(u,v)}) for u,v in g.edges())
    return H

def generate(maxb=5):
    K=[[(0,1)]*3,[(0,0),(0,1),(1,1)]]
    for b in range(3,maxb+1):
        H=defaultdict(list);out=[]
        def add(F):
            F=sorted(tuple(sorted(e)) for e in F);g=canon(F);k=nx.weisfeiler_lehman_graph_hash(g,edge_attr='w')
            if not any(nx.is_isomorphic(g,g0,edge_match=lambda a,b:a['w']==b['w']) for g0 in H[k]):H[k].append(g);out.append(F)
        for E in K:
            h=2*b-4;a,c=h,h+1
            for i,j in itertools.combinations_with_replacement(range(len(E)),2):
                F=[e for t,e in enumerate(E) if t not in (i,j)];u,v=E[i];w,z=E[j]
                F.extend([(u,a),(a,c),(c,v),(a,c)] if i==j else [(u,a),(a,v),(w,c),(c,z),(a,c)]);add(F)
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
    n=8;par=list(range(n));T=[[] for _ in range(n)];sig=[0]*len(E);B=0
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

def basis(S,k=5):
    B=[];X={0:0}
    for a in S:
        if a not in X:
            B.append(a);X=coords(B)
            if len(B)==k:return B,X
    return None,None

def normalize(S):
    B,X=basis(S)
    return tuple(sorted(X[a] for a in S)) if B else None

def code(S,k=5):return tuple(sorted(sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(1<<k)))
def types(S,k=5):
    C=code(S,k);p=len(S)
    return [tuple(sum(1 for x in C if (x>>i)&1 and x.bit_count()==j) for j in range(1,p+1)) for i in range(p)]
def maps(S,R,k=5,allmaps=False):
    A=types(S,k);D=types(R,k);p=len(S)
    if collections.Counter(A)!=collections.Counter(D):return []
    M={t:[R[i] for i,d in enumerate(D) if d==t] for t in set(D)}
    B=[];BI=[]
    for i in sorted(range(p),key=lambda j:len(M[A[j]])):
        if rank(B+[S[i]])>len(B):B.append(S[i]);BI.append(i)
        if len(B)==k:break
    X=coords(B);cs=[X[a] for a in S];target=set(R);out=[]
    def go(images):
        if len(images)==k:
            vals=[0]*(1<<k)
            for i,b in enumerate(images):
                for j in range(1<<i):vals[j+(1<<i)]=vals[j]^b
            rs=[vals[c] for c in cs]
            if set(rs)==target:out.append(tuple(R.index(v) for v in rs));return not allmaps
            return False
        for v in M[A[BI[len(images)]]]:
            if rank(images+[v])==len(images)+1 and go(images+[v]):return True
        return False
    go([]);return out

def cores5():
    raw=set()
    for E in generate():
        S=tuple(sorted(set(signatures(E))-{0}))
        for p in range(5,len(S)+1):
            for T in itertools.combinations(S,p):
                R=normalize(T)
                if R is not None:raw.add(R)
    groups=defaultdict(list)
    for S in sorted(raw):
        key=(len(S),tuple(sorted(x.bit_count() for x in code(S))))
        G=groups[key]
        if not any(maps(S,R) for R in G):G.append(S)
    R=sorted(R for G in groups.values() for R in G)
    assert collections.Counter(map(len,R))=={5:1,6:4,7:8,8:13,9:15,10:15,11:7,12:4}
    return R

def terms(S,k):
    C=code(S,k);p=len(S);n=1<<p;count=[0]*n
    for x in C:count[x]+=1
    for i in range(p):
        for x in range(n):
            if x>>i&1:count[x]+=count[x^(1<<i)]
    assert all(x>0 and x&(x-1)==0 for x in count)
    A=[[int(j==x.bit_length()-1) for j in range(k+1)] for x in count]
    for i in range(p):
        for x in range(n):
            if x>>i&1:A[x]=[u-v for u,v in zip(A[x],A[x^(1<<i)])]
    ans=[]
    for x,row in enumerate(A):
        for h in range(k+1):
            v=(-1)**h*sum(math.comb(j,h)*row[j] for j in range(h,k+1))
            if v:ans.append((x,h,v))
    return ans,C[1:]

def quotient(S,v):
    # Choose any complement to span(v), project away its first coordinate.
    B=[v];X=coords(B)
    for u in S:
        if u not in X:
            B.append(u);X=coords(B)
    assert len(B)==5
    q=[X[u]>>1 for u in S];assert q[S.index(v)]==0
    T=tuple(sorted(set(q)-{0}));hits=[]
    for i,R in enumerate(QREPS):
        if len(R)!=len(T):continue
        A=maps(T,R,4,True)
        if A:hits.append((i,A))
    assert len(hits)==1,(S,v,T,hits)
    i,A=hits[0];g=[-1 if u==v else A[0][T.index(q[j])] for j,u in enumerate(S)]
    # Include every quotient automorphism; these permutations account for canonical quotient representatives.
    assert len(A)==len(qdata(QREPS[i])[0])
    return i,g

if __name__=='__main__':
    R=cores5();print('67 cores',flush=True)
    D=[[] for _ in QREPS]
    for id,S in enumerate(R):
        A=maps(S,S,5,True);assert A
        seen=set()
        for j,v in enumerate(S):
            if j in seen:continue
            seen.update(a[j] for a in A)
            q,g=quotient(S,v)
            # A fixed representative per class orbit suffices; quotient automorphisms applied later.
            D[q].append((id,j,g))
    with open(sys.argv[1],'w') as f:
        print(len(R),file=f)
        for id,S in enumerate(R):
            A=maps(S,S,5,True);T,C=terms(S,5);print(id,len(S),len(A),len(T),len(C),file=f);print(*S,file=f)
            for a in A:print(*a,file=f)
            for t in T:print(*t,file=f)
            print(*C,file=f)
        print(len(D),file=f)
        for i,ls in enumerate(D):
            print(i,len(ls),file=f)
            for id,j,g in ls:print(id,j,*g,file=f)
    print('quotient class-orbit maps',sum(map(len,D)),[len(x) for x in D])
