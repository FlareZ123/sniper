#!/usr/bin/env python3
"""Exact anchored CNF for the ordered-neighbor model; no SAT solver trusted.
For a row union, the selector clauses encode the disjunction of all anchor words.
Hist variables are forced by the literal local colour word. Direct nogoods use
cancellation of shared views and fixed contributions, and are optional.
"""
from itertools import permutations, combinations, product
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import argparse, hashlib

P=list(permutations(range(5)))
W=[tuple(zip((-1,)+p[:-1],p,p[1:]+(-1,))) for p in P]
V=sorted({v for w in W for v in w}); ix={v:i for i,v in enumerate(V)}
S=[tuple(ix[v] for v in w) for w in W]
ST=[[s for s,w in enumerate(S) if v in w] for v in range(100)]
T=[ix[t] for t in permutations(range(5),3)]
F=sorted({p for star in ST for p in combinations(star,2)})
H={n:[(a,b,n-a-b) for a in range(n+1) for b in range(n-a+1)] for n in (2,5)}
assert len(V)==100 and len(F)==1260 and all(len(st)==6 for st in ST)

def count(w):return tuple(w.count(c) for c in range(3))

def validate(w,mask):
    assert len(w)==100 and all(c in '012' for c in w)
    hs=[count([int(w[v]) for v in s]) for s in S]
    es=[count([int(w[s[0]]),int(w[s[4]])]) for s in S]
    assert all(hs[a]!=hs[b] for a,b in F)
    actual=sum(1<<j for j,v in enumerate(T) if len({es[s] for s in ST[v]})==1)
    assert actual==mask,(actual,mask)

class CNF:
    def __init__(self):self.n=0;self.cl=[]
    def var(self):self.n+=1;return self.n
    def add(self,*lits):self.cl.append(tuple(lits))
    def one(self,n):
        x=[self.var() for _ in range(n)];self.add(*x)
        for a,b in combinations(x,2):self.add(-a,-b)
        return x
    def write(self,p):
        with open(p,'w') as f:
            print('p cnf',self.n,len(self.cl),file=f)
            for cl in self.cl:print(*cl,0,file=f)

@lru_cache(None)
def collisions(nplus,nminus,delta):
    out=[];d=defaultdict(list)
    for w in product(range(3),repeat=nminus):d[count(w)].append(w)
    for w in product(range(3),repeat=nplus):
        q=tuple(x+y for x,y in zip(count(w),delta))
        for z in d.get(q,()):out.append(w+z)
    return out

def build(rows,mask,mode='hybrid',limit=6):
    q=CNF();X=[q.one(3) for _ in V];assert X[-1][-1]==300
    D=[sorted({int(w[v]) for w in rows}) if all(w[v]!='-' for w in rows) else list(range(3)) for v in range(100)]
    known={v:d[0] for v,d in enumerate(D) if len(d)==1}
    for v,d in enumerate(D):
        for c in range(3):
            if c not in d:q.add(-X[v][c])
    if len(rows)>1:
        sel=[q.var() for w in rows];q.add(*sel)
        for z,w in zip(sel,rows):
            for v,c in enumerate(w):
                if c!='-' and v not in known:q.add(-z,X[v][int(c)])
        # Every actual row satisfies the extra reverse supports.
        for v,d in enumerate(D):
            if v in known or any(w[v]=='-' for w in rows):continue
            for c in d:q.add(-X[v][c],*(z for z,w in zip(sel,rows) if w[v]==str(c)))
    # Full and endpoint histogram channels. Words compatible with D force the
    # corresponding one-hot histogram; all alternatives are explicit.
    full=[];end=[]
    for s in S:
        for positions,out in [(s,full),((s[0],s[4]),end)]:
            n=len(positions)
            if n==5 and mode=='direct':out.append({});continue
            words=list(product(*(D[v] for v in positions)))
            hist=sorted({count(w) for w in words});z=dict(zip(hist,q.one(len(hist))))
            for w in words:q.add(*(-X[v][c] for v,c in zip(positions,w) if v not in known),z[count(w)])
            out.append(z)
    for a,b in F:
        if mode!='direct':
            for h in sorted(full[a].keys()&full[b].keys()):q.add(-full[a][h],-full[b][h])
        if mode=='hist':continue
        L=sorted(set(S[a])-set(S[b]));R=sorted(set(S[b])-set(S[a]))
        lp=[v for v in L if v not in known];rp=[v for v in R if v not in known]
        if mode=='hybrid' and len(lp)+len(rp)>limit:continue
        dl=count([known[v] for v in L if v in known]);dr=count([known[v] for v in R if v in known]);delta=tuple(x-y for x,y in zip(dl,dr))
        for w in collisions(len(lp),len(rp),delta):
            if all(c in D[v] for v,c in zip(lp+rp,w)):q.add(*(-X[v][c] for v,c in zip(lp+rp,w)))
    for j,v in enumerate(T):
        star=ST[v]
        if mask>>j&1:
            for h,z in end[star[0]].items():
                for s in star[1:]:q.add(-z,end[s][h]) if h in end[s] else q.add(-z)
        else:
            for h in sorted(set.intersection(*(set(end[s]) for s in star))):q.add(*(-end[s][h] for s in star))
    return q

def main():
    p=argparse.ArgumentParser();p.add_argument('words',type=Path);p.add_argument('out',type=Path);p.add_argument('--ids',type=int,nargs='*');p.add_argument('--mask',type=int,default=4104);p.add_argument('--mode',choices=['hist','direct','hybrid'],default='hybrid');p.add_argument('--limit',type=int,default=6);a=p.parse_args()
    rows=[(int(i),w) for i,w in (x.split() for x in a.words.read_text().splitlines()) if a.ids is None or int(i) in a.ids]
    assert rows and len({i for i,w in rows})==len(rows)
    q=build([w for i,w in rows],a.mask,a.mode,a.limit);q.write(a.out)
    print('CNF',len(rows),q.n,len(q.cl),hashlib.sha256(a.out.read_bytes()).hexdigest(),flush=True)
if __name__=='__main__':main()
