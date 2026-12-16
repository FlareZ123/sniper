"""Finite diagnostics for the degree-3/5/high planar cone.

The infinite statement is established by the manuscript; no solver is needed.
Requires Python 3 and NetworkX for the graph diagnostics.
"""
from collections import Counter
from fractions import Fraction
import networkx as nx

P13 = '111114101311121111'
P20 = {
    21: '13002320101012221201',
    22: '23000300011312023101',
    23: '23030121110322233301',
    24: '13133120212332203313',
    25: '23333133300331213002',
}
# Face codes: 0 empty, 1 cubic center, 2/3/4 degree-5 center whose
# distinguished corner is 0/1/2, 5 inner triangle.
INC = [(0,0,0), (1,1,1), (3,2,2), (2,3,2), (2,2,3), (4,4,4)]
LOW = [(0,0), (1,0), (2,1), (2,1), (2,1), (3,3)]

def tri(i,j,a,m,n):
    v = lambda i,j: (i%m)*n+j%n
    return (v(i,j),v(i,j+1),v(i+1,j+1)) if a==0 else (v(i,j),v(i+1,j),v(i+1,j+1))

def orient(t,i,j,a):
    if t==0: return 1
    if t==4: return 2
    if t==2: return 3 if (i+j)%2==0 else 1
    assert t==3
    i,j = (i%2,j%2) if a==0 else (j%2,i%2)
    return {(0,0):1,(0,1):2,(1,0):3,(1,1):4}[i,j]

def euler_pattern(d):
    if d==13: return 3,3,lambda i,j,a: int(P13[2*(3*(i%3)+j%3)+a]),0
    if 14<=d<=20:
        t,u={14:(2,0),15:(3,0),16:(4,0),17:(2,3),18:(2,4),19:(3,4),20:(4,4)}[d]
        return 2,2,lambda i,j,a: orient((t,u)[a],i,j,a),0
    base=21+(d-21)%5
    return 2,5,lambda i,j,a: 2+int(P20[base][2*(5*(i%2)+j%5)+a]),(d-base)//5

def periodic_certificate(d):
    m,n,f,steps=euler_pattern(d); h=m*n; r=[6]*h; c=q=0
    for i in range(m):
        for j in range(n):
            for a in range(2):
                k=f(i,j,a)
                for v,s in zip(tri(i,j,a,m,n),INC[k]): r[v]+=s
                c+=LOW[k][0];q+=LOW[k][1]
    if steps:
        for j in range(n):
            # Actual vertical edge between rows 0 and 1, not the other
            # periodic edge between the same residue classes.
            assert f(0,j,1) in (2,3,5) or f(0,j-1,0) in (3,4,5)
        r=[v+5*steps for v in r];c+=h*steps;q+=2*h*steps
    assert r==[d]*h,(d,r)
    if d==13: expected=(Fraction(20,9),Fraction(1,3))
    elif d<=20: expected=(Fraction(d-4,4),Fraction(d-12,4))
    else: expected=(Fraction(d,5),Fraction(2*d-30,5))
    assert (Fraction(c,h),Fraction(q,h))==expected,(d,c,q,expected)
    return expected

