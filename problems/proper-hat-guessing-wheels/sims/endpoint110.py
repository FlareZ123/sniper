#!/usr/bin/env python3
"""Necessary endpoint-only CNF for saturated ten-colour P5 pair graphs.

Each edge h,k has eight remaining labels D. U is the closed endpoint list
incidence matrix. Existence of cubic B with B U = J + I is necessary after
reindexing its rows by the repeated target. No projection or centre rules.
"""
from itertools import combinations
from pathlib import Path
import argparse
class CNF:
    def __init__(self):self.names={};self.cl=[]
    def var(self,*key):
        if key not in self.names:self.names[key]=len(self.names)+1
        return self.names[key]
    def add(self,*lits):
        if True in [x for x in lits if isinstance(x,bool)]:return
        self.cl.append(tuple(x for x in lits if x is not False))
    def exact(self,lits,k):
        lits=list(lits);n=len(lits)
        if k<0 or k>n:self.add();return
        for a in combinations(lits,k+1):self.add(*(-x for x in a))
        for a in combinations(lits,n-k+1):self.add(*a)
    def and2(self,z,x,y):self.add(-z,x);self.add(-z,y);self.add(z,-x,-y)
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',len(self.names),len(self.cl),file=f)
            for c in self.cl:print(*c,0,file=f)

def graph(sig):
    kind,*ss=sig.split(',');lens=list(map(int,ss));E=[];v=0
    def new():
        nonlocal v
        r=v;v+=1;return r
    def path(a,b,n):
        p=[a]+[new() for _ in range(n-1)]+[b]
        E.extend(tuple(sorted((x,y))) for x,y in zip(p,p[1:]))
    if kind=='theta':
        a,b=new(),new()
        for n in lens:path(a,b,n)
    elif kind=='fig':
        a=new()
        for n in lens:path(a,a,n)
    elif kind=='bar':
        a,b=new(),new();d,r,s=lens;path(a,b,d);path(a,a,r);path(b,b,s)
    elif kind=='cycle':
        for n in lens:a=new();path(a,a,n)
    else:raise ValueError(sig)
    assert v<=10 and len(set(E))==len(E)
    return sorted(E)

CORES=['theta,1,3,5','theta,1,3,7','theta,1,5,5','theta,3,3,3','theta,3,3,5','theta,2,2,6','theta,2,4,4','fig,4,6','bar,1,4,4','bar,2,4,4','bar,3,4,4','bar,1,4,6']

def build(E,lehman=True,overlap=True):
    q=range(10);N={h:set() for h in q}
    for h,k in E:N[h].add(k);N[k].add(h)
    C=CNF();F={}
    for h in q:
        if not N[h]:continue
        for b in q:
            if b==h:continue
            vs=[]
            for a in q:
                if a in N[h] or a in (h,b):continue
                F[h,b,a]=C.var('F',h,b,a);vs.append(F[h,b,a])
            C.exact(vs,1)
    for h,k in E:
        D=[a for a in q if a not in (h,k)]
        def f(b,c):return [F[g,b,c] for g in (h,k) if (g,b,c) in F]
        for b in D:
            for c in D:
                if b==c:continue
                x=f(b,c)
                if len(x)==2:C.add(-x[0],-x[1])
        for c in D:C.exact([x for b in D for x in f(b,c)],2)
        if not lehman:continue
        U={}
        for b in D:
            for c in D:
                u=C.var('U',h,k,b,c);U[b,c]=u
                if b==c:C.add(u);continue
                x=f(b,c)
                C.add(-u,*x)
                for y in x:C.add(u,-y)
        B={(r,b):C.var('B',h,k,r,b) for r in D for b in D}
        for r in D:C.exact([B[r,b] for b in D],3)
        for b in D:C.exact([B[r,b] for r in D],3)
        for r in D:
            for c in D:
                Z=[]
                for b in D:
                    if b==c:z=B[r,b]
                    else:
                        z=C.var('Z',h,k,r,b,c);C.and2(z,B[r,b],U[b,c])
                    Z.append(z)
                C.exact(Z,1+(r==c))
        if overlap:
            # In any cubic positive Lehman matrix, two distinct rows cannot
            # coincide.  Moreover a row has at most two other rows meeting it
            # twice, by the two-orbit census (or via the general cover argument
            # in the accompanying proof when that is established).
            O={}
            for b,d in combinations(D,2):
                zlist=[]
                for c in D:
                    z=C.var('I',h,k,b,d,c);C.and2(z,U[b,c],U[d,c]);zlist.append(z)
                for a in combinations(zlist,3):C.add(*(-x for x in a))
                o=C.var('O',h,k,b,d);O[b,d]=O[d,b]=o
                for a in combinations(zlist,2):C.add(*(-x for x in a),o)
                # o iff at least two intersections: for every allowed single
                # position the other seven contain a hit if o holds.
                for c in range(len(zlist)):C.add(-o,*(x for j,x in enumerate(zlist) if j!=c))
            for b in D:
                os=[O[b,d] for d in D if d!=b]
                for a in combinations(os,3):C.add(*(-x for x in a))
                C.add(*os)
    return C

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('signature');p.add_argument('output');p.add_argument('--no-lehman',action='store_true');p.add_argument('--no-overlap',action='store_true');a=p.parse_args()
    E=graph(a.signature) if ',' in a.signature else [tuple(map(int,e)) for e in a.signature.split()];C=build(E,not a.no_lehman,not a.no_overlap);C.write(a.output);print(a.signature,len(E),len(C.names),len(C.cl),E)
