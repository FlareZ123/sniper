#!/usr/bin/env python3
"""CNF for the necessary aligned losing-core game (and optional full game)."""
import argparse
import itertools as it
from pathlib import Path

class CNF:
    def __init__(self):
        self.n = 0
        self.clauses = []
    def new(self):
        self.n += 1
        return self.n
    def add(self,*lits):
        self.clauses.append(tuple(lits))
    def conj(self,*lits):
        a=self.new()
        for p in lits: self.add(-a,p)
        self.add(a,*(-p for p in lits))
        return a
    def disj(self,*lits):
        a=self.new()
        for p in lits: self.add(a,-p)
        self.add(-a,*lits)
        return a
    def two(self,lits):
        for i in range(len(lits)):
            self.add(*(lits[:i]+lits[i+1:]))
    def lex(self,a,b):
        # lex a <= b, 0 < 1
        assert len(a)==len(b)
        prev=None
        for x,y in zip(a,b):
            c=() if prev is None else (-prev,)
            self.add(*c,-x,y)
            if x==y: continue
            eq=self.new()
            self.add(-eq,-x,y)
            self.add(-eq,x,-y)
            self.add(eq,x,y)
            self.add(eq,-x,-y)
            prev=eq if prev is None else self.conj(prev,eq)
    def save(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.clauses)}\n')
            for clause in self.clauses: f.write(' '.join(map(str,clause))+' 0\n')


def construct(sizes,full=False,sym=True,rot=True,reg=None,strong=False):
    F=CNF(); C=[]; n=0
    for s in sizes: C.append(list(range(n,n+s))); n+=s
    colors={v:i for i,S in enumerate(C) for v in S}
    E={}
    for i,j in it.combinations(range(3),2):
        for x in C[i]:
            for y in C[j]: E[x,y]=E[y,x]=F.new()
    L={}
    def loss(a,b,r): return L[min(a,b),max(a,b),r]
    for h in range(3):
        i,j=[x for x in range(3) if x!=h]
        for a,b in it.product(C[i],C[j]):
            for r in C[h]:
                k=F.new();L[a,b,r]=k
                F.add(-k,-E[a,r]);F.add(-k,-E[b,r])
            F.add(*(loss(a,b,r) for r in C[h]))
        if full:
            for r in C[h]: F.add(*(loss(a,b,r) for a,b in it.product(C[i],C[j])))
    # core degree and codegree at least 2, and noncontainment of rows
    for i in range(3):
        j,h=[x for x in range(3) if x!=i]
        for x in C[j]+C[h]:
            row=[E[x,y] for y in C[i]]
            F.two(row);F.two([-p for p in row])
            if reg is not None:
                for S in it.combinations(row,reg+1): F.add(*(-p for p in S))
                for S in it.combinations(row,len(row)-reg+1): F.add(*S)
        for a,b in it.product(C[j],C[h]):
            F.add(*(F.conj(E[a,r],-E[b,r]) for r in C[i]))
            F.add(*(F.conj(-E[a,r],E[b,r]) for r in C[i]))
    # Reachability from r in old robber clique i, to new robber clique j,
    # after cops end at x in i and y in remaining clique h.
    R={}
    for i,j in it.permutations(range(3),2):
        h=3-i-j
        for r,x,y in it.product(C[i],C[i],C[h]):
            R[r,x,y]=F.disj(*(F.conj(E[r,z],loss(x,y,z)) for z in C[j]))
        for r,a,b in it.product(C[i],C[j],C[h]):
            old=loss(a,b,r)
            for x,y in it.product(C[i],C[h]):
                reach=R[r,x,y]
                F.add(-old,-E[a,x],reach)
                if rot: F.add(-old,-E[b,x],-E[a,y],reach)
    # Necessary per-cop projection at least two possible robber vertices
    # (otherwise a second core cop can guard the unique one).
    for i,j in it.permutations(range(3),2):
        h=3-i-j
        for a in C[i]:
            F.two([F.disj(*(loss(a,b,r) for b in C[h])) for r in C[j]])
    # Nonwinning state must have >=2 residual escape vertices after the first
    # cop enters old robber clique (other cop can guard any single residual).
    if strong:
        for i,j in it.permutations(range(3),2):
            h=3-i-j
            for r,x in it.product(C[i],C[i]):
                bad=F.new()
                S=[F.conj(E[r,z],-E[x,z]) for z in C[j]]
                for t in range(len(S)): F.add(-bad,*(S[:t]+S[t+1:]))
                for a,b in it.product(C[j],C[h]):
                    F.add(-loss(a,b,r),-E[a,x],bad)
    # Double lex for A-B adjacency (permutations of both classes). Sort C
    # by its full vector into A,B. All choices achievable by a global
    # lex minimization of the edge word AB, then AC/BC by C permutations.
    if sym:
        for a,b in zip(C[0],C[0][1:]): F.lex([E[a,v] for v in C[1]],[E[b,v] for v in C[1]])
        for a,b in zip(C[1],C[1][1:]): F.lex([E[v,a] for v in C[0]],[E[v,b] for v in C[0]])
        for a,b in zip(C[2],C[2][1:]): F.lex([E[v,a] for v in C[0]+C[1]],[E[v,b] for v in C[0]+C[1]])
    return F,E,L,C

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('sizes',type=int,nargs=3);p.add_argument('output');p.add_argument('--full',action='store_true');p.add_argument('--no-sym',action='store_true');p.add_argument('--no-rot',action='store_true');p.add_argument('--reg',type=int);p.add_argument('--strong',action='store_true');a=p.parse_args()
    f,e,l,c=construct(a.sizes,a.full,not a.no_sym,not a.no_rot,a.reg,a.strong)
    f.save(a.output);print(a.sizes,'vars',f.n,'clauses',len(f.clauses),flush=True)
