#!/usr/bin/env python3
"""Finite diagnostics for the analytic Roman/DRD triameter theorems.
No external dependency for families. Optional --atlas uses networkx.
"""
from collections import deque, defaultdict
from itertools import combinations
import sys

class Graph:
    def __init__(self): self.N=[]
    def vertices(self,k):
        a=list(range(len(self.N),len(self.N)+k));self.N.extend(set() for _ in a);return a
    def edge(self,u,v):
        assert u!=v;self.N[u].add(v);self.N[v].add(u)
    def join(self,A,B):
        for u in A:
            for v in B:self.edge(u,v)
    def clique(self,A):
        for u,v in combinations(A,2):self.edge(u,v)
    def bfs(self,s):
        d={s:0};Q=deque([s])
        while Q:
            v=Q.popleft()
            for u in self.N[v]-d.keys():d[u]=d[v]+1;Q.append(u)
        return d
    def triameter(self):
        D=[self.bfs(v) for v in range(len(self.N))]
        assert all(len(d)==len(self.N) for d in D)
        return max(D[u][v]+D[v][w]+D[w][u] for u,v,w in combinations(range(len(self.N)),3))
    def clawfree(self):
        return all(any(v in self.N[u] for u,v in combinations(T,2)) for A in self.N for T in combinations(A,3))
    def chordal(self):
        unseen=set(range(len(self.N)));seen=set();score=[0]*len(self.N)
        while unseen:
            v=max(unseen,key=lambda u:score[u]);old=self.N[v]&seen
            if any(y not in self.N[x] for x,y in combinations(old,2)):return False
            unseen.remove(v);seen.add(v)
            for u in self.N[v]&unseen:score[u]+=1
        return True
    def roman(self,C,O):
        return all(v in C or v in O or any(c in self.N[v] for c in C) for v in range(len(self.N)))
    def double(self,A,B):
        return all(v in A or v in B or any(a in self.N[v] for a in A) or sum(b in self.N[v] for b in B)>=2 for v in range(len(self.N)))
    def exact_weights(self):
        n=len(self.N);U=(1<<n)-1;N=[sum(1<<j for j in A) for A in self.N]
        cov=[0]*(U+1);twice=[0]*(U+1)
        for S in range(1,U+1):
            x=S&-S;i=x.bit_length()-1;T=S-x
            cov[S]=cov[T]|N[i];twice[S]=twice[T]|(cov[T]&N[i])
        r=min(2*S.bit_count()+(U & ~(cov[S]|S)).bit_count() for S in range(U+1))
        g=2*n
        for A in range(U+1):
            wa=3*A.bit_count()
            if wa>=g:continue
            R=U^A;B=R
            while True:
                w=wa+2*B.bit_count()
                if w<g and (A|B|cov[A]|twice[B])==U:g=w
                if B==0:break
                B=(B-1)&R
        return r,g

def layers(G,sizes):
    L=[G.vertices(s) for s in sizes]
    for A in L:G.clique(A)
    for A,B in zip(L,L[1:]):G.join(A,B)
    return L

def roman_family(r,claw):
    t,e=divmod(r,2);G=Graph();O=[]
    if claw:
        sizes=[2,1,2]*t if not e else [3,2,2]+[1,2,2]*(t-1)+[1]
        L=layers(G,sizes);C=[L[i][0] for i in range(1,3*t,3)]
        if e:O=[L[-1][0]]
        return G,C,O
    if not e:
        C0=G.vertices(2);P=G.vertices(3);G.clique(C0);G.join(C0,P);C=[C0[0]];p=P[-1]
        for _ in range(t-1):
            L=layers(G,[2,2,1]);G.join([p],L[0]);C.append(L[1][0]);p=L[2][0]
        return G,C,O
    L=layers(G,[1,2,2]*t+[1]);C=[L[i][0] for i in range(1,3*t,3)];O=[L[-1][0]]
    P=G.vertices(2);G.clique(P);G.join([C[0]],P)
    return G,C,O

def extend(G,p,a):
    A=[]
    for _ in range(a):
        x,c,y=G.vertices(3);G.edge(p,x);G.edge(x,c);G.edge(c,y);p=y;A.append(c)
    return p,A

def double_family(g,claw):
    G=Graph();A=[];B=[]
    if g%3==1:
        a=(g-4)//3
        if claw and a:
            B=G.vertices(2);P=G.vertices(2);G.join(B,P)
            z,c,y=G.vertices(3);G.edge(B[0],z);G.edge(P[0],z);G.edge(z,c);G.edge(c,y);A=[c]
            _,At=extend(G,y,a-1);A+=At
        else:
            B=G.vertices(2);P=G.vertices(3);G.join(B,P)
            if claw:G.edge(P[0],P[1])
            _,A=extend(G,P[-1],a)
        return G,A,B
    a=g//3;c=G.vertices(1)[0];P=G.vertices(3);G.join([c],P);A=[c]
    if claw:G.edge(P[0],P[1])
    p,At=extend(G,P[-1],a-1);A+=At
    if g%3==2:
        B=G.vertices(1);G.edge(p,B[0])
    return G,A,B

def upper_double(g,claw):
    if not claw:return 2*g-2*(g%3!=0)
    if g%3==0:return 2*g-1
    if g%3==1 and g>=7:return 2*g-5
    return 2*g-3

def families():
    count=0
    for r in range(2,31):
        for claw in (False,True):
            G,C,O=roman_family(r,claw);n=len(G.N);t,e=divmod(r,2)
            assert G.roman(C,O) and 2*len(C)+len(O)==r
            assert all(len(A)%2==0 for A in G.N) and G.chordal()
            assert G.triameter()==3*r-e-claw
            if claw:assert G.clawfree()
            else:assert n==5*t+3*e
            if n<=12:assert G.exact_weights()[0]==r
            count+=1
    for g in range(3,41):
        for claw in (False,True):
            G,A,B=double_family(g,claw);n=len(G.N)
            assert G.double(A,B) and 3*len(A)+2*len(B)==g
            assert G.triameter()==upper_double(g,claw),(g,claw,G.triameter(),upper_double(g,claw))
            if claw:assert G.clawfree()
            if n<=12:assert G.exact_weights()[1]==g
            count+=1
    print('PASS',count,'explicit exact family checks; independent small weight enumeration')

def atlas():
    import networkx as nx
    count=0;M=defaultdict(int)
    for H in nx.graph_atlas_g():
        if len(H)<3 or not nx.is_connected(H):continue
        G=Graph();G.vertices(len(H))
        for u,v in H.edges:G.edge(u,v)
        r,g=G.exact_weights();tau=G.triameter();claw=G.clawfree()
        assert tau<=3*r-r%2-claw
        assert tau<=upper_double(g,claw),(r,g,tau,claw)
        if tau==3*r-r%2 and nx.is_eulerian(H) and G.chordal():assert len(H)>=5*(r//2)+3*(r%2)
        M[claw,g]=max(M[claw,g],tau);count+=1
    print('PASS',count,'connected atlas graphs, order 3 through 7; exact Roman and DRD enumeration')

if __name__=='__main__':
    families()
    if '--atlas' in sys.argv:atlas()
