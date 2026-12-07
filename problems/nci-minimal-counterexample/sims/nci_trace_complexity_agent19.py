#!/usr/bin/env python3
"""Exact diagnostic for the triangle trace-feasibility dichotomy.

The NP-completeness proof is analytic; this checks its finite gadgets and
builds actual intersection-closed lattices from small 3-uniform hypergraphs.
The optional graph matching tests require networkx, but the reduction and
SAT diagnostics use only the standard library.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random
import argparse


def clause_ok(x,y,positive):
    return bool(x or y) if positive else not (x and y)


def path_signs(r,s):
    # Existential path of 2-clauses, forbidding exactly endpoint pair (r,s).
    return [not r, not s] if r!=s else [not r, bool(r), not s]


def path_feasible(x,y,r,s):
    signs=path_signs(r,s)
    return any(all(clause_ok(a,b,p) for a,b,p in zip((x,)+h,h+(y,),signs))
               for h in product(range(2),repeat=len(signs)-1))


def edge(a,b):
    assert a!=b
    return tuple(sorted((a,b)))


class Reduction:
    def __init__(self):
        self.bits=[]
        self.blocks=[] # (mark triple, isolated source)
        self.triples=set()
        self.occ=defaultdict(list) # original variable -> [(cross pair, literal sign)]
        self.known={}

    def vertex(self,bit):
        assert bit in (0,1)
        self.bits.append(bit)
        return len(self.bits)-1

    def mark(self,a,b,c,source_bit):
        t=tuple(sorted((a,b,c)))
        assert len(set(t))==3 and t not in self.triples
        self.triples.add(t)
        self.blocks.append((t,self.vertex(source_bit)))

    def two(self,e,f,positive):
        common=set(e)&set(f)
        assert len(common)==1
        c=common.pop();a=(set(e)-{c}).pop();b=(set(f)-{c}).pop()
        assert self.bits[a]==self.bits[b]!=self.bits[c]
        # The same-side pair ab is fixed to the common point bit by a fresh
        # homogeneous triangle whose source has opposite bit.
        w=self.vertex(self.bits[a])
        self.mark(a,b,w,1-self.bits[a])
        self.mark(c,a,b,0 if positive else 1)

    def shared_forbid(self,e,f,r,s):
        common=set(e)&set(f)
        assert len(common)==1
        c=common.pop()
        signs=path_signs(r,s)
        path=[e]+[edge(c,self.vertex(1-self.bits[c])) for _ in range(len(signs)-1)]+[f]
        for a,b,p in zip(path,path[1:],signs):self.two(a,b,p)

    def implication(self,e,neg_e,f,neg_f):
        # Literal p xor neg_e implies q xor neg_f. Fresh bridge crossing
        # pairs ensure that any two ports can be connected without collision.
        a,b=sorted(e,key=lambda x:self.bits[x]);c,d=sorted(f,key=lambda x:self.bits[x])
        assert self.bits[a]==self.bits[c]==0 and self.bits[b]==self.bits[d]==1
        alpha,beta=self.vertex(0),self.vertex(1)
        path=[(e,neg_e),(edge(a,beta),0),(edge(alpha,beta),0),(edge(alpha,d),0),(f,neg_f)]
        for (u,n),(v,m) in zip(path,path[1:]):
            self.shared_forbid(u,v,1^n,m)

    def force_zero(self,e):
        c=e[0];b=e[1]
        r,s=[edge(c,self.vertex(self.bits[b])) for _ in range(2)]
        self.two(e,r,False);self.two(e,s,False);self.two(r,s,True)
        self.known[e]=0 # consequence of these three clauses, not a new constraint

    def add_clause(self,x,y,z):
        assert len({x,y,z})==3
        u,v=self.vertex(0),self.vertex(0)
        d,c1,c2=self.vertex(1),self.vertex(1),self.vertex(1)
        self.mark(d,u,v,0) # NAE(e,f,z_pair)
        self.mark(c1,u,v,0) # a or z_pair once c1v=0
        self.mark(c2,u,v,1) # not (a' and z_pair) once c2v=0
        self.force_zero(edge(c1,v));self.force_zero(edge(c2,v))
        self.occ[x].append((edge(d,u),0));self.occ[y].append((edge(d,v),0))
        self.occ[z].append((edge(c1,u),1));self.occ[z].append((edge(c2,u),1))

    def finish(self):
        for ports in self.occ.values():
            if len(ports)>1:
                for (e,n),(f,m) in zip(ports,ports[1:]+ports[:1]):
                    self.implication(e,n,f,m)
        E=Counter(e for t,s in self.blocks for e in combinations(t,2))
        if len(self.bits)==len(E)+1:self.vertex(0)
        while len(self.bits)<=4:self.vertex(0)
        assert len(self.bits)-len(E)-1!=0
        assert max(E.values(),default=0)<=3
        sources={s for t,s in self.blocks}
        assert len(sources)==len(self.blocks)
        assert not any(v in sources for e in E for v in e)
        assert len(self.triples)==len(self.blocks)
        # Intersections: every pair of distinct blocks shares at most two
        # marks (never a source); two shared marks give a selected pair.
        for t,s in self.blocks:
            assert s not in t and all(e in E for e in combinations(t,2))
        self.E=E
        return self

    def cnf(self):
        ids={e:i+1 for i,e in enumerate(self.E)}
        C=[]
        for t,s in self.blocks:
            q=[ids[e] for e in combinations(t,2)]
            l=sum(self.bits[x] for x in t)-self.bits[s]
            lo,hi=max(0,l),min(3,l+1)
            if lo>hi:C.append(());continue
            if lo>0:C.extend(combinations(q,4-lo))
            if hi<3:C.extend(tuple(-v for v in a) for a in combinations(q,hi+1))
        return C,ids


def dpll(cnf,order):
    """Tiny exact DPLL, sufficient for these small diagnostic instances."""
    def solve(C):
        while True:
            if not C:return True
            if any(not c for c in C):return False
            unit=next((c[0] for c in C if len(c)==1),None)
            if unit is None:break
            C=[tuple(x for x in c if x!=-unit) for c in C if unit not in c]
        active={abs(x) for c in C for x in c}
        v=next((x for x in order if x in active),None)
        if v is None:v=abs(min(C,key=len)[0])
        return any(solve([tuple(x for x in c if x!=-u) for c in C if u not in c]) for u in (v,-v))
    return solve(list(cnf))


def literal_factor_graph(intervals,edges):
    """Reduce a graph degree-interval factor to perfect matching.
    Returns vertex count and edges of an ordinary simple matching graph.
    """
    n=len(intervals);g=[];slots=[];optional=[];N=2*len(edges)
    for lo,hi in intervals:
        assert 0<=lo<=hi
        row=list(range(N,N+hi));N+=hi;slots.append(row)
        for x in row[lo:]:
            d=N;N+=1;g.append((x,d));optional.append(d)
    if sum(lo for lo,hi in intervals)%2:
        optional.append(N);N+=1
    g.extend(combinations(optional,2))
    for i,(u,v) in enumerate(edges):
        a,b=2*i,2*i+1;g.append((a,b))
        g.extend((a,x) for x in slots[u]);g.extend((b,y) for y in slots[v])
    return N,g


def brute_factor(intervals,edges):
    for chosen in product(range(2),repeat=len(edges)):
        d=[0]*len(intervals)
        for (u,v),x in zip(edges,chosen):d[u]+=x;d[v]+=x
        if all(lo<=x<=hi for x,(lo,hi) in zip(d,intervals)):return True
    return False


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--matching',action='store_true');args=parser.parse_args()
    for x,y,r,s in product(range(2),repeat=4):
        assert path_feasible(x,y,r,s)==((x,y)!=(r,s))
    for x,y in product(range(2),repeat=2):
        assert any(clause_ok(x,a,False) and clause_ok(x,b,False) and clause_ok(a,b,True)
                   for a,b in product(range(2),repeat=2))==(x==0)
    # 2-clause translation including both majority point colors.
    for h,x,y,s in product(range(2),repeat=4):
        t=2 if h else 1;q=x+y+h;b=q-t+s
        assert (b in (0,1))==clause_ok(x,y,s==0)
    # A clause's four occurrence bits: the last two are the complement
    # of the third original variable.  Exhaustively eliminate z_pair.
    for x,y,z in product(range(2),repeat=3):
        assert any(1<=x+y+w<=2 and (1-z)+w>=1 and (1-z)+w<=1 for w in range(2))==(0<x+y+z<3)
    rng=Random(1903)
    fano=[(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
    cases=[(3,[(0,1,2)]),(7,fano),(7,fano[:-1])]
    for _ in range(10):
        n=rng.randrange(4,8);ts=list(combinations(range(n),3));rng.shuffle(ts)
        cases.append((n,ts[:rng.randrange(1,min(11,len(ts))+1)]))
    checks=0;counts=Counter()
    for n,C in cases:
        R=Reduction()
        for t in C:R.add_clause(*t)
        R.finish();cnf,ids=R.cnf()
        expected=any(all(0<sum(a[v] for v in t)<3 for t in C) for a in product(range(2),repeat=n))
        # All forced-zero bits are logical consequences of the input CNF;
        # leave the original CNF unchanged and only prioritize those bits.
        order=[ids[e] for e in R.known]+[ids[ports[0][0]] for ports in R.occ.values()]
        got=dpll(cnf,order);assert got==expected,(n,C,got,expected)
        counts['SAT' if got else 'UNSAT']+=1;checks+=1
        print('hypergraph',n,len(C),'->',len(R.bits)+len(R.E)+len(R.blocks)+2,'lattice vertices;',
              'max pair multiplicity',max(R.E.values()),'SAT' if got else 'UNSAT',flush=True)
    if args.matching:
        import networkx as nx
        for _ in range(500):
            n=rng.randrange(1,8);edges=[e for e in combinations(range(n),2) if rng.random()<0.35]
            d=Counter(v for e in edges for v in e);intervals=[]
            for i in range(n):
                lo=rng.randrange(d[i]+1);hi=rng.randrange(lo,d[i]+1);intervals.append((lo,hi))
            N,g=literal_factor_graph(intervals,edges);G=nx.Graph();G.add_nodes_from(range(N));G.add_edges_from(g)
            assert (2*len(nx.max_weight_matching(G,maxcardinality=True))==N)==brute_factor(intervals,edges)
        print('PASS 500 random exact degree-interval matching checks')
    print('PASS local truth tables;',checks,'actual lattice reduction checks;',dict(counts))

if __name__=='__main__':main()
