#!/usr/bin/env python3
"""Independent set-based first-failure replay for the cap-seven classification.
Run with an emitted binary certificate as argv[1]. No search is performed.
"""
import sys, hashlib, gzip
from itertools import combinations, permutations
from pathlib import Path

def require(c, m):
    if not c: raise ValueError(m)
def points(mask): return frozenset(i for i in range(12) if mask>>i&1)
INIT=tuple(frozenset(range(3*i,3*i+3)) for i in range(4))
ROOTS=(25,73,56,88,584)

def close(lines,bases):
    acc=[]
    for line in lines:
        q=set(line)
        while True:
            h=next((i for i,x in enumerate(acc) if len(x&q)>=2),None)
            if h is None:break
            q.update(acc.pop(h))
        if len(q)>12 or any(x<=q for x in bases):return None
        acc.append(frozenset(q))
    return tuple(acc)

def hard(B,lines):
    A=INIT[0]; D=[r for r in INIT[1:] if r&B]
    def forced(t): return any(t<=line for line in lines)
    # S: A and two single-target donor rows carry two points each on one six-line.
    singles=[r for r in D if len(r&B)==1]
    for x,y in combinations(singles,2):
        for p in combinations(A,2):
            if A&B and frozenset(p)!=A-B:continue
            if forced(frozenset(p)|(x-B)|(y-B)):return 'D' if A&B else 'E'
    if A&B:
        out=A-B
        pad=[r for r in INIT[1:] if not r&B]
        if len(D)==1 and len(D[0]&B)==2 and len(A&B)==1:
            if any(out|(D[0]-B)<=l and all(len(r&l)>=2 for r in pad) for l in lines):return 'P'
        if len(singles)==2 and len(A&B)==1:
            x,y=(r-B for r in singles)
            if any(out<=l and ((x<=l and y&l) or (y<=l and x&l)) and len(pad[0]&l)>=2 for l in lines):return 'PA'
            if any(out&l and x|y<=l and len(pad[0]&l)>=2 for l in lines):return 'PB'
        return None
    if len(D)==3 and any(all(forced((r-B)|{a}) for r in D) for a in A):return 'C'
    if any(all(forced((B-{b})|{a}) for b,a in zip(sorted(B),perm)) for perm in permutations(A)):return 'TP'
    if len(D)==2 and any(forced(frozenset(p)|frozenset().union(*(r-B for r in D))) for p in combinations(A,2)):return 'H'
    return None

class Checker:
    def __init__(self,data):
        self.data=data;self.pos=0;self.nodes=0;self.branches=0;self.leaves=0;self.depth=0;self.hard={x:0 for x in ('C','TP','H','D','E','P','PA','PB')}
    def get(self):
        require(self.pos<len(self.data),'truncated certificate');b=self.data[self.pos];self.pos+=1;return b
    def node(self,B,lines,bases,depth=0):
        self.nodes+=1;self.depth=max(self.depth,depth)
        n=self.get()
        if n==255:
            h=hard(B,lines);require(h is not None,'hard leaf without literal template');self.hard[h]+=1;self.leaves+=1;return
        require(n<=3,'path longer than 3')
        rows=list(INIT);tested=[]
        for _ in range(n):
            ij,a,b=self.get(),self.get(),self.get();i,j=ij>>4,ij&15
            require(0<=i<j<4 and a in rows[i] and b in rows[j],'invalid swap')
            rows[i]=frozenset((rows[i]-{a})|{b});rows[j]=frozenset((rows[j]-{b})|{a})
            for t in (rows[i],rows[j]):
                require(len(t)==3 and not any(t<=l for l in lines),'dependent or invalid path triple')
                if t not in tested:tested.append(t)
        require(rows[0]==B,'path does not correct row 0')
        nchild=0;bs=set(bases)
        for t in tested:
            if t in bs:continue
            nxt=close((*lines,t),bs)
            if nxt is not None:
                self.branches+=1;nchild+=1;self.node(B,nxt,frozenset(bs),depth+1)
            bs.add(t)
        if not nchild:self.leaves+=1

if __name__=='__main__':
    raw=Path(sys.argv[1]).read_bytes();data=gzip.decompress(raw) if raw[:2]==bytes((31,139)) else raw;c=Checker(data)
    for m in ROOTS:
        B=points(m);c.node(B,(),frozenset((*INIT,B)))
        print('PASS root',m,'nodes',c.nodes,'branches',c.branches,'leaves',c.leaves)
    require(c.pos==len(data),'trailing certificate bytes');require(c.nodes==len(ROOTS)+c.branches,'tree accounting')
    print('PASS total',c.nodes,'branches',c.branches,'leaves',c.leaves,'hard',c.hard,'maxdepth',c.depth,'bytes',len(data),'SHA256',hashlib.sha256(data).hexdigest())
