#!/usr/bin/env python3
"""Deterministic CNF for n=9 lower-spectrum frontier, using one minimum-degree link."""
from itertools import combinations, permutations
from pathlib import Path
import sys
P=list(combinations(range(8),2)); PI={p:i for i,p in enumerate(P)}
T=list(combinations(range(8),3)); TI={t:i for i,t in enumerate(T)}
U=list(combinations(range(8),4)); TF=[sum(1<<PI[p] for p in combinations(t,2)) for t in T]
UF=[[TI[t] for t in combinations(u,3)] for u in U]

class CNF:
    def __init__(self):self.n=126;self.clauses=[]
    def var(self):self.n+=1;return self.n
    def add(self,*lits):
        # Distinct signed literals, ignore tautologies.
        lits=list(dict.fromkeys(lits))
        if any(-x in lits for x in lits):return
        self.clauses.append(lits)
    def atmost(self,x,k):
        if k<0:self.add();return
        if len(x)<=k:return
        if k==0:
            for i in x:self.add(-i)
            return
        cap=k+1
        def rec(xs):
            if len(xs)==1:return xs
            a=rec(xs[:len(xs)//2]);b=rec(xs[len(xs)//2:])
            c=[self.var() for _ in range(min(cap,len(a)+len(b)))]
            for i,v in enumerate(a):self.add(-v,c[i])
            for j,v in enumerate(b):self.add(-v,c[j])
            for i,v in enumerate(a):
                for j,w in enumerate(b):self.add(-v,-w,c[min(i+j+1,cap-1)])
            return c
        c=rec(list(x));self.add(-c[k])
    def atleast(self,x,k):self.atmost([-v for v in x],len(x)-k)
    def lexmax(self,p):
        # H >= pH lexicographically, first differing position determines order.
        eq=None
        for i,t in enumerate(T):
            j=TI[tuple(sorted(p[v] for v in t))]
            if i==j:continue
            x,y=i+1,j+1
            self.add(*([] if eq is None else [-eq]),x,-y)
            e=self.var()
            self.add(-e,-x,y);self.add(-e,x,-y)
            if eq is None:
                self.add(x,y,e);self.add(-x,-y,e)
            else:
                self.add(-e,eq);self.add(-eq,x,y,e);self.add(-eq,-x,-y,e)
            eq=e
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.clauses),file=f)
            for c in self.clauses:print(*c,0,file=f)

def make(mask,maxm=41,sym='twins'):
    l=mask.bit_count(); no=[i for i in range(56) if TF[i]&mask==0]; yes=[i for i in range(56) if TF[i]&mask]
    if 3*len(yes)<4*(56+l-maxm):return None
    c=CNF();h=lambda i:i+1;q=lambda j:j+57
    for j,f in enumerate(UF):
        for i in f:c.add(-q(j),h(i))
        c.add(q(j),*(-h(i) for i in f))
    for i in yes:c.add(-h(i),*(q(j) for j,f in enumerate(UF) if i in f))
    for j,p in enumerate(P):
        if not (mask>>j&1):
            lits=[h(i) for i in no if TF[i]>>j&1]
            if not lits:return None
            c.add(*lits)
    c.atleast([h(i) for i in yes]+[-q(j) for j in range(70)],126+l-maxm)
    amin=max(20,l*3);amax=(4*maxm-84)//3
    if amin>amax:return None
    c.atmost([h(i) for i in range(56)],56+l-amin)
    c.atleast([h(i) for i in range(56)],56+l-amax)
    bs=[h(i) for i in no]+[q(j) for j in range(70)]
    c.atmost(bs,maxm-amin);c.atleast(bs,(84-amax+3)//4)
    for x in range(8):
        covered=sum(not(mask>>i&1) for i,p in enumerate(P) if x in p)
        c.atmost([h(i) for i,t in enumerate(T) if x in t],28-l-covered)
    if sym=='all':
        deg=[sum(bool(mask>>j&1) for j,p in enumerate(P) if x in p) for x in range(8)]
        for p in permutations(range(8)):
            if p==tuple(range(8)) or any(deg[x]!=deg[p[x]] for x in range(8)):continue
            if any(bool(mask>>j&1)!=bool(mask>>PI[tuple(sorted((p[x],p[y])))]&1) for j,(x,y) in enumerate(P)):continue
            c.lexmax(p)
    elif sym=='twins':
        for x,y in P:
            if any(bool(mask>>PI[tuple(sorted((x,z)))]&1)!=bool(mask>>PI[tuple(sorted((y,z)))]&1) for z in range(8) if z not in (x,y)):continue
            p=list(range(8));p[x],p[y]=p[y],p[x];c.lexmax(p)
    return c
if __name__=='__main__':
    m=int(sys.argv[1]);out=sys.argv[2];mode=sys.argv[3] if len(sys.argv)>3 else 'twins'
    c=make(m,sym=mode)
    if c is None:print('trivial')
    else:c.write(out);print(c.n,len(c.clauses))
