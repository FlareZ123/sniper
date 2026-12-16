#!/usr/bin/env python3
"""Exact mixed-wedge SAT model for any n>=2.
Cases are minimum degree-product profiles (b,c), with b<=c by swapping colors.
All pruning constraints are consequences of the exact mixed-wedge identity.
"""
from itertools import combinations
import argparse
class CNF:
    def __init__(self): self.n=0; self.cs=[]
    def var(self): self.n+=1; return self.n
    def add(self,*l): self.cs.append(tuple(l))
    def conj(self,x,y):
        z=self.var(); self.add(-z,x); self.add(-z,y); self.add(z,-x,-y); return z
    def eq(self,x,y):
        z=self.var(); self.add(-z,-x,y); self.add(-z,x,-y); self.add(z,x,y); self.add(z,-x,-y); return z
    def xor(self,x,y):
        z=self.var(); self.add(-z,x,y); self.add(-z,-x,-y); self.add(z,-x,y); self.add(z,x,-y); return z
    def exact1(self,vs):
        self.add(*vs)
        for a,b in combinations(vs,2): self.add(-a,-b)
    def thresholds(self,vs,k):
        # s[i,j] iff at least j true among first i entries, with sentinel constants.
        assert 1<=k<=len(vs)
        prev={}
        for i,x in enumerate(vs,1):
            curr={}
            for j in range(1,min(k,i)+1):
                z=self.var(); curr[j]=z
                a=prev.get(j); b=prev.get(j-1)
                if j==1:
                    if a is None:self.add(-z,x);self.add(z,-x)
                    else:self.add(-a,z);self.add(-x,z);self.add(-z,a,x)
                elif a is None:
                    self.add(-z,x); self.add(-z,b); self.add(z,-x,-b)
                else:
                    self.add(-a,z); self.add(-x,-b,z); self.add(-z,a,x); self.add(-z,a,b)
            prev=curr
        return prev
    def at_least(self,vs,k):
        self.add(self.thresholds(vs,k)[k])
    def even(self,vs):
        p=vs[0]
        for x in vs[1:]: p=self.xor(p,x)
        self.add(-p)
    def lex_le(self,a,b):
        prev=None
        for x,y in zip(a,b):
            if prev is None:self.add(-x,y)
            else:self.add(-prev,-x,y)
            e=self.eq(x,y)
            prev=e if prev is None else self.conj(prev,e)
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cs)}\n')
            for c in self.cs: f.write(' '.join(map(str,c))+' 0\n')

def cases(n):
    assert n>=2
    return [(b,c) for b in range(n) for c in range(b,n) if 2<=b+c<=n-1 and 2*b*c<=n-1]

def build(n,b,c,*,nozero=False,edge_lb=0):
    assert (b,c) in cases(n)
    cnf=CNF(); pairs=list(combinations(range(n),2))
    B={}; C={}
    for i,j in pairs:
        B[i,j]=B[j,i]=cnf.var(); C[i,j]=C[j,i]=cnf.var(); cnf.add(-B[i,j],-C[i,j])
    for u,v in pairs:
        ws=[]
        for w in range(n):
            if w in (u,v):continue
            ws.extend((cnf.conj(B[u,w],C[v,w]),cnf.conj(C[u,w],B[v,w])))
        cnf.exact1(ws)
    p=b*c
    # Minimum degree product at anchor: each d_B*d_C >= p.
    # For p>0, enforce d_B,d_C>=1 and for every r,s>=1 with r*s<p,
    # forbid d_B<=r and d_C<=s. Only the maximal s for a given r is needed.
    for u in range(n):
        bs=[B[u,v] for v in range(n) if v!=u]; cs=[C[u,v] for v in range(n) if v!=u]
        cnf.at_least(bs+cs,2 if not nozero else 3)
        if p>0 or nozero:
            cnf.add(*bs);cnf.add(*cs)
        if p>1:
            bt=cnf.thresholds(bs,p); ct=cnf.thresholds(cs,p)
            for r in range(1,p):
                s=(p-1)//r
                cnf.add(bt[r+1],ct[s+1])
    for A in (B,C):
        es=[A[i,j] for i,j in pairs]
        if edge_lb:cnf.at_least(es,edge_lb)
        cnf.even(es)
    for v in range(1,n):
        cnf.add(B[0,v] if 1<=v<=b else -B[0,v]);cnf.add(C[0,v] if b+1<=v<=b+c else -C[0,v])
    for group in (range(1,b+1),range(b+1,b+c+1),range(b+c+1,n)):
        for u,v in combinations(group,2):
            ks=[k for k in range(n) if k not in (u,v)]
            cnf.lex_le([a[u,k] for k in ks for a in (B,C)], [a[v,k] for k in ks for a in (B,C)])
    return cnf

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('n',type=int);ap.add_argument('b',type=int);ap.add_argument('c',type=int);ap.add_argument('output');args=ap.parse_args()
    cnf=build(args.n,args.b,args.c);cnf.write(args.output);print(cnf.n,len(cnf.cs))
