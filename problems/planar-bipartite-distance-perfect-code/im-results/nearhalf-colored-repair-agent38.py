"""Finite diagnostics for balanced color fibers and repair bounds.
Requires NetworkX and the previous pure-cover and pair-curvature checkers.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product, permutations
from pathlib import Path
import importlib.util
import networkx as nx

def load(name, file):
    s=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
p=load('pure_cover','pure-transition-cover-agent38.py')
pc=load('pair_curvature','nearhalf-pair-curvature-agent38.py')
dc=load('defect_cut','nearhalf-defect-cut-agent38.py')
pi,inv=pc.pi,pc.inv

def matching_data(G):
    col,order=p.embedding_data(G);ec=pc.color_edges(G,col,order)
    A=[v for v in G if not col[v]];P=[{} for _ in range(3)]
    for u,v in G.edges():
        if col[u]:u,v=v,u
        P[ec[frozenset((u,v))]][u]=v
    return col,order,ec,A,P

def cycles_word(A,P,w):
    Q=[{v:u for u,v in m.items()} if hasattr(m,'items') else inv(m) for m in P]
    seen=set();lens=[]
    for u in A:
        if u in seen:continue
        v=u;L=0
        while v not in seen:
            seen.add(v);L+=1
            for i,c in enumerate(w):v=(P if i%2==0 else Q)[c][v]
        assert v==u;lens.append(L)
    return lens

def stats(col,M):
    A=[v for v in col if not col[v]];N=len(col)
    H=nx.Graph();H.add_nodes_from(col)
    for m in M:H.add_edges_from(m.items())
    assert len(H.edges())==3*N//2
    c=nx.number_connected_components(H)
    F=sum(len(cycles_word(A,M,(i,j))) for i,j in [(0,1),(1,2),(2,0)])
    chi=F-N//2;assert (2*c-chi)%2==0
    return c,(2*c-chi)//2,H

def repair(G,height,h,all_pairings=False):
    col,order,ec,A,M=matching_data(G);a=len(G)//(6*h+2)
    x0=p.encode(G,height,h,col,order)
    x={v:pc.colored_label(v,x0[v],col,order,ec) for v in G}
    for b in (0,1):assert Counter(x[v] for v in col if col[v]==b)=={i:a for i in range(3*h+1)}
    D=0;groups=[]
    assert stats(col,M)[:2]==(1,0)
    for c,m in enumerate(M):
        P,S=pi(h,c),pi(h,c,True);parts=defaultdict(list)
        for u,v in m.items():
            assert x[v] in (P[x[u]],S[x[u]])
            if x[v]!=P[x[u]]:
                assert x[v]==x[u] and x[u]!=0
                parts[x[u]].append(u);D+=1
        for j in range(1,h+1):
            s,t=[1+3*(j-1)+i for i in range(3) if i!=c]
            assert len(parts[s])==len(parts[t])
            if parts[s]:groups.append((c,parts[s],parts[t]))
    choices=[list(permutations(b)) if all_pairings else [tuple(b)] for c,a,b in groups]
    out=Counter()
    for ch in product(*choices):
        MM=[dict(m) for m in M];count=0
        for (c,a,b),bs in zip(groups,ch):
            for u,w in zip(a,bs):
                before=stats(col,MM);MM[c][u],MM[c][w]=MM[c][w],MM[c][u]
                after=stats(col,MM);assert abs(after[1]-before[1])<=1
                count+=1
        assert count==D//2
        for c,m in enumerate(MM):assert all(x[v]==pi(h,c)[x[u]] for u,v in m.items())
        c,g,H=stats(col,MM);assert g<=D//2
        assert all(len(C)%(6*h+2)==0 for C in nx.connected_components(H))
        out[c,g,nx.check_planarity(H)[0]]+=1
    return D,out

def distance(lengths,m,budget):
    r=[x%m for x in lengths if x%m];n=len(r)
    if n>2*budget:return budget+1
    assert sum(r)%m==0
    if not n:return 0
    sm=[0]*(1<<n)
    for i in range(1,1<<n):
        b=i&-i;sm[i]=(sm[i^b]+r[b.bit_length()-1])%m
    @lru_cache(None)
    def go(mask):
        if not mask:return 0
        if sm[mask]:return -n
        b=mask&-mask;rest=mask^b;sub=rest;ans=1
        while True:
            T=sub|b
            if sm[T]==0:ans=max(ans,1+go(mask^T))
            if not sub:break
            sub=(sub-1)&rest
        return ans
    return n-go((1<<n)-1)

def word_bounds(G,h,budget=10):
    col,order,ec,A,P=matching_data(G);q=3*h+1;m=q//(1+h%2)
    out=[]
    for c in range(3):
        d,e=[i for i in range(3) if i!=c];w=(c,d,c,e)
        L=cycles_word(A,P,w)
        out.append((distance(L,m,budget),Counter(L)))
    return out

@lru_cache(None)
def cycle_table(h,L,c,d):
    q=3*h+1;z=3-c-d
    P=[pi(h,c),inv(pi(h,d))]
    S=[pi(h,c,True),inv(pi(h,d,True))]
    SQ=[[z in pc.corners(h,b,x) for x in range(q)] for b in (0,1)]
    ans={}
    for r in range(q):
        T={(r,0):0}
        for i in range(2*L):
            b=i%2;U={}
            for (x,t),cost in T.items():
                t+=SQ[b][x]
                for y,e in ((P[b][x],0),(S[b][x],1)):
                    if e and y==P[b][x]:continue
                    k=(y,t);U[k]=min(U.get(k,10**9),cost+e)
            T=U
        for (x,t),cost in T.items():
            if x==r:ans[t]=min(ans.get(t,10**9),cost)
    return ans

def face_relax(G,h):
    col,order,ec,A,P=matching_data(G);a=len(G)//(6*h+2);vals=[]
    for c,d in ((0,1),(1,2),(2,0)):
        lengths=cycles_word(A,P,(c,d));T={0:0}
        for L in lengths:
            U={}
            for t,k in T.items():
                for u,l in cycle_table(h,L,c,d).items():
                    if t+u<=8*a:U[t+u]=min(U.get(t+u,10**9),k+l)
            T=U
        vals.append(T.get(8*a,None))
    return vals

if __name__=='__main__':
    for h in range(2,101):
        q=3*h+1;P=[pi(h,c) for c in range(3)]
        for c in range(3):
            for d,e in permutations(i for i in range(3) if i!=c):
                assert set(cycles_word(range(q),P,(c,d,c,e)))=={q//(1+h%2)}
    print('all word orbit checks h=2..100 PASS')
    for h,a in product(range(2,7),range(1,6)):
        G,i=p.sharp(h,a)
        assert repair(G,i,h)==(0,{(1,0,True):1})
        assert all(x[0]==0 for x in word_bounds(G,h))
        assert face_relax(G,h)==[0,0,0]
    print('25 sharp states PASS')
    for t in range(1,13):
        for f in (False,True):
            G,i=p.switch(t,f);assert repair(G,i,2)[0]==6*t
        if t<=3:
            assert word_bounds(G,2)==[(2*t,Counter({3:2*t,4:2*t,7:2*t}))]*3
        if t<=7:assert face_relax(G,2)==[0,0,0]
    G,i=p.switch(2);assert repair(G,i,2,True)==(12,{(1,0,True):2,(1,1,False):4,(1,2,False):2})
    G,i=dc.d4();assert repair(G,i,2)[0]==4
    assert sorted(face_relax(G,2))==[0,2,2]
    print('24 switch states, 8 minimal pairings, 3 exact word distances and D=4 PASS')
