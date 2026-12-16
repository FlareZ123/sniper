"""Exact certificates for the odd-discrepancy palette-filter constructions."""
from itertools import product
from math import comb, prod
from apex_cancellation1 import poly, graph_info


def conv(a, b):
    n = len(a)
    return [sum(a[k] * b[(r-k) % n] for k in range(n)) for r in range(n)]


def path_poly(j, length, step=1):
    assert length % 2 == 1 and length <= j and 0 < step < j
    return [sum(k*step % j == r for k in range(length)) for r in range(j)]


def branch(j, lengths, marked, shift):
    h = j*j
    c = [1]+[0]*(j-1)
    for length in lengths:
        c = conv(c, path_poly(j, length))
    D = prod(lengths)
    E = 0 if marked else prod(length-1 for length in lengths)
    C = c[shift % j]
    return h*C-D, h*C-2*D+E, C, D, E


class Core:
    def __init__(self):
        self.edges = []
        self.w = []
    def vertex(self, weight=0):
        v = len(self.w)
        self.w.append(weight)
        return v
    def edge(self, u, v):
        e = tuple(sorted((u,v)))
        assert u != v and e not in self.edges
        self.edges.append(e)
    def path(self, u, v, length):
        cur = u
        for _ in range(length-1):
            nxt = self.vertex(1)
            self.edge(cur,nxt); cur=nxt
        self.edge(cur,v)
    def gate(self, u, v, j):
        self.edge(u,v);self.path(u,v,j)
    def finish(self, j):
        self.w[0] += j-sum(self.w)
        a, c = graph_info(len(self.w),self.edges)
        assert min(map(len,a)) >= 2 and sum(self.w) == j
        return len(self.w),self.edges,self.w


def small_core(j, n):
    q=Core(); y,u,v=(q.vertex() for _ in range(3))
    q.gate(y,u,j);q.edge(u,v)
    for _ in range(n):
        w=q.vertex(1);q.edge(v,w);q.edge(w,y)
    w=q.vertex();q.edge(v,w);q.gate(w,y,j)
    return q.finish(j)


BRANCHES11=[([3],False,3),([3,3,7],True,0),([3,5,7],False,6)]


def core11():
    q=Core();y,u,v=(q.vertex() for _ in range(3))
    q.gate(y,u,11);q.gate(u,v,11)
    for lengths,marked,shift in BRANCHES11:
        w=q.vertex(-shift);q.edge(v,w)
        if marked:q.edge(w,y)
        for length in lengths:q.path(w,y,length)
    return q.finish(11)


def main():
    for j,n in ((3,2),(5,6)):
        h=j*j
        A=sum(comb(n,k) for k in range(0,n+1,j))
        assert (h-j)*(1+h*A) == 2**n*(3*h-4*j)
        nv,e,w=small_core(j,n)
        print('filter',j,h,'A=',A,'core',nv,len(e),'sum weights',sum(w))
        if len(e)<=20:
            r=poly(nv,e,w,j)
            assert sum(x*h**i for i,x in enumerate(r))==0
            print('literal coefficients',r)
    triples=[branch(11,*r) for r in BRANCHES11]
    assert triples==[(-3,-4,0,3,2),(58,-5,1,63,0),(1710,1653,15,105,48)]
    A=prod(t[0] for t in triples);O=prod(t[1] for t in triples)
    assert A+9*O==0
    nv,e,w=core11()
    print('filter 11 121: branches',triples,'products',A,O,'core',nv,len(e),'sum weights',sum(w))
    # Smaller independent j=3 witness, found by the integer transfer grammar.
    e=[(0,1),(0,2),(2,3),(3,1),(3,4),(4,5),(5,1),(4,6),(6,1),(4,7),(7,1),(7,8),(8,9),(9,1)]
    w=[-2,0,1,0,0,1,1,0,1,1]
    r=poly(10,e,w,3)
    assert r==[-135,87,-17,1] and sum(x*9**i for i,x in enumerate(r))==0
    print('independent smaller j=3 core:',r)
    print('PASS all odd residual prime certificates')

if __name__=='__main__':main()
