#!/usr/bin/env python3
"""Exact W7 pair-separation CNF: two adjacent arbitrary sites, five directional sites.
The ordinary sites read the preceding rim colour only. SAT models are decoded
and checked against every literal proper seven-letter word for the required pairs.
"""
import argparse
import itertools as I
import json
from pathlib import Path
Q = tuple(range(8))
M = 7
class CNF:
    def __init__(self):
        self.n = 0
        self.cl = []
    def var(self):
        self.n += 1
        return self.n
    def add(self, *xs):
        self.cl.append(tuple(dict.fromkeys(xs)))
    def one(self, xs):
        self.add(*xs)
        for a,b in I.combinations(xs, 2):
            self.add(-a,-b)
    def write(self, fn):
        with open(fn,'w') as f:
            print('p cnf', self.n, len(self.cl), file=f)
            for c in self.cl:
                print(*c,0,file=f)

def build(hubs, stationary=False, cuts=True):
    C = CNF(); G = {}; R = {}
    def key(i,h,a,b):
        if i >= 2:
            b = -1
            if stationary and i >= 3:
                i = 3
        return (i,h,a,b)
    def hit(i,h,a,b,x):
        return G[key(i,h,a,b)][x]
    for i,h in I.product(range(M),hubs):
        for a in Q:
            if a == h: continue
            for b in Q if i<2 else (-1,):
                if b == h: continue
                k=key(i,h,a,b)
                if k in G: continue
                G[k]={x:C.var() for x in Q if x not in (h,a,b)}
                C.one(list(G[k].values()))
    for h,k in I.combinations(hubs,2):
        D=tuple(x for x in Q if x not in (h,k))
        for j in range(1,5):
            for a,b in I.product(D,repeat=2):
                R[h,k,j,a,b]=C.var()
        for a,b in I.permutations(D,2):
            C.add(hit(3,h,a,-1,b),hit(3,k,a,-1,b),R[h,k,1,a,b])
        for j in range(2,5):
            for a,b,c in I.product(D,repeat=3):
                if b==c: continue
                C.add(-R[h,k,j-1,a,b],hit(2+j,h,b,-1,c),hit(2+j,k,b,-1,c),R[h,k,j,a,c])
        for b,x,y,a in I.product(D,repeat=4):
            if b==x or x==y or y==a: continue
            C.add(-R[h,k,4,a,b],hit(0,h,b,y,x),hit(0,k,b,y,x),
                  hit(1,h,x,a,y),hit(1,k,x,a,y),hit(2,h,y,-1,a),hit(2,k,y,-1,a))
        if cuts:
            for a in D:
                C.add(*[hit(2,u,y,-1,a) for y in D if y!=a for u in (h,k)])
    return C,G,R,key

def decode(G,model):
    out={}
    for k,d in G.items():
        xs=[x for x,v in d.items() if v in model]
        if len(xs)!=1: raise ValueError(f'not one-hot: {k} {xs}')
        out[k]=xs[0]
    return out

def literal_check(hubs,out,key):
    def hitword(h,w):
        return any(out[key(i,h,w[(i-1)%M],w[(i+1)%M])]==w[i] for i in range(M))
    n=0
    for h,k in I.combinations(hubs,2):
        D=[x for x in Q if x not in (h,k)]
        for w in I.product(D,repeat=M):
            if any(w[i]==w[(i+1)%M] for i in range(M)): continue
            n+=1
            if not hitword(h,w) and not hitword(k,w):
                raise ValueError(f'bad pair/word {(h,k,w)}')
    print('literal certificate accepted:',n,'proper pair words',flush=True)

def read_model(fn):
    p=set()
    for line in Path(fn).read_text().splitlines():
        if line.startswith('v '): p.update(int(x) for x in line[2:].split() if int(x)>0)
    return p

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('stem')
    ap.add_argument('--hubs',type=int,default=3,choices=range(2,9))
    ap.add_argument('--stationary',action='store_true')
    ap.add_argument('--no-cuts',action='store_true')
    ap.add_argument('--model')
    a=ap.parse_args()
    hubs=tuple(range(a.hubs))
    C,G,R,key=build(hubs,a.stationary,not a.no_cuts)
    C.write(a.stem+'.cnf')
    print('vars',C.n,'clauses',len(C.cl),'rules',len(G),'reach',len(R),flush=True)
    if a.model:
        p=read_model(a.model)
        if any(not any((v in p) if v>0 else (-v not in p) for v in c) for c in C.cl):
            raise ValueError('model does not satisfy CNF')
        out=decode(G,p)
        literal_check(hubs,out,key)
        Path(a.stem+'.json').write_text(json.dumps({'hubs':hubs,'stationary':a.stationary,'rules':[[*k,x] for k,x in sorted(out.items())]},indent=2)+'\n')
if __name__=='__main__': main()