class Cylinder:
    def __init__(self,m,n):
        self.m,self.n=m,n;self.h=m*n;self.g=nx.Graph();self.g.add_nodes_from(range(self.h));self.nxt=self.h
        self.eligible={}
        for i in range(m):
            for j in range(n):
                self.g.add_edge(i*n+j,i*n+(j+1)%n)
                if i+1<m:
                    self.g.add_edge(i*n+j,(i+1)*n+j)
                    self.g.add_edge(i*n+j,(i+1)*n+(j+1)%n)
    def new(self,neighbors=()):
        u=self.nxt;self.nxt+=1;self.g.add_node(u);self.g.add_edges_from((u,v) for v in neighbors);return u
    def fill(self,i,j,a,k):
        t=tri(i,j,a,self.m,self.n)
        if k==0:return
        if k==1:self.new(t);return
        if k==5:
            pairs=[(t[0],t[1]),(t[1],t[2]),(t[2],t[0])]
            x=[self.new(p) for p in pairs]
            self.g.add_edges_from((x[j],x[(j+1)%3]) for j in range(3))
            for (u,v),z in zip(pairs,x):
                y=self.new((u,v,z));self.eligible[frozenset((u,v))]=(z,y)
            return
        x=self.new(t);u=t[k-2]
        for v in t:
            if v!=u:
                y=self.new((u,v,x));self.eligible[frozenset((u,v))]=(x,y)
    def pair(self,u,v,count):
        for _ in range(count):
            x=self.new((u,v));self.new((u,v,x))
    def strip(self,u,v,steps):
        x,y=self.eligible[frozenset((u,v))]
        for _ in range(steps):
            for w in (u,v):
                self.g.remove_edge(x,y)
                p=self.new((x,u,v));q=self.new((p,u,v,y));self.new((p,q,w));y=p
    def repair(self,d):
        for u in range(self.h):
            need=d-self.g.degree(u);assert need>=0,(d,u,need)
            for _ in range(need):
                v=[self.new() for _ in range(5)]
                self.g.add_edges_from((v[i],v[j]) for i in range(4) for j in range(i+1,4) if (i,j)!=(0,1))
                self.g.add_edges_from(((v[0],v[4]),(v[1],v[4]),(u,v[4])))
        assert all(self.g.degree(u)==d for u in range(self.h))
        low=Counter(self.g.degree(u) for u in self.g if u>=self.h)
        assert set(low)<={3,5},low
        assert nx.is_connected(self.g) and nx.check_planarity(self.g)[0]
        return low

def euler_graph(d):
    m,n,f,steps=euler_pattern(d);m*=4;n*=2 if n==2 else 1
    expected=periodic_certificate(d)
    g=Cylinder(m,n)
    for i in range(m-1):
        for j in range(n):
            for a in range(2):g.fill(i,j,a,f(i,j,a))
    for i in range(0,m,2):
        for j in range(n):
            if steps:g.strip(i*n+j,(i+1)*n+j,steps)
    low=g.repair(d)
    assert low[3]<=expected[0]*g.h+10*n*d
    assert low[5]<=expected[1]*g.h
    return low

def saturated_graph(d,kind):
    m,n=8,6;g=Cylinder(m,n)
    if kind=='odd':
        assert d>=15 and d%2==1
        for i in range(m-1):
            for j in range(n):
                for a in range(2):g.fill(i,j,a,4 if i%2==0 and a==1 else 1)
        for i in range(m):
            for j in range(0,n,2):g.pair(i*n+j,i*n+j+1,(d-13-2*(i%2))//2)
        expected=(Fraction(d-9,2),Fraction(1,2))
    else:
        assert d>=21
        for i in range(m-1):
            for j in range(n):
                for a in range(2):g.fill(i,j,a,3 if d%2 and a==1 and (i+j)%2 else 2)
        for i in range(0,m,2):
            for j in range(n):
                v=(i+1)*n+(j+1)%n if d%2 else (i+1)*n+j
                cnt=(d-21)//2+((i+j)%2) if d%2 else (d-20)//2
                g.pair(i*n+j,v,cnt)
        expected=(Fraction(d-12,2),Fraction(2))
    low=g.repair(d)
    assert low[3]<=expected[0]*g.h+10*n*d
    assert low[5]<=expected[1]*g.h
    return low

if __name__=='__main__':
    for d in range(13,61): euler_graph(d)
    for d in range(15,61,2):saturated_graph(d,'odd')
    for d in range(21,61):saturated_graph(d,'two')
    print('PASS: 48 periodic Euler graphs, 23 odd-junction graphs, 40 F=2H graphs; exact residues, profiles, degrees and simple connected planarity.')
