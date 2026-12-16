#!/usr/bin/env python3
"""Generate a DIMACS search for an unsolvable n-pebble configuration on C_n^k.
Use two deterministic legal path-power sweeps, to the two copies of root 0.
UNSAT proves Class 0 regardless of optimality; SAT is exact using the exchange lemma.
Usage: python3 cycle_sat.py n k outfile.cnf [--empty]
--empty restricts to empty root neighborhood (needs first-failure induction).
"""
import argparse
class CNF:
    def __init__(self):
        self.n=1; self.cs=[[1]]; self.cache={}
    def var(self):
        self.n+=1; return self.n
    def clause(self,*ls):
        s=set(ls)
        if 1 in s or any(-l in s for l in s): return
        self.cs.append(sorted(s-{-1},key=abs))
    def AND(self,a,b):
        if a==-1 or b==-1 or a==-b: return -1
        if a==1: return b
        if b==1 or a==b: return a
        key=('a',*sorted((a,b)))
        if key not in self.cache:
            y=self.var(); self.clause(-y,a); self.clause(-y,b); self.clause(y,-a,-b); self.cache[key]=y
        return self.cache[key]
    def OR(self,a,b): return -self.AND(-a,-b)
    def XOR(self,a,b):
        if a==b: return -1
        if a==-b: return 1
        if a==-1: return b
        if b==-1: return a
        if a==1: return -b
        if b==1: return -a
        key=('x',*sorted((a,b)))
        if key not in self.cache:
            y=self.var(); self.clause(-a,-b,-y); self.clause(a,b,-y); self.clause(a,-b,y); self.clause(-a,b,y); self.cache[key]=y
        return self.cache[key]
    def ANY(self,a):
        r=-1
        for x in a:r=self.OR(r,x)
        return r
    def add(self,a,b):
        assert len(a)==len(b)
        c=-1; out=[]
        for x,y in zip(a,b):
            t=self.XOR(x,y);out.append(self.XOR(t,c));c=self.OR(self.AND(x,y),self.AND(t,c))
        self.clause(-c);return out
    def dec(self,a,c):
        out=[]
        for x in a:
            out.append(self.XOR(x,c));c=self.AND(-x,c)
        self.clause(-c);return out
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cs)}\n')
            for ls in self.cs:f.write(' '.join(map(str,ls))+' 0\n')

def build(n,k,empty=False):
    f=CNF(); B=n.bit_length();zero=[-1]*B
    # Input upper bounds 2^dist-1: a larger stack already reaches root.
    a=[zero]+[[f.var() if j<min(B,(min(i,n-i)+k-1)//k) and not (empty and min(i,n-i)<=k) else -1 for j in range(B)] for i in range(1,n)]+[zero]
    total=zero
    for v in a: total=f.add(total,v)
    for j,x in enumerate(total):f.clause(x if (n>>j)&1 else -x)
    def sweep(c):
        c=c.copy()
        for v in range(n,0,-1):
            p=c[v][1:]+[-1]
            if v<=k: f.clause(-f.ANY(p));continue # output zero at root
            l=v-k
            for w in range(v-1,l-1,-1):
                q=f.AND(c[w][0],f.ANY(p));p=f.dec(p,q)
                # Increment odd value by q: carry propagates; no overflow.
                c[w]=f.add(c[w],[q]+[-1]*(B-1))
            c[l]=f.add(c[l],p)
    sweep(a);sweep(a[::-1]);return f,a
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('n',type=int);p.add_argument('k',type=int);p.add_argument('out');p.add_argument('--empty',action='store_true');args=p.parse_args()
    assert args.n>=3 and args.k>=1
    f,a=build(args.n,args.k,args.empty);f.write(args.out)
    print('variables',f.n,'clauses',len(f.cs))
    with open(args.out+'.map','w') as out:
        for i,b in enumerate(a):out.write(str(i)+' '+ ' '.join(map(str,b))+'\n')
